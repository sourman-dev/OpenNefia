---
phase: 2
title: "Core UI, Menus, HUD, CharaMake, Controls, Config & QoL Mods"
status: completed
priority: P1
effort: "6h"
dependencies: [1]
---

# Phase 2: Core UI, Menus, HUD, CharaMake, Controls, Config & QoL Mods

## Overview
Translate all core UI, title screen, character creation, inventory/equipment controls, config menus, journal, race/class/scenario descriptions, and the 6 QoL/tool mods so ~75% of daily visible screens are in natural Vietnamese.

## Related Code Files
- Create: `src/mod/base/locale/vi/*.lua` (core UI, menus, chara_make, config, controls, misc, system)
- Create: `src/mod/elona/locale/vi/{race,class,scenario,config,body_part}.lua`
- Create: `src/mod/{autoexplore,autopickup,chat_bubbles,extra_config_options,ui_console,tools}/locale/vi/*.lua`

## Success Criteria
- [x] Title menu, Options, Character Creation, Quick Wheel, Inventory/Skills/Sheet UI, and QoL mods display in clean Vietnamese.
- [x] `python3 portmaster/check_vi_locale.py` reports 0 syntax errors and 0 missing font glyphs.
- [x] Smoke test with `PORTMASTER=1 love .` boots into Vietnamese with 0 Lua errors.
