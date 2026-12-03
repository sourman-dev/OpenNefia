# PortMaster / XF40H Handheld Guide

This fork includes dedicated runtime, UI, performance, and packaging support for the **XF40H** handheld (ARM64, ArkOS4Clone, 4" 720x720 screen, PortMaster shared **LÖVE 11.5** runtime).

## 1. Runtime Environment Constraints

- **Activation flag**: `portmaster/OpenNefia.sh` exports `PORTMASTER=1`, redirects `XDG_DATA_HOME` and `XDG_CONFIG_HOME` to `$GAMEDIR/savedata`, launches `gptokeyb` with `opennefia.gptk`, and invokes `$LOVE_RUN .` inside `$GAMEDIR/gamedata` logging to `$GAMEDIR/log.txt`.
- **LuaJIT interpreter mode**: PortMaster's aarch64 LÖVE 11.5 bundles LuaJIT 2.1.0-beta3 with `jit.status() == false`. Avoid heavy pure-Lua loops, redundant serialization, or per-frame allocations.
- **No `libvips` & no virtual keyboard**:
  - BMP assets are pre-converted at build time (`portmaster/convert_bmp_to_png.sh` -> `.png` + `.ck0.png` via ImageMagick) so the runtime never falls back to slow pure-Lua BMP decoding.
  - Because XF40H has no OSK/virtual keyboard, `CharacterFinalizeMenu` rolls gender-matched English names during `reroll()` (`Text.random_english_name(chara.gender)`) and skips `TextPrompt` on `PORTMASTER=1` when confirming character creation.

## 2. Engine Adaptations Guarded by `PORTMASTER=1`

| File | Adaptation |
| :--- | :--- |
| `src/conf.lua` | Borderless desktop fullscreen (`0x0`, `fullscreentype = "desktop"`, `resizable = false`, `console = false`) |
| `src/main.lua` | Skips `input.poll_joystick_axes()` (handled cleanly via `gptokeyb`) |
| `src/internal/draw.lua` | `WIDTH = 720`, font boost `min(round(size * 1.2), size + 4)`, `"normal"` hinting, `"linear"` filter, `draw.draw_loading_status(msg, portmaster_only)` |
| `src/api/SaveFs.lua` | Writes uncompressed `binser` with `"NRAW"` 4-byte header (skips slow ARM64 gzip); `decompress()` reads both `"NRAW"` and legacy `gzip` saves |
| `src/api/Map.lua` | `MAX_MAP_CACHE = 10` (prevents eviction/double-serialization of the 9 new-game maps); shows `"Đang lưu bản đồ... (i/N)"` during `Map.flush_cache()` |
| `src/mod/elona/data/scenario.lua` | Shows `"Đang khởi tạo thế giới... (i/N)"` and `"Đang tạo nhà thám hiểm..."` via `Draw.draw_loading_status(..., true)` |
| `src/api/gui/UiList.lua` | Default `item_height = 23` (vs `19` on desktop) for small-screen readability |
| `src/api/gui/menu/FeatsMenu.lua` | `page_max = 13`, `height = 454`, pixel-clamped name/detail columns via `Ui.cutoff_text` |
| `src/api/gui/menu/chara_make/SelectAliasMenu.lua` | `420x500` window, `item_height = 21` so all 17 rows stay above footer |
| `src/api/gui/menu/chara_make/UiRaceInfo.lua` | Pixel-based 425px wrap at font 12, dynamic Y layout for `Thưởng chỉ số` / `Kỹ năng khởi đầu`, pixel-clamped skill lines |
| `src/api/gui/menu/CharacterSheetMenu.lua` | Widened label->value X offsets + concise Vietnamese labels + localized potential grades |
| `src/api/gui/QuickMenuPrompt.lua` | Handheld-friendly radial/paged quick menu with localized labels & D-Pad/A/B/L2/R2 hint bar |
| `src/game/field_layer.lua` | `cycle_zoom()` camera zoom toggle with localized toast (`ui.zoom_level`) |

## 3. Gamepad Controls (`portmaster/opennefia/opennefia.gptk`)

| XF40H Button | Mapped Key | In-Game Action |
| :--- | :--- | :--- |
| D-Pad / Left Stick | Arrow keys | Move / Menu navigation |
| Right Stick | Numpad `8/2/4/6` | Secondary directional input |
| `A` | `Enter` | Confirm / Interact / Reroll |
| `B` | `Left Shift` | Cancel / Back / Run |
| `X` | `x` | Quick Inventory / Use |
| `Y` | `z` | Quick Menu Wheel (`QuickMenuPrompt`) |
| `L1` / `R1` | `g` / `f` | Pick up (`get`) / Fire (`fire`) |
| `L2` / `R2` | `kp_minus` / `kp_plus` | Previous / Next page (or wheel tab) |
| `L3` / `R3` | `a` / `F6` | Skill (`a`) / Cycle camera zoom (`F6`) |
| `Select` (`back`) | `i` | Inventory / Examine |
| `Start` | `Esc` | Menu / Cancel |
| `Select + Start` | PortMaster default | Force quit |

## 4. Build & SD Card Deployment

```bash
# 1. Verify Vietnamese locales & font glyphs
python3 portmaster/check_vi_locale.py

# 2. Build dist/portmaster/opennefia (13 curated mods + 270 BMP->PNG conversions)
./portmaster/build.sh

# 3. Deploy to XF40H SD card (macOS) preserving savedata/ and stripping AppleDouble ._* files
COPYFILE_DISABLE=1 cp -f dist/portmaster/OpenNefia.sh /Volumes/EASYROMS/ports/OpenNefia.sh
COPYFILE_DISABLE=1 rsync -rt --delete --exclude='savedata/' --exclude='log.txt' \
  dist/portmaster/opennefia/ /Volumes/EASYROMS/ports/opennefia/
find /Volumes/EASYROMS/ports/opennefia -name '._*' -delete
rm -f /Volumes/EASYROMS/ports/._OpenNefia.sh
```
