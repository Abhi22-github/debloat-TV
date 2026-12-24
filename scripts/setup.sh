#!/usr/bin/env bash
# Download CleanYourTV at the version this was made for, add the changes in patches/ and build the theme folder.
# Usage: scripts/setup.sh
set -euo pipefail
cd "$(dirname "$0")/.."
COMMIT=2e51b2920d3c1162cdc1cbbcb760ff745a34e29a
[ -e cleanyourtv ] && { echo "cleanyourtv/ already exists. Remove it to start again." >&2; exit 1; }
git clone --quiet https://github.com/Gathin23/cleanyourtv cleanyourtv
git -C cleanyourtv checkout --quiet "$COMMIT"
git -C cleanyourtv apply "$PWD/patches/mitv.patch"
python3 -m venv cleanyourtv/tools/venv
cleanyourtv/tools/venv/bin/pip install --quiet -r cleanyourtv/tools/requirements.txt
theme=cleanyourtv/work/themes/mitv
mkdir -p "$theme"
cp -R cleanyourtv/themes/ambient-glass/wallpapers "$theme/"
cp theme/config.json "$theme/"
while read -r name source; do cp "cleanyourtv/$source" "$theme/wallpapers/$name"; done < theme/extra-wallpapers.txt
cat theme/extra-captions.txt >> "$theme/wallpapers/captions.txt"
echo "Ready. Next: TV_HOST=<tv ip> scripts/tv.sh --probe"
