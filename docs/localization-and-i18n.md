# Localization & i18n System

OpenNefia uses a Lua-based i18n engine (`src/internal/i18n/init.lua`) designed to support complex grammar (pronouns, plurals, capitalization, dynamic formatting) without external `.po`/gettext pipelines.

## 1. Locale Directory & Namespace Rules

Translations **must** live under `src/mod/<mod_id>/locale/<lang_code>/` (where `<lang_code>` is `"en"`, `"jp"`, or `"vi"`):
- **Root files** (`locale/<lang>/foo.lua`) load into the default `"base"` namespace (accessed via `I18N.get("key.path")`).
- **Subfolder files** (`locale/<lang>/<ns>/bar.lua`) load into namespace `<ns>` (accessed via `I18N.get("<ns>:key.path")`, e.g., `autopickup:target...` or `chat_bubbles:ui...`).
- **Prototype localization (`_` convention)**: Tables nested under `_ = { <mod_id> = { <entry_id> = { ... } } }` are indexed into `i18n.data[lang][<type>][<mod_id>.<entry_id>]` and queried via `I18N.localize("<type>", "<mod_id>.<entry_id>", "<field>", ...)`.
- **Execution sandbox**: Locale chunks run via `setfenv(chunk, env_tbl)` where `env_tbl` comes from `src/internal/i18n/env/<lang_code>.lua` (plus `get = i18n.get` and `rnd = Rand.rnd`). **Public API modules cannot be required inside locale files.**

## 2. Language Registration & Fallback Architecture

- **Language prototypes**: `src/mod/base/data/language.lua` registers `base.japanese` (`jp`), `base.english` (`en`), and `base.vietnamese` (`vi`). Default config in `src/internal/data/config_option.lua` is `"base.vietnamese"`.
- **Safe `vi -> en` fallback (`src/internal/i18n/init.lua`)**:
  - `i18n.switch_language(lang_id, force)` takes a **data ID** (e.g., `"base.vietnamese"`), NOT a bare language code (`"vi"`).
  - When switching to any non-`"en"` language, `switch_language` preloads `"en"` with `internal.i18n.env.en` first, then loads the target language with its own env.
  - `i18n.get`, `i18n.get_array`, and `i18n.localize` check `i18n.language` first and fall back to `"en"` if an entry is `nil`.
- **Non-locale fallbacks**:
  - Character tones (`src/api/Talk.lua`): `tone_proto.texts[I18N.language()] or tone_proto.texts["en"]`.
  - Cutscenes (`src/mod/elona_sys/scene/api/Scene.lua`): `scene_proto.content[I18N.language()] or scene_proto.content["en"]`. Opening scene `elona.story_0` has native Vietnamese content in `src/mod/elona/data/scene/vi.lua`, registered in `src/mod/elona/data/scene/init.lua`.

## 3. Vietnamese (`vi`) Implementation Details

- **Grammar sandbox (`src/internal/i18n/env/vi.lua`)**:
  - Provides `you`, `name`, `basename`, `itemname`, `itembasename`, `ordinal`, `s`, `is`, `have`, `does`, `he`, `his`, `him`, `his_owned`, `himself`, `trim_job` (no trailing space), `name_nojob`, `plural`, and UTF-8 Vietnamese `capitalize` via `VI_UPPER_MAP` (handles all lowercase Vietnamese diacritics like `đ -> Đ`, `ế -> Ế`, `ử -> Ử`).
  - When authoring Vietnamese locale functions, write natural Vietnamese sentences and omit unnecessary English conjugation calls (`s(_1)`, `is(_1)`, `have(_1)`).
- **Item name builder (`src/mod/elona/api/Itemname.lua`)**: Implements `itemname.vi(item, amount, no_article)` alongside `en` and `jp`.
- **Random names & titles (`src/mod/elona/api/Text.lua`)**:
  - `convert_en`, `random_name_internal`, and `random_title_internal` treat `"vi"` with Latin/English rules (`I18N.language() ~= "jp"`), preventing Japanese katakana fallback.
  - `Text.random_english_name(gender, prev_name)` draws from curated gender-specific English RPG name pools (`MALE_ENGLISH_NAMES`, `FEMALE_ENGLISH_NAMES`, <= 10 chars) used by `CharacterFinalizeMenu` on keyboardless handhelds.
- **Word wrapping (`src/api/gui/hud/UiMessageWindow.lua`)**: Uses whitespace-delimited word wrapping (`text:gmatch("%S*%s*")`) when `not I18N.is_fullwidth()`.
- **Fonts**: Bundled `src/data/font/vietnamese.ttf` and `src/data/font/vietnamese-bold.ttf` (full Vietnamese glyph coverage). Automatically selected in `src/internal/draw.lua` when `i18n.language == "vi"`.
- **Coverage & Terminology**:
  - Standardized glossary: `plans/261204-0035-vietnamese-localization/glossary-vi.md`.
  - Automated validator: `python3 portmaster/check_vi_locale.py` checks `luac -p` syntax across all `locale/vi/` files, coverage across all 13 curated mods (**102/102 files, 100.0%**), and verifies every character against `vietnamese.ttf`'s `cmap` (0 missing glyphs).
  - Keep strings concise for the 720x720 screen (abbreviated labels on `CharacterSheetMenu` such as `B.Danh`, `Tộc`, `Giới`, `T.Thần`, `D.Vọng`, `N.Hàng`, `GH.Hàng`, `N.Đồ`, `T.Sâu`).
