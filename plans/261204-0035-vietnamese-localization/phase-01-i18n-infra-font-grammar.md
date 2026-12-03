---
phase: 1
title: "i18n Infrastructure, Font, Grammar, Fallback & Validator"
status: completed
priority: P1
effort: "4h"
dependencies: []
---

# Phase 1: i18n Infrastructure, Font, Grammar, Fallback & Validator

## Overview
Enable full Vietnamese language support in OpenNefia's engine: bundle a Vietnamese-capable TTF font, register `base.vietnamese`, add `vi` grammar sandbox + `Itemname.vi` + `vi → en` fallback, fix hardcoded English strings and word wrapping, and create `portmaster/check_vi_locale.py`.

## Related Code Files
- Create: `src/data/font/vietnamese.ttf`, `src/data/font/vietnamese-bold.ttf`
- Create: `src/internal/i18n/env/vi.lua`
- Create: `portmaster/check_vi_locale.py`
- Modify: `src/internal/draw.lua`
- Modify: `src/mod/base/data/language.lua`
- Modify: `src/internal/data/config_option.lua`
- Modify: `src/internal/i18n/init.lua`
- Modify: `src/api/Talk.lua`
- Modify: `src/api/gui/menu/MainTitleMenu.lua`
- Modify: `src/api/gui/QuickMenuPrompt.lua`
- Modify: `src/api/gui/hud/UiAutoTurn.lua`
- Modify: `src/api/gui/hud/UiMessageWindow.lua`
- Modify: `src/game/field_layer.lua`
- Modify: `src/mod/elona/api/Itemname.lua`

## Success Criteria
- [x] `base.vietnamese` (`vi`) registered and selectable in Config → Language (default `base.vietnamese`).
- [x] `vietnamese.ttf` renders all 44 Vietnamese diacritic test characters cleanly.
- [x] Missing `vi` keys fall back cleanly to `en` without `<missing>` or crashes.
- [x] `UiMessageWindow` wraps Vietnamese at word boundaries.
