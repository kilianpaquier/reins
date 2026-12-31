#!/bin/sh

set -e

dir="$(realpath "$(dirname "$0")")"
root="$dir/../.."
base="$(git -C "$root" merge-base HEAD origin/main)"

bump_minor() {
  echo "$1" | awk -F. '{ print $1 "." $2 + 1 ".0" }'
}

bump_plugin() {
  plugin_dir="$root/plugins/$1"
  # a deleted plugin still shows up in git status
  [ -f "$plugin_dir/apm.yml" ] || return 0

  old="$(sed -n 's/^version: //p' "$plugin_dir/apm.yml")"
  # a plugin missing from $base has no released version, and keeps the one it was created with
  committed="$(git -C "$root" show "$base:plugins/$1/apm.yml" 2>/dev/null | sed -n 's/^version: //p')"
  [ "$old" = "$committed" ] || return 0

  new="$(bump_minor "$old")"
  sed -i "s/^version: $old$/version: $new/" "$plugin_dir/apm.yml"
  find "$plugin_dir" -maxdepth 2 -name plugin.json -exec sed -i "s/\"$old\"/\"$new\"/" {} +
}

touched_plugins="$(git -C "$root" status --porcelain -- plugins | cut -c4- | cut -d/ -f2 | sort -u)"
for plugin in $touched_plugins; do
  bump_plugin "$plugin"
done

if ! command -v apm >/dev/null 2>&1; then
  echo "required command 'apm' wasn't found, please install it" >&2
  exit 127
fi
(cd "$root" && apm pack)
