#!/usr/bin/env python3
"""PreToolUse hook: block Bash commands that skip the git hooks in tools/git-hooks.

Reads the hook payload on stdin. Exit code 2 blocks the tool call and shows
stderr to the agent.
"""

import json
import re
import shlex
import sys

SEPARATORS = {";", "&&", "||", "|", "&", "(", ")"}
HOOKS_PATH = "tools/git-hooks"


def git_invocations(command):
    """Yield (git_options, subcommand, args) for each git call in the command."""
    for line in command.splitlines():
        try:
            lexer = shlex.shlex(line, posix=True, punctuation_chars=True)
            lexer.whitespace_split = True
            tokens = list(lexer)
        except ValueError:
            continue  # unbalanced quotes, e.g. inside a heredoc body
        segment = []
        for token in tokens + [";"]:
            if token in SEPARATORS:
                if segment:
                    yield from parse_git(segment)
                segment = []
            else:
                segment.append(token)


def parse_git(tokens):
    if "git" not in tokens:
        return
    rest = tokens[tokens.index("git") + 1 :]
    options = []
    while rest and rest[0].startswith("-"):
        opt = rest.pop(0)
        options.append(opt)
        if opt in ("-c", "-C") and rest:
            options.append(rest.pop(0))
    if rest:
        yield options, rest[0], rest[1:]


def problem(options, sub, args):
    joined = " ".join(options)
    if "core.hooksPath" in joined and f"core.hooksPath={HOOKS_PATH}" not in joined:
        return "overriding core.hooksPath disables the project's git hooks."
    if sub == "config" and any("core.hooksPath" in a for a in args):
        if args[-2:] != ["core.hooksPath", HOOKS_PATH]:
            return "changing core.hooksPath disables the project's git hooks."
    if sub in ("commit", "push") and "--no-verify" in args:
        return f"git {sub} --no-verify skips the {sub} checks."
    if sub == "commit" and commit_skips_hooks(args):
        return "git commit -n skips the pre-commit checks."
    return None


# short options of `git commit` that take a value
COMMIT_VALUE_OPTS = set("mFCct")


def commit_skips_hooks(args):
    i = 0
    while i < len(args):
        arg = args[i]
        i += 1
        if arg == "--":
            break
        if not re.fullmatch(r"-[a-zA-Z].*", arg):
            continue
        for pos, letter in enumerate(arg[1:], start=1):
            if letter == "n":
                return True
            if letter in COMMIT_VALUE_OPTS:
                if pos == len(arg) - 1:
                    i += 1  # value is the next token, e.g. -m "msg"
                break  # otherwise the value is attached, e.g. -mmsg
    return False


def main():
    try:
        payload = json.load(sys.stdin)
    except ValueError:
        return 0
    command = payload.get("tool_input", {}).get("command", "")
    for invocation in git_invocations(command):
        reason = problem(*invocation)
        if reason:
            print(
                f"Blocked: {reason} The hooks in {HOOKS_PATH} run the same checks "
                "as CI. Fix the reported problem (usually `sbt fix`) instead of "
                "skipping it.",
                file=sys.stderr,
            )
            return 2
    return 0


if __name__ == "__main__":
    sys.exit(main())
