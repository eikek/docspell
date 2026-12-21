# Agent instructions

## Before committing

CI runs `sbt ci` (`make; lint; test`). Run the cheap parts locally so CI
does not fail on things that can be found in seconds:

1. `sbt fix` – formats code, organizes imports, adds license headers.
2. `sbt lint` – the exact lint CI runs (compiles with `-Werror`, so it
   also catches compiler warnings).
3. Tests for the modules you changed, e.g. `sbt store/test`.

`tools/git-hooks` contains scripts that check 1 and 2 (`lint-fast`
before a commit, `lint` before a push):

- Claude Code runs them automatically before `git commit` and
  `git push` (see `.claude/settings.json`).
- Other agents: run `tools/git-hooks/pre-commit` before committing and
  `tools/git-hooks/pre-push` before pushing.

Do not change the git configuration of the clone (e.g.
`core.hooksPath`); it is shared with the humans working in it.

Prefer `sbt --client <cmd>`: it reuses a running sbt server, while a
cold sbt start takes longer than the checks themselves.
