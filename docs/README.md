# OpenNefia Documentation Index (LLM-First Reference)

This documentation suite is structured for fast onboarding by LLM coding agents and human contributors working on this OpenNefia fork (LÖVE 11.5, PortMaster XF40H handheld target, 100% Vietnamese localization).

## Document Map

| Task / Question | Read This First |
| :--- | :--- |
| Directory layout, LOC breakdown, startup sequence, key files | [codebase-summary.md](./codebase-summary.md) |
| Game loop, draw/UI/tile layers, OOP mixins, maps, SaveFs & rendering | [system-architecture.md](./system-architecture.md) |
| **Writing or debugging mods** (sandbox, `data`, `Event`, `Advice`, hotload) | [modding-guide.md](./modding-guide.md) |
| Translation pipeline, `i18n` sandboxes, `vi -> en` fallback, validator | [localization-and-i18n.md](./localization-and-i18n.md) |
| XF40H / PortMaster `PORTMASTER=1` overrides, controls, build & SD deploy | [portmaster-xf40h-guide.md](./portmaster-xf40h-guide.md) |
| Coding invariants, strict mode, sandbox gotchas, verification commands | [code-standards.md](./code-standards.md) |
| Upstream author's original high-level architecture notes | [ARCHITECTURE.md](./ARCHITECTURE.md) |

## Quick Facts (Zero-Scan Cheat Sheet)

- **Runtime**: LÖVE 11.x (LuaJIT 2.1). Desktop uses `love src/`; PortMaster handheld runs `PORTMASTER=1` on ARM64 ArkOS4Clone (720x720) with `jit.status == false`.
- **Entry chain**: `src/boot.lua` -> `src/main.lua` -> `src/game/startup.lua` -> `src/game/field_logic.lua` -> `src/mod/elona/data/scenario.lua`.
- **Mod sandbox rule**: Code under `src/mod/<id>/` runs in a restricted `setfenv` sandbox (`src/internal/env.lua`) with `thirdparty/strict.lua` enabled. **Globals `os`, `io`, `love`, and `require("internal.*")` / `require("game.*")` are forbidden inside mods** — use `api.*` modules instead.
- **Curated PortMaster mods (13)**: `base`, `extlibs`, `plot`, `tools`, `elona_sys`, `elona`, `ui_console`, `extra_config_options`, `autoexplore`, `autopickup`, `damage_popups`, `chat_bubbles`, `simple_indicators`.
- **Localization**: Default language is `base.vietnamese` (`vi`), 102/102 files (100%) across the 13 curated mods, bundled `vietnamese.ttf` / `vietnamese-bold.ttf`, automatic `vi -> en` fallback.
- **Verification commands**:
  - Syntax check: `luac -p <file.lua>`
  - Locale & glyph check: `python3 portmaster/check_vi_locale.py`
  - PortMaster bundle build: `./portmaster/build.sh`
