---
alwaysApply: false
applyTo: "**/*.*sh,**/*.*sh.*,**/bin/*"
description: Shell script conventions
globs: ["**/*.*sh", "**/*.*sh.*", "**/bin/*"]
paths: ["**/*.*sh", "**/*.*sh.*", "**/bin/*"]
trigger: glob
---

# Shell

Follow the [**Google** Shell Style Guide](https://google.github.io/styleguide/shellguide.html) alongside these rules, which win in a conflict.
They cover a script that runs as its own process, and leave a sourced file (*e.g.* a **zsh** plugin, an rc file) to its own conventions.

Read the `shell-cli` rule file, in the same directory as this one, before you write or edit a **CLI** (any script that parses options, prints usage or runs subcommands).

## Portability

- Use `#!/bin/sh` (POSIX) by default, with `[ ]` tests and `$()` substitution, and without `local`, `[[ ]]`, `((...))` or `function`.
- Use `#!/bin/bash` or `#!/bin/zsh` only for a feature POSIX sh lacks.
- Start the script with `set -e` (POSIX) or `set -eo pipefail` (**bash**, **zsh**), right after the shebang.
- Add `pipefail` in POSIX sh only where the shell has it, with `(set -o pipefail >/dev/null 2>&1) && set -o pipefail` under a `# shellcheck disable=SC3040` line.
- Add `-u` only for an unset variable that would reach a destructive command with no check (*e.g.* `rm -rf "$dir/"`), and write optional variables as `${2:-}` only then.
- Write a plain `$var` without `-u`, since an unset variable is already empty.

## Errors

- Signal a failure with a non-zero status, from a `return` or an `exit`, 2 for a usage error (not 64, EX_USAGE) and 1 for a failure that has no code of its own.
- Return what the shell would for a required command, 127 for a missing one and 126 for one that isn't executable.
- Use the `sysexits.h` code (65 to 78) that matches the failure, if any (*e.g.* 66 for a missing input file, 78 for a bad config).
- Pass on a status your own function set (2, 126, 127, 65 to 78) with `|| return $?`, since `|| return 1` would lose it.
- Return 128+N only from the `INT` and `TERM` traps.
- Call `exit` only at top level, and `return` in functions.
- Check each command that can fail with `|| { error "..."; return 1; }` in a function called from `if`, `while`, `!`, `||` or `&&`, since `set -e` is off there.
- Make the `error` helper print to stderr and return 1.

## Traps

- Create temp files with `mktemp`.
- Do only cleanup in the `EXIT` handler, with no `$?` and no `exit`, since the shell already keeps the right status.
- Trap `INT` with `exit 130` and `TERM` with `exit 143`, so that Ctrl-C or `kill` stops the script and runs the `EXIT` cleanup once.
- Create the temp file of a background job (`&`) before you start the job, since a subshell doesn't inherit the traps and can't delete it.

## Comments

- Put an empty `#` line between the description and each field of a function header, and indent field entries by 2 spaces.

## Style

- Quote every expansion, and leave one unquoted only for word splitting you want, with a comment that says so.
- Use `if` for a condition that mixes `||` and `&&`, and keep `a || b` for a single line that checks or fails.
- Silence a warning with a `# shellcheck disable=SCxxxx` for that warning only.

## Example

A script runs its steps at top level, like this one, which copies each package README into the docs site.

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
