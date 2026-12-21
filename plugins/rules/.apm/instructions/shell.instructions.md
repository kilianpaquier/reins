---
alwaysApply: false
applyTo: "**/*.*sh,**/*.*sh.*,**/bin/*"
description: Shell script conventions
globs: ["**/*.*sh", "**/*.*sh.*", "**/bin/*"]
paths: ["**/*.*sh", "**/*.*sh.*", "**/bin/*"]
trigger: glob
---

# Shell

Follow the [**Google** Shell Style Guide](https://google.github.io/styleguide/shellguide.html) alongside these rules, which override it on any conflict.
They cover a script run as its own process, whereas a sourced file (*e.g.* a **zsh** plugin, an rc file) follows its own conventions.

Read the `shell-cli` rule file, in the same directory as this one, before writing or editing a **CLI**, any script that parses options, prints usage or dispatches to subcommands.

## Portability

- Default to `#!/bin/sh` (POSIX): `[ ]` tests and `$()` substitution, with no `local`, `[[ ]]`, `((...))` or `function`.
- Use `#!/bin/bash` or `#!/bin/zsh` only for a feature POSIX sh lacks.
- Make `set -e` (POSIX) or `set -eo pipefail` (**bash**, **zsh**) the first statement after the shebang.
- In POSIX sh, add `pipefail` only when the shell has it, with `(set -o pipefail >/dev/null 2>&1) && set -o pipefail` under a `# shellcheck disable=SC3040` line.
- Add `-u` only when an unset variable would reach a destructive command unchecked (*e.g.* `rm -rf "$dir/"`), and expand optional variables as `${2:-}` only then.
- Without `-u`, write a plain `$var`, since an unset variable already expands to empty.

## Errors

- Signal failure with a non-zero status, from a `return` or an `exit`.
- Return 2 for a usage error (not 64, EX_USAGE), and 1 for a failure no other code names.
- Mirror the shell for a required command: 127 when it's missing, 126 when it isn't executable.
- Use a `sysexits.h` code (65 to 78) when one names the failure (*e.g.* 66 for a missing input file, 78 for a bad config).
- Propagate a status your own function set (2, 126, 127, 65 to 78) with `|| return $?`, which keeps it where `|| return 1` would lose it.
- Return 128+N only from the `INT` and `TERM` traps.
- Call `exit` only at top level, and `return` from functions.
- A function called from `if`, `while`, `!`, `||` or `&&` runs with `set -e` off, so check each command that can fail there with `|| { error "..."; return 1; }`.
- Make `error` print to stderr and return 1.

## Traps

- Create temp files with `mktemp`.
- Keep the `EXIT` handler to cleanup, with no `$?` and no `exit`, since the shell already carries the right status.
- Trap `INT` with `exit 130` and `TERM` with `exit 143`, so Ctrl-C or `kill` stops the script and runs the `EXIT` cleanup once.
- Create a temp file a background job (`&`) uses before starting the job, since a subshell doesn't inherit the traps and can't clean it.

## Comments

- Separate the description and each field of a function header with an empty `#` line, and indent field entries by 2 spaces.

## Style

- Quote every expansion, and leave one unquoted only for deliberate word splitting, with a comment saying so.
- Use `if` for a condition that mixes `||` and `&&`, and keep `a || b` for a single guard-or-fail line.
- Suppress a warning with a targeted `# shellcheck disable=SCxxxx`.

## Example

A script runs its steps at top level, like this one syncing each package README into the docs site.

```sh
#!/bin/sh

set -e

dir="$(realpath "$(dirname "$0")")"
root="$dir/../.."

# Copies $1 to $2, stripping trailing whitespace so the pre-commit hooks pass.
copy_file() {
  mkdir -p "$(dirname "$2")"
  sed 's/[[:space:]]*$//' "$1" > "$2"
}

for readme in "$root"/packages/*/README.md; do
  package="$(basename "$(dirname "$readme")")"
  copy_file "$readme" "$root/docs/$package.md"
done
```
