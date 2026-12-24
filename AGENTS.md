# Agent instructions

## Before committing

CI runs `sbt ci` (`make; lint; test`). Run the cheap parts locally so CI
does not fail on things that can be found in seconds:

1. `sbt fix` – formats code, organizes imports, adds license headers.
2. `sbt lint` – the exact lint CI runs (compiles with `-Werror`, so it
   also catches compiler warnings).
3. Tests for the modules you changed, e.g. `sbt store/test`.

Two scripts check 1 and 2: `scripts/check-before-commit` runs
`lint-fast`, `scripts/check-before-push` runs `lint`.

- Claude Code runs them automatically before `git commit` and
  `git push` (see `.claude/settings.json`).
- Other agents: run them yourself before committing and pushing.

Do not install them as git hooks or change the git configuration of the
clone; it is shared with the humans working in it.

Prefer `sbt --client <cmd>`: it reuses a running sbt server, while a
cold sbt start takes longer than the checks themselves.

## Changelog

Do not edit `Changelog.md`. Release notes are drafted from pull request
titles and labels (see `.github/release-drafter.yml`), and the maintainer
copies them into the changelog when releasing. Write a clear pull request
title instead.

Claude Code blocks an agent's `git commit` while `Changelog.md` has
changes. If the user wants a manual entry, they commit it themselves.
