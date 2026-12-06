#!/bin/sh
# Render each card in cards.html to a 2x PNG with headless Chrome.
# Usage: sh brand/render.sh   (writes brand/out/*.png; copies the README banner to brand/banner.png)
# Set CHROME to your Chrome binary if it isn't in the default macOS place.
set -e
cd "$(dirname "$0")"
mkdir -p out
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
for spec in banner:1280x640 s-rules:900x260 s-checks:900x260 s-one:900x260 portrait:1080x1350; do
  id=${spec%%:*}; size=${spec#*:}; w=${size%x*}; h=${size#*x}
  rm -f "out/$id.png"
  # Chrome can exit non-zero after a good screenshot (display-link noise on macOS), so check the file instead.
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=2 \
    --default-background-color=00000000 --virtual-time-budget=10000 \
    --window-size="$w,$h" --screenshot="out/$id.png" "file://$PWD/cards.html?card=$id" >/dev/null 2>&1 || true
  [ -s "out/$id.png" ] || { echo "render failed: $id" >&2; exit 1; }
  echo "out/$id.png $(sips -g pixelWidth -g pixelHeight "out/$id.png" | awk '/pixel/{printf $2" "}')"
done
# The README shows the banner at 1x size (1280x640, also GitHub's social preview size, which must stay under 1 MB).
sips -z 640 1280 out/banner.png --out banner.png >/dev/null
echo "banner.png $(sips -g pixelWidth -g pixelHeight banner.png | awk '/pixel/{printf $2" "}')$(du -k banner.png | cut -f1) KB"
