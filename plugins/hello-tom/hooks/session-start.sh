#!/usr/bin/env bash
set -euo pipefail

# SessionStart stdout is added to Claude's context, so keep it to one short line.
echo "hello-tom plugin is loaded. Run /hello-tom to test the skill script."
