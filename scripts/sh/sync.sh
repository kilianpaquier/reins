#!/bin/sh

set -e

dir="$(realpath "$(dirname "$0")")"
root="$dir/../.."

# antigravity and devin read agents/*.md, which keep their own frontmatter
for source in "$root"/plugins/*/.apm/agents/*.agent.md; do
  target="${source%/.apm/*}/agents/$(basename "$source" .agent.md).md"
  frontmatter="$(awk '{ print } /^---$/ && ++n == 2 { exit }' "$target")"
  body="$(awk 'n >= 2 { print } /^---$/ { n++ }' "$source")"
  printf '%s\n%s\n' "$frontmatter" "$body" > "$target"
done
