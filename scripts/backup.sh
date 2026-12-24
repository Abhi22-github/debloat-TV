#!/usr/bin/env bash
# Save the TV's apps and settings to backup/ before changing anything. The folder stays off Git.
# Usage: TV_HOST=<tv ip> scripts/backup.sh
set -euo pipefail
cd "$(dirname "$0")/.."
out="backup/$(date +%Y%m%d-%H%M)"; mkdir -p "$out"
scripts/tv.sh 'pm list packages' > "$out/packages.txt"
scripts/tv.sh 'pm list packages -d' > "$out/disabled.txt"
scripts/tv.sh 'getprop' > "$out/getprop.txt"
for t in global secure system; do scripts/tv.sh "settings list $t" > "$out/settings-$t.txt"; done
echo "Saved to $out"
