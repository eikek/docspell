# Agent instructions

## Before committing

CI runs `sbt ci` (`make; lint; test`). Run the cheap parts locally so CI
does not fail on things that can be found in seconds:

1. `sbt fix` – formats code, organizes imports, adds license headers.
2. `sbt lint` – the exact lint CI runs (compiles with `-Werror`, so it
   also catches compiler warnings).
3. Tests for the modules you changed, e.g. `sbt store/test`.

The git hooks in `tools/git-hooks` enforce 1 and 2 (`lint-fast` on
commit, `lint` on push). Enable them once per clone:

    git config core.hooksPath tools/git-hooks

Never skip them (`--no-verify`, `-n`, overriding `core.hooksPath`). If a
hook fails, fix the reported problem.

Prefer `sbt --client <cmd>`: it reuses a running sbt server, while a
cold sbt start takes longer than the checks themselves.
