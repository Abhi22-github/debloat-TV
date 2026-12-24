#!/usr/bin/env bash
# Turn off the apps in one list. Nothing is uninstalled; scripts/restore.sh turns them back on.
# Usage: TV_HOST=<tv ip> scripts/debloat.sh lists/1-telemetry.txt
set -euo pipefail
exec "$(dirname "$0")/../cleanyourtv/tools/disable.sh" "${1:?give a list, e.g. lists/1-telemetry.txt}"
