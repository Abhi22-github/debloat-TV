#!/usr/bin/env bash
# Undo everything: apps, stock launcher, DNS, animations, screensaver and remote helpers.
# These are the values a MiTV-AXFR1 had out of the box. Turns off ALL accessibility services.
# Usage: TV_HOST=<tv ip> scripts/restore.sh
set -uo pipefail
cd "$(dirname "$0")/.."
export TV_HOST="${TV_HOST:?set TV_HOST to the IP address of your TV}"
scripts/tv.sh --probe >/dev/null || { echo "Cannot reach $TV_HOST. Turn USB debugging on and check the IP." >&2; exit 1; }
rc=0
scripts/tv.sh 'pm enable com.google.android.tvlauncher'
for l in lists/4-setup-wizard.txt lists/3-preloads.txt lists/2-patchwall.txt lists/1-telemetry.txt; do
  cleanyourtv/tools/restore.sh "$l" || rc=1
done
scripts/tv.sh 'settings put global window_animation_scale 1.0; settings put global transition_animation_scale 1.0; settings delete global animator_duration_scale'
scripts/tv.sh 'settings put secure screensaver_components com.google.android.backdrop/.Backdrop'
scripts/tv.sh 'settings delete global private_dns_mode; settings delete global private_dns_specifier'
cleanyourtv/addons/sleep-timer/build-and-install.sh --uninstall
scripts/tv.sh 'settings delete secure enabled_accessibility_services; settings put secure accessibility_enabled 0'
[ $rc -eq 0 ] && echo "Restored." || echo "Finished with errors, see above." >&2
exit $rc
