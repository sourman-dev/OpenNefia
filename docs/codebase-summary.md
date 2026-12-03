# OpenNefia Codebase Summary

## Repository Layout & Scale

Measured excluding `test/`, `deps/`, and `.git/`:

| Path | Files | LOC | Responsibility |
| :--- | ---: | ---: | :--- |
| `src/api/` | 244 | 35,903 | Public, mod-accessible engine API (`Chara`, `Item`, `Map`, `Gui`, `Draw`, `Event`, `Advice`, `I18N`, `SaveFs`, UI layers) |
| `src/internal/` | 90 | 16,548 | Engine internals (mod loader, sandbox/hotload `env.lua`, `data_table.lua`, `i18n/`, `draw.lua`, `theme.lua`, tile layers) |
| `src/game/` | 6 | 1,688 | Top-level coroutine loop (`startup.lua`, `field.lua`, `field_layer.lua`, `field_logic.lua`, `chara_make.lua`) |
| `src/util/` | 5 | 2,438 | OOP mixin/interface system (`class.lua`), runtime typechecking (`types.lua`), filesystem (`fs.lua`), `lovemock.lua` |
| `src/ext/` | 7 | 1,155 | Lua stdlib extensions (`table`, `string`, `math`, `utf8`, etc.) |
| `src/mod/` | 1,185 | 242,814 | 46 mods total; 13 curated mods ship in PortMaster builds (`base`, `elona_sys`, `elona`, plus 10 support/QoL mods) |
| `portmaster/` | 6 | 410 | PortMaster launcher (`OpenNefia.sh`), build script (`build.sh`), BMP->PNG converter, `opennefia.gptk`, `check_vi_locale.py` |

Other top-level directories:
- `src/data/`: Fonts (`kochi-gothic-subst.ttf`, `vietnamese.ttf`, `vietnamese-bold.ttf`), icon, base assets.
- `src/graphic/`: Pre-copied Elona 1.22 BMP spritesheets (converted to PNG + `.ck0.png` during `portmaster/build.sh`).
- `src/thirdparty/`: Bundled Lua libraries (`binser`, `strict`, `inspect`, `fun`, `resty/tsort`, `dawg`, etc.).
- `plans/`: Implementation plans and Vietnamese glossary (`plans/261204-0035-vietnamese-localization/`).
- `dist/portmaster/`: Generated PortMaster staging folder and zip archive (ignored/rebuilt by `./portmaster/build.sh`).

## Boot & Execution Lifecycle

1. **`src/conf.lua`**: Configures LÖVE window (`800x600` resizable on desktop; borderless desktop fullscreen when `PORTMASTER=1`).
2. **`src/boot.lua`**:
   - Extends `package.path` / `love.filesystem.setRequirePath`.
   - Loads `ext`, sets globals `class`, `types`, `inspect`, `fun`.
   - Enables `thirdparty.strict` (undeclared global reads/writes throw errors).
   - Hooks global `require` via `internal.env.hook_global_require()` to enable mod sandboxing and live hotloading.
3. **`src/main.lua`**:
   - `love.load()`: initializes `internal.draw`, starts `debug_server` on TCP port `4567`, spawns `loop_coro` (`game.loop`) and `draw_coro` (`game.draw`).
   - `love.update(dt)` / `love.draw()`: steps both coroutines each frame; catches errors via `xpcall` and enters `halt` error overlay instead of hard-crashing.
4. **`src/game/startup.lua`** (`startup.run(mods)`):
   - Checks/copies `deps/elona/{graphic,sound}` if pre-bundled assets are absent.
   - Loads `internal.data.base` (built-in schemas & config options).
   - Runs `mod.load_mods(mods)` -> `data:run_all_edits()` -> `data:sort_all()` -> `data:validate_all()` (non-strict warning mode; 189 legacy schema notices).
   - Loads/creates `config_store`, applies window mode & default font, loads built-in `events.require_all()`, triggers `base.before_engine_init`.
   - Runs `startup.load_batches()` (`theme.reload_all`), switches i18n via `i18n.switch_language(config.base.language)`, triggers `base.on_engine_init`, loads keybinds, tunes GC.
5. **Title -> Character Creation -> New Game**:
   - `api/gui/menu/MainTitleMenu.lua` -> `game/chara_make.lua` (`CharaMakeWrapper` stepping through 9 `chara_make` menus ending in `CharacterFinalizeMenu`).
   - `game/field_logic.lua` (`setup_new_game`) -> `mod/elona/data/scenario.lua` (`start`): plays `elona.story_0`, builds `north_tyris`, `your_home`, 7 towns (`load_towns`), initializes adventurers, queues Lomias intro dialog, then runs `Save.save_game()`.

## Curated PortMaster Mod Stack (13 Mods)

| Mod | Role |
| :--- | :--- |
| `base` | Core assets, keybinds, languages (`en`, `jp`, `vi`), base UI/system/talk/action locales |
| `extlibs` | Shared third-party Lua helpers (`Csv`, etc.) |
| `plot` | Plotting / utility library |
| `tools` | Debug/inspection helpers and locales |
| `elona_sys` | Shared Elona systems: `Skill`, `Quest`, `Dialog`, `Scene`, `Sidequest`, `DeferredEvent`, `Hunger`, `MapLoader` |
| `elona` | Full Elona 1.22 game content: races, classes, 800+ items, monsters, towns, quests, gods, books, manual, scenarios |
| `ui_console` | In-game Lua REPL console UI |
| `extra_config_options` | Extended configuration menu entries |
| `autoexplore` | Auto-explore & auto-travel actions |
| `autopickup` | Rule-based item auto-pickup & auto-destroy |
| `damage_popups` | Floating damage/heal/miss numbers on tile layer |
| `chat_bubbles` | Overhead NPC speech balloons & settings UI |
| `simple_indicators` | Compact status indicators |
