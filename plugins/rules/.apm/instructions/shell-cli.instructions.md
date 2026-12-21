---
alwaysApply: false
applyTo: "**/bin/*"
description: Shell CLI conventions
globs: ["**/bin/*"]
paths: ["**/bin/*"]
trigger: glob
---

# Shell CLI

Follow the [**Google** Shell Style Guide](https://google.github.io/styleguide/shellguide.html) and the shell rule file alongside these rules, which override both on any conflict.
They cover a **CLI**, a script that parses options, prints usage or dispatches actions to subcommands, wherever it lives.
Any other script in `bin/` (*e.g.* a wrapper passing its arguments through) follows the shell rule file alone.

## Layout

- Split the CLI into banner-commented sections (see the example): `Logging`, one section per domain, `CLI arguments`, `Main`.
- Declare each section's globals at its top.
- Keep cleanup, traps, `required_command` and `main` in `Main`.
- Write `main` as the steps of a run, one call per step.
- Write one function per unit (a tool, a platform) with a `case` on the action, called as `<unit> <action> [args]` (*e.g.* `github release <repo> <tag>`), which keeps each unit in one function.
- Document a unit's action contract once, above the dispatcher or the first unit function, and skip the header on the unit functions it covers.

## Arguments

- Parse arguments with a `while`/`case` loop, since `getopts` has no `--long-option`.
- Make `-h` print usage and succeed, and a parse error print usage and return 2.
- Check an option has a value before `shift 2`, since shifting past the last argument aborts a POSIX sh.
- Check external commands with `required_command` in `main`, right after argument parsing (see the example).
- Offer `-n, --dry-run` on a command that changes remote or shared state (*e.g.* a registry, a release, a deployment), running every read step and skipping only the writes.
- Stop parsing options at `--`, taking the arguments after it as positional ones even when they start with `-`, as the example does for its `file`.

## Usage

- Write the usage for the end user, saying what the command does for them.
- Order it `Usage:` line, one or two lines on what the command does, `Arguments:`, `Examples:`, `Options:`, `Requirements:`.
- Keep an option description to one short clause, its default and environment variable included in that clause.
- List each command `main` checks on its own `Requirements:` line, as `- '<command>' command for <purpose>`.

## Example

A CLI adds the banner sections, `main`, argument parsing and usage text, like this one writing a greeting into a file.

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
