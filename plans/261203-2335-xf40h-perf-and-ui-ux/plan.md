---
title: "XF40H Performance & Handheld UI/UX Optimization"
description: "Reduce map transition load times from ~60s+ to <5s and redesign fonts, canvas layout, camera zoom, HUD, and skill wheel for the 4-inch 720x720 XF40H display."
status: completed
priority: P1
effort: "2-3d"
branch: develop
tags: [portmaster, xf40h, performance, ui-ux, love2d]
created: 2026-12-03
---

# Plan: XF40H Performance & Handheld UI/UX Optimization

## Problem Statement
OpenNefia boots and plays on XF40H (ARM64 / ArkOS4Clone / LÖVE 11.5 / 4" 720×720 screen), but two major issues block real playability:
1. **Map transitions take ~60 seconds or more** per scene change.
2. **UI, fonts, HUD, and the skill/action wheel (`QuickMenuList`) are far too small and blurry** on the 4-inch 720×720 display (currently rendering an `800×600` desktop canvas downscaled `0.9×` to `720×540` with 180px of black letterbox bars and `"mono"`/`"nearest"` font rendering).

## Phases

| Phase | Title | Priority | Effort | Status | File |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | Profiling Telemetry, Mod Trimming & Renderer Reuse | P1 | 3h | completed | [phase-01-profiling-and-quick-perf.md](./phase-01-profiling-and-quick-perf.md) |
| 2 | Build-Time BMP→PNG Conversion, PCC Fast Path & Map LRU Cache | P1 | 6h | completed | [phase-02-asset-pipeline-and-map-cache.md](./phase-02-asset-pipeline-and-map-cache.md) |
| 3 | Native 720×720 Canvas, Sharp Scaled Fonts & Camera Zoom | P1 | 5h | completed | [phase-03-handheld-display-fonts-zoom.md](./phase-03-handheld-display-fonts-zoom.md) |
| 4 | Enlarged Skill Wheel, 720px HUD Polish & XF40H Verification | P1 | 6h | completed | [phase-04-wheel-hud-and-verification.md](./phase-04-wheel-hud-and-verification.md) |

## Target Success Metrics
- **Revisited map transition** (e.g., World Map ↔ Vernis / Home): **< 1 second** (down from ~60s+).
- **First-time map generation / dungeon entry**: **< 5–8 seconds** (down from ~60s+).
- **Full 720×720 utilization**: 0px black bars; all menus fit within 720px without clipping.
- **Readability**: Crisp antialiased text legible at normal handheld viewing distance; skill wheel centered and ~1.85× larger with comfortable D-pad/L1/R1 navigation.
- **Desktop compatibility**: Zero regressions when `PORTMASTER` env var is unset.
