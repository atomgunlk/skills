#!/usr/bin/env bash
# Fail when plugin.json and the skill folders do not list the same skills.
set -euo pipefail

cd "$(dirname "$0")/.."

listed="$(jq -r '.skills[]' .claude-plugin/plugin.json | sort)"
found="$(find ./skills -name SKILL.md -exec dirname {} \; | sort)"

# Claude Code does not load a skill in a category folder unless plugin.json lists it.
if ! diff <(echo "$listed") <(echo "$found"); then
  echo "error: '<' is only in plugin.json, '>' is only on disk" >&2
  exit 1
fi
echo "ok: all skills are listed"
