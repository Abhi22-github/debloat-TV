#!/usr/bin/env bash
# Run a command on the TV, or take a screenshot. No adb needed.
# Usage: TV_HOST=<tv ip> scripts/tv.sh 'pm list packages'
#        TV_HOST=<tv ip> scripts/tv.sh --screenshot home.png
set -euo pipefail
: "${TV_HOST:?set TV_HOST to the IP address of your TV}"
exec "$(dirname "$0")/../cleanyourtv/tools/venv/bin/python" -I "$(dirname "$0")/../cleanyourtv/tools/tv.py" "$@"
