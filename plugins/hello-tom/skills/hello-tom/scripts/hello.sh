#!/usr/bin/env bash
set -euo pipefail

name="${1:-Tom}"
echo "Hello, ${name}! 👋"
echo "time: $(date '+%Y-%m-%d %H:%M:%S')"
echo "cwd:  $(pwd)"
