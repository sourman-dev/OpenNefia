---
title: "Vietnamese Localization for OpenNefia (XF40H PortMaster)"
description: "Complete 5-phase Vietnamese localization: engine i18n infrastructure, Vietnamese font, grammar env, vi->en fallback, and full translation of all 102 locale files (24,382 lines) across the 13 curated mods."
status: completed
priority: P1
effort: "5-7d"
branch: develop
tags: [i18n, vietnamese, portmaster, xf40h, localization]
created: 2026-12-04
---

# Plan: Vietnamese Localization for OpenNefia

## Scope & Real Metrics
Across the 13 curated PortMaster mods, there are **102 English locale files** totaling **24,382 lines** of Lua:
- `mod/base`: 60 files (11,206 lines)
- `mod/elona`: 30 files (12,719 lines — `item.lua` alone is 5,822 lines)
- 6 QoL/tool mods (`tools`, `ui_console`, `extra_config_options`, `autoexplore`, `autopickup`, `chat_bubbles`): 12 files (457 lines)

## Phases

| Phase | Title | Priority | Effort | Status | File |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | i18n Infrastructure, Font, Grammar, Fallback & Validator | P1 | 4h | completed | [phase-01-i18n-infra-font-grammar.md](./phase-01-i18n-infra-font-grammar.md) |
| 2 | Core UI, Menus, HUD, CharaMake, Controls, Config & QoL Mods | P1 | 6h | completed | [phase-02-core-ui-menus-hud-qol.md](./phase-02-core-ui-menus-hud-qol.md) |
| 3 | Core Gameplay: Actions, Combat, Skills, Magic, Traits & Buffs | P1 | 1d | completed | [phase-03-gameplay-combat-skills-magic.md](./phase-03-gameplay-combat-skills-magic.md) |
| 4 | World, Monsters, Quests & 800+ Items (`elona/item.lua`) | P1 | 2d | completed | [phase-04-world-monsters-quests-items.md](./phase-04-world-monsters-quests-items.md) |
| 5 | Dialogues, Books, Manual & Full QA Pass | P2 | 1.5d | completed | [phase-05-dialogues-books-manual-qa.md](./phase-05-dialogues-books-manual-qa.md) |

## References
- Standardized terminology: [glossary-vi.md](./glossary-vi.md)
- Automated checker: `portmaster/check_vi_locale.py`
