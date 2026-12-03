---
phase: 1
title: "Profiling Telemetry, Mod Trimming & Renderer Reuse"
status: completed
priority: P1
effort: "3h"
dependencies: []
---

# Phase 1: Profiling Telemetry, Mod Trimming & Renderer Reuse

## Overview
Add per-stage timing instrumentation to map transitions so XF40H bottlenecks are measured objectively in `log.txt`, remove redundant shader/atlas rebuilds on every map switch, and trim non-essential dev/experimental mods from the PortMaster build.

## Related Code Files
- Modify: `src/api/Map.lua`
- Modify: `src/api/gui/Pcc.lua`
- Modify: `src/api/gui/MapRenderer.lua`
- Modify: `src/internal/field_renderer.lua`
- Modify: `src/internal/layer/chip_layer.lua`
- Modify: `src/game/startup.lua`
- Modify: `portmaster/build.sh`

## Success Criteria
- [x] `log.txt` prints exact ms per sub-step of every map transition under `PORTMASTER=1`.
- [x] `MapRenderer:set_map` reuses initialized layers, shaders, and `shadow_atlas` without duplicate `on_theme_switched` calls.
- [x] PortMaster build loads curated core + QoL mods (`PORTMASTER_ALL_MODS=1` escape hatch preserved).
