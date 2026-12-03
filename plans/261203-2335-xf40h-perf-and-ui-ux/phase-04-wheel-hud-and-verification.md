---
phase: 4
title: "Enlarged Skill Wheel, 720px HUD Polish & XF40H Verification"
status: completed
priority: P1
effort: "6h"
dependencies: [2, 3]
---

# Phase 4: Enlarged Skill Wheel, 720px HUD Polish & XF40H Verification

## Overview
Redesign the Quick Menu (`QuickMenuPrompt` / `QuickMenuList`) into a large centered radial menu, adapt the bottom HUD (`UiMessageWindow`, `UiStatsBar`, `UiMinimap`, bottom widgets) for `720×720`, polish `opennefia.gptk`, and verify the PortMaster build.

## Related Code Files
- Modify: `src/api/gui/QuickMenuPrompt.lua`
- Modify: `src/api/gui/QuickMenuList.lua`
- Modify: `src/api/gui/hud/UiMessageWindow.lua`
- Modify: `src/api/gui/hud/UiStatsBar.lua`
- Modify: `src/api/gui/hud/UiMinimap.lua`
- Modify: `src/api/gui/hud/UiLevel.lua`
- Modify: `src/api/gui/hud/UiGoldPlatinum.lua`
- Modify: `src/api/gui/hud/UiBuffs.lua`
- Modify: `src/api/gui/hud/UiStatusEffects.lua`
- Modify: `src/api/gui/hud/UiAutoTurn.lua`
- Modify: `src/game/field_layer.lua`
- Modify: `src/internal/draw.lua`
- Modify: `portmaster/opennefia/opennefia.gptk`

## Success Criteria
- [x] Quick Wheel opens centered, ~1.85× larger, clearly legible, and controllable via D-pad + A + L1/R1.
- [x] Bottom HUD fits `720px` width cleanly without clipping or overlap.
- [x] PortMaster build passes syntax/smoke checks and is synced to `/Volumes/EASYROMS/ports/` if mounted.
