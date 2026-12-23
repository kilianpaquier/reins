---
alwaysApply: false
applyTo: "**/bin/*"
description: Shell CLI conventions
globs: ["**/bin/*"]
paths: ["**/bin/*"]
trigger: glob
---

# Shell CLI

Follow the [**Google** Shell Style Guide](https://google.github.io/styleguide/shellguide.html) and the shell rule file alongside these rules, which win over both in a conflict.
They cover a **CLI**, meaning any script that parses options, prints usage or runs subcommands, wherever the file is.
Any other script in `bin/` (*e.g.* a wrapper that passes its arguments on) follows the shell rule file alone.

## Layout

- Split the CLI into sections under a comment banner, as the example does: `Logging`, one section per domain, `CLI arguments`, `Main`.
- Declare the globals of a section at the top of the section.
- Keep cleanup, traps, `required_command` and `main` in the `Main` section.
- Write `main` as the steps of a run, with one call per step.
- Write a single function per unit (a tool, a platform) with a `case` on the action, called as `<unit> <action> [args]` (*e.g.* `github release <repo> <tag>`).
- Document once what each action of the unit functions takes and returns, above the function that calls the units or above the first unit, and skip the header on each unit.

## Arguments

- Parse arguments with a `while`/`case` loop, since `getopts` has no `--long-option`.
- Make `-h` print the usage and succeed, and make a parse error print the usage and return 2.
- Check that an option has a value before `shift 2`, since shifting past the last argument stops a POSIX sh.
- Check external commands with `required_command` in `main`, right after you parse the arguments (see the example).
- Offer `-n, --dry-run` on a command that changes remote or shared state (*e.g.* a registry, a release, a deployment), to run every read step and skip only the writes.
- Stop parsing options at `--`, and take every argument after it as a positional one, even one that starts with `-`, as the example does for its `file`.

## Usage

- Write the usage for the end user, and say what the command does for them.
- Write the usage in this order: `Usage:` line, one or two lines on what the command does, `Arguments:`, `Examples:`, `Options:`, `Requirements:`.
- Describe an option in one short clause that includes its default and its environment variable.
- List each command `main` checks on its own `Requirements:` line, as `- '<command>' command for <purpose>`.

## Example

A CLI has the banner sections, `main`, argument parsing and usage text, like this one, which writes a greeting into a file.

```sh
#!/bin/sh

set -e

# shellcheck disable=SC3040
(set -o pipefail >/dev/null 2>&1) && set -o pipefail

#####################################################################
#
# Logging
#
#####################################################################

red='\033[0;31m'
no_color='\033[0m'

error() {
  printf '%bERROR%b %s\n' "$red" "$no_color" "$1" >&2
  return 1
}

#####################################################################
#
# CLI arguments
#
#####################################################################

dry_run=
file=
help=
name=world

usage() {
  cat << 'EOF'
Usage: greet [-h] [-n] [--name <name>] [--] <file>

Write a greeting into a file.

Arguments:
  file  File to write the greeting into

Examples:
  # Greet Alice in hello.txt
  greet --name Alice hello.txt

Options:
  -n, --dry-run    Show the greeting, write nothing
  -h, --help       Show this help
  --name <name>    Name to greet (default: world)

Requirements:
  - 'dirname' command for the file directory
  - 'mktemp' command for the temporary file
  - 'mv' command to replace the file
EOF
}

value_required() {
  [ $# -ge 2 ] || {
    usage
    error "missing value for '$1'"
    return 2
  }
}

# Parses the CLI arguments.
#
# Globals:
#   dry_run, file, help, name (set)
#
# Returns:
#   2 on invalid arguments.
parse_arguments() {
  while [ $# -gt 0 ]; do
    case "$1" in
    -h | --help) usage; help=1; return 0 ;;
    -n | --dry-run) dry_run=1; shift ;;
    --name) value_required "$@" || return $?; name=$2; shift 2 ;;
    --name=*) name=${1#*=}; shift ;;
    --) file=${2:-$file}; break ;;
    -*) usage; error "unknown argument '$1'"; return 2 ;;
    *) file=$1; shift ;;
    esac
  done

  [ -n "$file" ] || {
    usage
    error "missing required file argument"
    return 2
  }
}

#####################################################################
#
# Main
#
#####################################################################

tmpfile=

cleanup() {
  [ -z "$tmpfile" ] || rm -f "$tmpfile"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

required_command() {
  if ! command -v "$1" >/dev/null 2>&1; then
    error "required command '$1' wasn't found, please install it"
    return 127
  fi
}

# Writes the greeting into the file, or only prints it in dry run.
main() {
  parse_arguments "$@" || return $?
  [ -z "$help" ] || return 0
  for cmd in dirname mktemp mv; do required_command "$cmd" || return $?; done

  if [ -n "$dry_run" ]; then
    echo "Hello, $name"
    return 0
  fi

  # same directory as the file, so the final mv is atomic
  tmpfile=$(mktemp "$(dirname "$file")/.greet.XXXXXX")
  echo "Hello, $name" > "$tmpfile"
  mv -f "$tmpfile" "$file"
}

main "$@"
```
