# OpenNefia Modding System Guide (Deep Technical Reference)

This guide documents every modding mechanism in OpenNefia with exact engine file paths and invariants so an LLM or developer can author, extend, or debug mods without scanning `src/internal/`.

---

## 1. Mod Discovery, Manifest & Load Order (`src/internal/mod.lua`)

A mod is any folder `src/mod/<mod_id>/` containing at minimum:
1. **`mod.lua`** (manifest, executed in an empty environment `{}`):
   ```lua
   return {
      id = "my_mod",          -- Must match folder name & regex ^[a-z][_a-z0-9]*$
      version = "0.1.0",      -- Required string
      description = "...",    -- Optional
      dependencies = {        -- Required table (may be empty {})
         elona = ">= 0",
         base = ">= 0",
      },
   }
   ```
   Invalid or missing required keys (`id`, `version`, `dependencies`) fail `mod.load_manifest()`.
2. **`init.lua`** (optional entry point): Loaded once when the mod starts via `env.safe_require("mod.<mod_id>.init")`. `init.lua` is not expected to return a value; `package.loaded[req_path]` is set to `true`.

**Load order**: `mod.calculate_load_order(mods)` builds a DAG using `thirdparty.resty.tsort` from `manifest.dependencies`. Every dependency is guaranteed to be loaded before dependents. Requiring a module from another mod that is not yet loaded (or not declared in `dependencies`) raises an error in `env.lua`.

### Standard Mod Directory Convention

Not engine-enforced (except `mod.lua`, `init.lua`, and `locale/`), but followed across `base`, `elona_sys`, `elona`, and QoL mods:

```text
src/mod/<mod_id>/
├── mod.lua             # Manifest (required)
├── init.lua            # Entry point: require data/events, register config/keys/layers
├── api/                # Public modules importable by other mods: require("mod.<id>.api.Foo")
├── data/               # data:add / data:add_type / data:edit declarations
├── events/ or event/   # Event.register(...) callbacks (incl. base.on_init_save)
├── internal/           # Mod-private helpers (e.g. internal/global.lua for non-saved state)
├── locale/<lang>/      # i18n Lua tables (REQUIRED path for i18n auto-discovery)
├── graphic/            # Mod sprite/UI graphics
└── sound/              # Mod sound effects / music
```

---

## 2. Mod Sandbox & Strict Environment (`src/internal/env.lua`)

Any `require` path matching `^mod%.([^.]+)` is executed inside a per-mod sandbox created by `env.generate_sandbox(mod_name, is_strict)`.

### Exact Globals Available Inside Mods

| Category | Allowed Globals |
| :--- | :--- |
| Lua basics | `assert`, `error`, `ipairs`, `next`, `pairs`, `pcall`, `print`, `select`, `tonumber`, `tostring`, `type`, `unpack`, `xpcall`, `collectgarbage`, `getmetatable`, `setmetatable` |
| Lua stdlib | `table`, `string`, `utf8`, `math`, `coroutine`, `bit` (LuaJIT) |
| Engine helpers | `class`, `types`, `inspect`, `fun` |
| Mod-injected | `_MOD_ID` (string), `_G` (the sandbox itself), `require` (`env.safe_require`), `dofile` (sandboxed), `data` (`internal.data`), `config` (`internal.config`), `save` (`internal.global.save`), `pause`, `debug = { traceback = debug.traceback }`, `loadstring` (sandboxed) |

### Forbidden Inside Mods (Common Pitfalls!)

- **NO `os`, `io`, `package`, `love`, `ffi`, or full `debug`**. Example: calling `os.getenv("PORTMASTER")` inside `src/mod/elona/data/scenario.lua` throws `variable 'os' is not declared` under `strict.lua`! Expose engine capabilities through `src/api/*` (e.g., `api.Draw`, `api.Env`, `api.Fs`) instead.
- **NO `require("internal.*")` or `require("game.*")`**: `env.safe_require` only permits `api.*`, `util.*`, `thirdparty.*`, and `mod.<loaded_mod>.*`.
- **Strict undeclared globals**: The sandbox inherits `thirdparty/strict.lua`'s metatable — reading or assigning an undeclared global raises an immediate runtime error. Always use `local`.

---

## 3. Data Declaration System (`src/internal/data_table.lua`)

All game prototypes live in the global `data` table (`internal.data`). Mods declare types, add entries, and non-destructively edit entries from other mods.

### Core Operations

1. **Register a prototype (`data:add`)**:
   ```lua
   data:add {
      _type = "base.item",
      _id = "my_potion",        -- Auto-prefixed to "<_MOD_ID>.my_potion"
      _ordering = 10000,        -- Optional sort order (default increments by +1000)
      image = "elona.item_potion",
      value = 500,
      _ext = {                  -- Aspects or base.data_ext extensions
         [IItemPotion] = { effect = "elona.heal" },
      },
   }
   ```
   - `data:add` auto-prefixes `_id` with the calling mod's `_MOD_ID` (`env.find_calling_mod()`), producing `"my_mod.my_potion"`.
   - Duplicate IDs error on startup (during hotload they update in-place and fire `base.before_hotload_prototype` / `base.on_hotload_prototype`).
2. **Bulk register (`data:add_multi`)**:
   ```lua
   data:add_multi("base.config_option", {
      { _id = "enabled", type = "boolean", default = true },
      { _id = "mode", type = "enum", choices = { "a", "b" }, default = "a" },
   })
   ```
