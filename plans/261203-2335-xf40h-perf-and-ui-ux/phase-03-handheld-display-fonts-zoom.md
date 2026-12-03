---
phase: 3
title: "Native 720×720 Canvas, Sharp Scaled Fonts & Camera Zoom"
status: completed
priority: P1
effort: "5h"
dependencies: [1]
---

# Phase 3: Native 720×720 Canvas, Sharp Scaled Fonts & Camera Zoom

## Overview
Reclaim 100% of the XF40H's 4-inch `720×720` screen, replace `"mono"`/`"nearest"` tiny fonts with crisp antialiased scaled fonts, and add gameplay tilemap camera zoom.

## Related Code Files
- Modify: `src/internal/draw.lua`
- Modify: `src/api/gui/menu/chara_make/CharaMakeCaption.lua`
- Modify: `src/api/gui/UiList.lua`
- Modify: `src/api/gui/MapRenderer.lua`
- Modify: `src/game/field_layer.lua`

## Success Criteria
- [x] Full `720×720` screen used on XF40H with zero black bars.
- [x] All menus fit within `720px` with readable antialiased fonts and zero row overlap.
- [x] Gameplay map tiles render crisply at `1.35×` default zoom (cyclable `1.0× / 1.35× / 1.6×`).
