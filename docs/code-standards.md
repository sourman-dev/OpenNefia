# Code Standards & Engineering Invariants

## 1. Core Architectural Invariants

1. **Mod Sandbox Discipline (`src/mod/**`)**:
   - **Never** reference `os`, `io`, `love`, `ffi`, or `require("internal.*")` / `require("game.*")` inside any mod file. Always add a thin public wrapper in `src/api/` if a mod needs engine functionality.
   - Always declare variables `local`; `thirdparty/strict.lua` throws on undeclared globals.
   - Declare all cross-mod dependencies explicitly in `mod.lua` `dependencies`.
2. **Stateless `api/` Modules**:
   - Prefer pure functions that operate on passed-in objects (`chara`, `item`, `map`) rather than reading global `field.map` or `Chara.player()` when the object's map (`chara:current_map()`) is available.
   - Reserve `class.class` OOP primarily for UI layers (`IUiLayer`, `IUiElement`) and entity/map types; implement gameplay logic as API modules invoked from `Event.register` callbacks.
3. **Hotload-Friendly Modules**:
   - Modules must return a table to support in-place hotload merging.
   - Guard singleton/stateful internal modules with `if env.is_hotloading() then return "no_hotload" end`.
   - Store persistent per-save mod state in `save.<mod_id>` (initialized via `base.on_init_save`), not top-level locals.
4. **720x720 Handheld UI Hygiene**:
   - Never assume monospace character counts equal pixel width (especially with proportional `vietnamese.ttf` and PortMaster's `1.2x` font boost). Always wrap or truncate using `Draw.wrap_text(str, max_px)` and `Ui.cutoff_text(str, max_px)` / `Draw.text_width(str)`.
   - Keep Vietnamese UI labels concise and verify fixed-column menus (`CharacterSheetMenu`, `UiRaceInfo`, `FeatsMenu`, `SelectAliasMenu`) have safe margins.
5. **Locale File Discipline (`locale/<lang>/**`)**:
   - Preserve exact table key hierarchies and `function(_1, _2, ...)` parameter lists.
   - Use standard ASCII punctuation (`"`, `'`, `-`, `...`) so glyphs are guaranteed present in `vietnamese.ttf`.
   - Never call `require` inside locale files.

## 2. Required Verification Checklist

Before deploying or finishing any code/locale change:

1. **Lua syntax check**:
   ```bash
   luac -p <changed_lua_files>
   ```
2. **Vietnamese locale & glyph check** (whenever touching `locale/vi/` or fonts):
   ```bash
   python3 portmaster/check_vi_locale.py
   ```
   Must report `0 syntax errors, 0 missing font glyphs`.
3. **PortMaster build check**:
   ```bash
   ./portmaster/build.sh
   ```
4. **Runtime LÖVE smoke test** (without mutating `src/` or `dist/`):
   Copy `dist/portmaster/opennefia/gamedata/` (excluding `graphic/` and media) to a scratch directory, replace `conf.lua` (`160x120`) and `main.lua` to load all 13 mods, switch language to `"base.vietnamese"`, assert target APIs/keys, and call `love.event.quit(0)` under `PORTMASTER=1 love .`. (Note: do **not** symlink `mod/` into a scratch LÖVE dir; PhysFS skips symlinked directories during `mod.scan_mod_dir()`.)
5. **SD Card hygiene (macOS)**:
   Always use `COPYFILE_DISABLE=1`, `--exclude='savedata/'`, `--exclude='log.txt'`, and delete `._*` AppleDouble files so ArkOS/PortMaster does not display duplicate `._OpenNefia.sh` entries.
