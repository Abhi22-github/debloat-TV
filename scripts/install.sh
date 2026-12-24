#!/usr/bin/env bash
# Build and install the launcher and Sleep Timer, then apply the theme, faster animations and clock screensaver.
# Needs JDK 17 or later (JAVA_HOME) and Android SDK 34 (ANDROID_HOME).
# Usage: TV_HOST=<tv ip> scripts/install.sh
set -euo pipefail
cd "$(dirname "$0")/.."
: "${TV_HOST:?set TV_HOST to the IP address of your TV}"
export TV_HOST
HOME_KEY_SERVICE=1 cleanyourtv/launcher/build-and-install.sh
cleanyourtv/addons/sleep-timer/build-and-install.sh
cleanyourtv/tools/theme.sh cleanyourtv/work/themes/mitv
scripts/tv.sh 'for k in window_animation_scale transition_animation_scale animator_duration_scale; do settings put global $k 0.5; done'
scripts/tv.sh 'settings put secure screensaver_components com.gathin.tvhome/.ClockDream; settings put secure screensaver_enabled 1'
echo "Done. Press Home on the remote."
