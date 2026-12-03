#!/bin/bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
OUT_DIR="$ROOT_DIR/dist/portmaster"
PORT_DIR="$OUT_DIR/opennefia"
GAMEDATA_DIR="$PORT_DIR/gamedata"
ZIP_PATH="$OUT_DIR/OpenNefia-PortMaster.zip"

if [ ! -f "$ROOT_DIR/src/graphic/character.bmp" ] || [ ! -f "$ROOT_DIR/src/mod/elona/sound/ok1.wav" ]; then
  echo "ERROR: Pre-copied Elona assets not found in src/graphic/ or src/mod/elona/sound/."
  echo "Run ./OpenNefia once locally first so assets are copied from src/deps/elona."
  exit 1
fi

echo "==> Cleaning previous PortMaster build..."
rm -rf "$OUT_DIR"
mkdir -p "$GAMEDATA_DIR" "$PORT_DIR/savedata"

echo "==> Copying PortMaster launcher and config..."
cp "$ROOT_DIR/portmaster/OpenNefia.sh" "$OUT_DIR/OpenNefia.sh"
chmod +x "$OUT_DIR/OpenNefia.sh"
cp "$ROOT_DIR/portmaster/opennefia/opennefia.gptk" "$PORT_DIR/opennefia.gptk"
cp "$ROOT_DIR/portmaster/opennefia/port.json" "$PORT_DIR/port.json"

if [ -f "$ROOT_DIR/src/data/icon.png" ]; then
  cp "$ROOT_DIR/src/data/icon.png" "$PORT_DIR/cover.png"
fi

echo "==> Copying game data (excluding deps/, test/, scratch/, Windows DLLs)..."
rsync -a \
  --exclude='deps/' \
  --exclude='deps' \
  --exclude='test/' \
  --exclude='scratch/' \
  --exclude='scratch.lua' \
  --exclude='.vscode/' \
  --exclude='.luacheckrc' \
  --exclude='midplay_lua.dll' \
  --exclude='*.DS_Store' \
  --exclude='mod/*' \
  "$ROOT_DIR/src/" "$GAMEDATA_DIR/"

mkdir -p "$GAMEDATA_DIR/mod"
if [ "${PORTMASTER_ALL_MODS:-0}" = "1" ]; then
  echo "==> Copying ALL mods (PORTMASTER_ALL_MODS=1)..."
  rsync -a --exclude='*/test/' --exclude='*.DS_Store' "$ROOT_DIR/src/mod/" "$GAMEDATA_DIR/mod/"
else
  CURATED_MODS=(
    base
    extlibs
    plot
    tools
    elona_sys
    elona
    ui_console
    extra_config_options
    autoexplore
    autopickup
    damage_popups
    chat_bubbles
    simple_indicators
  )
  echo "==> Copying curated mods (${#CURATED_MODS[@]} mods)..."
  for mod_id in "${CURATED_MODS[@]}"; do
    if [ -d "$ROOT_DIR/src/mod/$mod_id" ]; then
      rsync -a --exclude='test/' --exclude='*.DS_Store' "$ROOT_DIR/src/mod/$mod_id" "$GAMEDATA_DIR/mod/"
    fi
  done
fi

chmod +x "$ROOT_DIR/portmaster/convert_bmp_to_png.sh"
"$ROOT_DIR/portmaster/convert_bmp_to_png.sh" "$GAMEDATA_DIR"

echo "==> Creating PortMaster zip archive..."
(cd "$OUT_DIR" && zip -q -r "$ZIP_PATH" "OpenNefia.sh" "opennefia")

echo "==> Done!"
du -sh "$PORT_DIR" "$ZIP_PATH"
