#!/usr/bin/env python3
"""PreToolUse hook: run the checks in scripts/ before an agent commits or
pushes, and keep agents from committing changes to the changelog.

This runs inside Claude Code only, so humans are not affected and no git
configuration is changed. Exit code 2 blocks the tool call and shows stderr to
the agent.
"""

import json
import os
import re
import shlex
import subprocess
import sys

SEPARATORS = {";", "&&", "||", "|", "&", "(", ")"}
CHECKS = {"commit": "check-before-commit", "push": "check-before-push"}
OUTPUT_LINES = 60
CHANGELOG = "Changelog.md"
ASSIGNMENT = re.compile(r"[A-Za-z_][A-Za-z0-9_]*=")


def git_subcommands(command):
    """Yield the subcommand of every git call in a shell command line."""
    for line in command.splitlines():
        try:
            lexer = shlex.shlex(line, posix=True, punctuation_chars=True)
            lexer.whitespace_split = True
            tokens = list(lexer)
        except ValueError:
            continue  # unbalanced quotes, e.g. inside a heredoc body
        segment = []
        for token in tokens + [";"]:
            if token not in SEPARATORS:
                segment.append(token)
                continue
            # skip variables set for the command: `GIT_EDITOR=true git commit`
            while segment and ASSIGNMENT.match(segment[0]):
                segment.pop(0)
            if segment and segment[0] == "git":
                rest = segment[1:]
                while rest and rest[0].startswith("-"):
                    opt = rest.pop(0)
                    if opt in ("-c", "-C") and rest:
                        rest.pop(0)
                if rest:
                    yield rest[0]
            segment = []


def changelog_changed(root):
    """Whether the working tree or index has changes to the changelog.

    Unstaged changes count, because agents often stage and commit in one
    command. Merges are exempt: they bring in changes made by others.
    """

    def git(*args):
        return subprocess.run(
            ["git", *args], cwd=root, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL
        )

    if git("rev-parse", "--quiet", "--verify", "MERGE_HEAD").returncode == 0:
        return False
    return bool(git("status", "--porcelain", "--", CHANGELOG).stdout.strip())


def main():
    try:
        payload = json.load(sys.stdin)
    except ValueError:
        return 0
    command = payload.get("tool_input", {}).get("command", "")
    subcommands = set(git_subcommands(command))
    # pushing runs the full lint, which covers the commit checks
    hooks = [CHECKS[s] for s in ("push", "commit") if s in subcommands][:1]
    if not hooks:
        return 0

    root = os.environ.get("CLAUDE_PROJECT_DIR") or payload.get("cwd") or "."
    if "commit" in subcommands and changelog_changed(root):
        print(
            f"Blocked: {CHANGELOG} has changes, and agents must not commit those.\n"
            f"Release notes are drafted from pull request titles, see AGENTS.md.\n"
            f"If you made the change, undo it and commit again. If you did not, or\n"
            f"if you were asked to make it, leave it alone and ask the user.",
            file=sys.stderr,
        )
        return 2

    script = os.path.join(root, "scripts", hooks[0])
    if not os.path.exists(script):
        return 0

    result = subprocess.run(
        [script], cwd=root, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True
    )
    if result.returncode == 0:
        return 0

    tail = "\n".join(result.stdout.splitlines()[-OUTPUT_LINES:])
    print(
        f"Blocked: scripts/{hooks[0]} failed, CI would fail the same way.\n"
        f"Fix the problems below (usually `sbt fix`), then run the command again.\n\n"
        f"{tail}",
        file=sys.stderr,
    )
    return 2


if __name__ == "__main__":
    sys.exit(main())