3. **Define a new data type (`data:add_type`)**:
   - Declares a schema (`name`, `fields`, `fallbacks`, `interface`, `indexes`, `generates`) under `<_MOD_ID>.<name>`.
   - Indexed fields create unique lookup tables (`data["base.item"].by_<field>[value]`).
4. **Non-destructive cross-mod edits (`data:edit`)**:
   - Registers an edit callback in `data.global_edits[_type]` (an `EventTree`).
   - Executed in startup phase `data:run_all_edits()` after all mods load, then `data:sort_all()` sorts every type by `(_ordering, _id)`.
5. **Querying `data`**:
   - `data["base.chara"]:ensure("elona.putit")` — returns prototype or errors if missing.
   - `data["base.chara"]["elona.putit"]` — returns prototype or `nil`.
   - `data["base.item"]:iter()` — returns a `fun` iterator over all entries in sorted order.
6. **Note on validation**: `startup.lua` calls `data:validate_all()` with `strict = false` (logs warning count rather than aborting, because legacy mod schemas have 189 partial fields). Still match schemas in `src/internal/data/schemas.lua` when adding new prototypes.

---

## 4. Event System (`src/api/Event.lua`)

Events are the primary mechanism for injecting or altering gameplay logic.

### API Summary

- **`Event.register(event_id, name, cb, opts)`**: Register a global callback during mod startup.
  - `name` must be descriptive and unique per `event_id` (used for debugging, `Event.replace`, and `Event.unregister`).
  - `opts = { priority = 100000 }` controls execution order (lower runs first; default `100000`; late observers like `damage_popups` use `500000`).
- **`Event.replace(event_id, name, cb, opts)` / `Event.unregister(event_id, name)`**: Override or remove an existing handler registered by another mod.
- **`Event.trigger(event_id, params, default)`**: Invoke all handlers for `event_id`, threading `result` through the chain.
- **`Event.create(id, types, desc)`**: Declare a new `base.event` prototype under `<_MOD_ID>.<id>` and return a trigger helper.
- **`Event.define_hook(id, desc, default, field, cb)`**: Convenience wrapper declaring `hook_<id>`.
- **Blocking propagation**: Return `result, Event.Result.Blocked` (i.e. `"blocked"`) from a callback to stop subsequent lower-priority handlers.
- **Object-scoped events (`IEventEmitter`)**: Characters, items, maps, and feats can emit events via `obj:emit("base.on_...", params)` and attach per-instance handlers via `obj:connect_self(...)`.

### Mod Save Data Pattern (`save.<mod_id>`)

Every mod gets an isolated table on the global `save` proxy (`save.<mod_id>`), serialized automatically with the save game. Initialize defaults on `base.on_init_save`:

```lua
local Event = require("api.Event")

Event.register("base.on_init_save", "Init save (my_mod)", function()
   save.my_mod.counter = 0
end)
```

For transient non-saved state (animations, UI caches), return a plain table from `mod/<mod_id>/internal/global.lua`.

---

## 5. Advice System (`src/api/Advice.lua`)

When a public API or class method has **no** event hook, mods can patch it cleanly using Emacs `nadvice`-style function advice:

```lua
local Advice = require("api.Advice")
local Calc = require("mod.elona.api.Calc")

Advice.add("around", Calc.calc_object_level, "Double enemy level", function(orig_fn, base, map)
   return orig_fn(base, map) * 2
end)
-- Cleanup: Advice.remove(Calc.calc_object_level, "Double enemy level")
--          Advice.remove_all(Calc.calc_object_level)
```

- **Supported locations (10)**: `before`, `after`, `around`, `override`, `before_while`, `before_until`, `after_while`, `after_until`, `filter_args`, `filter_return`.
- **Constraint**: Works only on functions exported as top-level members of a required module or class table (tracked in `env.lua`'s `fn_to_module`). Cannot advise anonymous closures inside `data` prototypes.

---

## 6. UI, Keybindings, Config Options & Tile Layers

- **Keybindings (`Gui.bind_keys`)**: Map keybind IDs (declared in `base.keybind` data) to turn action handlers:
  ```lua
  Gui.bind_keys {
     ["autoexplore.autoexplore"] = Autoexplore.do_autoexplore,
  }
  ```
- **Config options (`config.<mod_id>.<option_id>`)**: Declare via `data:add_multi("base.config_option", ...)` and register a menu under `base.config_menu` if user-editable. Read at runtime via `config.my_mod.enabled`.
- **Tile layers (`Gui.register_draw_layer`)**: Register a `IDrawLayer` class to draw map-space overlays (e.g. `damage_popups`, `chat_bubbles`, `elona.CloudLayer`).
- **Custom menus**: Implement `IUiLayer`, compose `UiWindow` + `UiList` + `InputHandler`, and call `MyMenu:new(...):query()`.

---

## 7. Hotloading (`src/internal/env.lua`)

OpenNefia supports live code reloading via `env.hotload_path(path, also_deps)` (and debug server port `4567`):
- Required modules that return a table are merged **in-place** into `package.loaded[path]` so existing upvalue references see updated functions immediately.
- Return `"no_hotload"` when `env.is_hotloading()` is true if a module manages delicate singleton state (see `internal/draw.lua`, `internal/mod.lua`, `internal/save_store.lua`).
- Hotloading a path matching `^mod%.<mod_id>%.locale%.<lang>%.` automatically reloads that single translation file into `i18n.db` / `i18n.data` and invalidates search indexes.
- Top-level `local` variables inside hotloaded chunks are reset on reload — keep persistent runtime state in `save.<mod_id>` or a `"no_hotload"` global module.
