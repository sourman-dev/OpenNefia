#!/bin/bash
set -euo pipefail

TARGET_DIR="${1:-}"
if [ -z "$TARGET_DIR" ] || [ ! -d "$TARGET_DIR" ]; then
  echo "Usage: $0 <gamedata-dir>"
  exit 1
fi

if ! command -v magick >/dev/null 2>&1; then
  echo "ERROR: ImageMagick ('magick') is required for build-time BMP->PNG conversion."
  exit 1
fi

BMP_LIST="$(mktemp)"
find "$TARGET_DIR" -type f -name '*.bmp' | sort > "$BMP_LIST"
TOTAL=$(wc -l < "$BMP_LIST" | tr -d ' ')

if [ "$TOTAL" -eq 0 ]; then
  echo "==> No .bmp files found to convert."
  rm -f "$BMP_LIST"
  exit 0
fi

echo "==> Converting $TOTAL BMP files to PNG + key-color PNG..."

convert_one() {
  local f="$1"
  local base="${f%.bmp}"
  local out_opaque="${base}.png"
  local out_ck0="${base}.ck0.png"

  magick "$f" -strip -define png:color-type=6 "$out_opaque"
  magick "$f" -strip -alpha set -fuzz 0% -transparent "#000000" -define png:color-type=6 "$out_ck0"
  rm -f "$f"
}
export -f convert_one

cat "$BMP_LIST" | xargs -P 8 -I {} bash -c 'convert_one "$@"' _ {}

rm -f "$BMP_LIST"
echo "==> BMP->PNG conversion complete ($TOTAL files)."
