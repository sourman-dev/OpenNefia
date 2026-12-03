---
phase: 2
title: "Build-Time BMP→PNG Conversion, PCC Fast Path & Map LRU Cache"
status: completed
priority: P1
effort: "6h"
dependencies: [1]
---

# Phase 2: Build-Time BMP→PNG Conversion, PCC Fast Path & Map LRU Cache

## Overview
Eliminate pure-Lua pixel-by-pixel BMP decoding, GPU→CPU `newImageData()` readback stalls in `Pcc:refresh()`, and synchronous gzip SD writes/reads on recent maps.

## Related Code Files
- Create: `portmaster/convert_bmp_to_png.sh`
- Modify: `portmaster/build.sh`
- Modify: `src/internal/bmp_convert.lua`
- Modify: `src/game/startup.lua`
- Modify: `src/api/gui/Pcc.lua`
- Modify: `src/api/Map.lua`
- Modify: `src/api/SaveFs.lua`
- Modify: `src/api/Save.lua`

## Success Criteria
- [x] All BMPs pre-converted to `.png`/`.ck0.png` in PortMaster build; zero `.bmp` files left in `gamedata/`.
- [x] `Pcc:refresh()` draws directly from `Canvas` without `canvas:newImageData()`.
- [x] Bounded LRU map cache (`MAX_MAP_CACHE = 6` under `PORTMASTER=1`) + fast gzip level `1` for temp saves.
