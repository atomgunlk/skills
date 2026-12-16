#!/usr/bin/env bash
# Fail when skills/ changed but the plugin version did not go up.
# Usage: check-version-bump.sh [base-ref]   (default: origin/main)
set -euo pipefail

BASE="$(git merge-base "${1:-origin/main}" HEAD)"
MANIFEST=.claude-plugin/plugin.json

if git diff --quiet "$BASE" HEAD -- skills; then
  echo "ok: no change in skills/"
  exit 0
fi

old="$(git show "$BASE:$MANIFEST" | jq -er .version)"
new="$(git show "HEAD:$MANIFEST" | jq -er .version)"
highest="$(printf '%s\n%s\n' "$old" "$new" | sort -V | tail -1)"

# Claude Code skips the update when the version string is the same.
if [ "$old" = "$new" ] || [ "$highest" != "$new" ]; then
  echo "error: skills/ changed, but version in $MANIFEST is $new (base: $old). Increase it." >&2
  exit 1
fi
echo "ok: version $old -> $new"
