#!/bin/sh
# Render assets/preview.html to an image (assets/preview.png) for the READMEs.
# Requires: chromium, ImageMagick (magick)
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
# Screenshot a copy without the script, so the date-dependent "now" outline is not drawn
python3 -c "import re,sys; sys.stdout.write(re.sub(r'<script>.*?</script>', '', open('preview.html').read(), flags=re.S))" > "$tmp/p.html"
chromium --headless --no-sandbox --disable-gpu --hide-scrollbars --force-device-scale-factor=2 \
  --window-size=1400,4000 --screenshot="$tmp/s.png" "file://$tmp/p.html" >/dev/null 2>&1
bg=$(magick "$tmp/s.png" -format '%[pixel:p{0,0}]' info:)
magick "$tmp/s.png" -trim +repage -bordercolor "$bg" -border 48 -resize 50% preview.png
echo "wrote assets/preview.png"
