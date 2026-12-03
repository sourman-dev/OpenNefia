# OpenNefia System Architecture

## 1. Dual-Coroutine Game Loop

OpenNefia runs two coroutines driven from `src/main.lua`:
- **`loop_coro` (`game.loop`)**: Handles turn logic, menu queries, and blocking UI prompts (`layer:query()` yields until the layer finishes or cancels).
- **`draw_coro` (`game.draw`)**: Renders the active draw layer stack onto internal canvases (`canvas` -> `canvas_final`) each frame.

If either coroutine raises an error, `main.lua` captures the traceback and enters `halt` mode (`draw.draw_error`), allowing recovery or hotloading via the debug server on port `4567`.

## 2. Layer Systems (Three Distinct Concepts)

Do not confuse OpenNefia's three layer types:

1. **Draw Layers (`src/internal/draw.lua`)**:
   - Maintained as a stack; only the top layer receives input.
   - Pushing a menu suspends the layer beneath it; popping returns control.
2. **UI Layers (`src/api/gui/IUiLayer.lua`)**:
   - Subtype of Draw Layer that implements `query()` (pushes self, loops until `update()` returns a result or `(nil, "canceled")`, then pops).
   - Almost all menus (`MainTitleMenu`, `CharacterInfoMenu`, `FeatsMenu`, `QuickMenuPrompt`, `TextPrompt`) are `IUiLayer` classes using `InputHandler` + `UiWindow` + `UiList`.
3. **Tile Layers (`src/internal/layer/`, registered via `Gui.register_draw_layer`)**:
   - Sub-renderers **inside** `field_layer` that draw map tiles, shadows, chips, lighting, weather, and mod overlays (`damage_popups`, `chat_bubbles`, `elona.CloudLayer`) in priority order.

## 3. OOP & Mixin System (`src/util/class.lua`)

OpenNefia does **not** use classical inheritance trees. Instead:
- **`class.interface(name, fields, parents)`**: Defines a mixin/contract that can provide methods and instance state (e.g., `IUiLayer`, `IInput`, `ISettable`, `IMapObject`, `IEventEmitter`).
- **`class.class(name, interfaces)`**: Declares a concrete class implementing one or more interfaces.
- **`Class:delegate("field", IInterface)`**: Forwards interface methods to a child object (e.g., `FeatsMenu:delegate("input", IInput)`).

Game entities implement composable interfaces:
- `IChara` (`src/api/chara/IChara.lua`), `IItem` (`src/api/item/IItem.lua`), `IFeat` (`src/api/feat/IFeat.lua`), `IMef` (`src/api/mef/IMef.lua`) all include `IMapObject` and `IEventEmitter`.
- Query/factory modules (`api.Chara`, `api.Item`, `api.Feat`, `api.Mef`) share consistent naming (`is_alive`, `iter`, `create`).

## 4. Map & Save Architecture (`InstancedMap`, `Map.lua`, `SaveFs.lua`)

- **`InstancedMap` (`src/api/InstancedMap.lua`)**: Self-contained map state (tiles, objects, memory, metadata). Multiple maps can exist in memory simultaneously (crucial during map transitions and town initialization).
- **Working vs Profile Saves (`src/api/SaveFs.lua`)**:
  - Runtime writes go to `"temp"` (`temp/map/<uid>`, `temp/global`); `SaveFs.save_game(save_id)` flushes cached maps and copies touched `"temp"` files into `"save/<save_id>/"`.
  - Unmodified files are read directly from `"save/<save_id>/"` (smart cache hit via `touched_paths`).
- **Serialization Format**:
  - Uses `thirdparty.binser` for Lua object graphs.
  - **Desktop**: Wraps `binser.serialize(obj)` in `gzip` (`love.data.compress`).
  - **PortMaster (`PORTMASTER=1`)**: Prepends a 4-byte `"NRAW"` magic header and skips `gzip` to avoid slow ARM64 CPU compression without JIT. `SaveFs.decompress()` detects `"NRAW"` first and falls back to `gzip`, preserving 100% backward compatibility with older gzipped saves.
- **Map LRU Cache (`src/api/Map.lua`)**:
  - `MAX_MAP_CACHE = is_portmaster and 10 or 0`. Keeping 10 maps cached on PortMaster prevents early eviction and double serialization during new-game world setup (9 maps: `north_tyris`, `your_home`, and 7 towns).
  - `Map.flush_cache()` flushes dirty maps on save and invokes `draw.draw_loading_status(...)` when flushing `>= 2` maps on PortMaster.

## 5. Rendering, Fonts & Theme Pipeline (`src/internal/draw.lua`, `src/internal/theme.lua`)

- **Virtual Viewport**: `720x600` minimum logical size on `PORTMASTER=1` (`800x600` on desktop), scaled to the physical screen (`720x720` on XF40H).
- **Font Auto-Selection (`draw.set_font`)**:
  - When `i18n.language == "vi"` and no explicit `filename` is passed, `draw.set_font` automatically routes to `data/font/vietnamese.ttf` (`VI_FONT`) or `data/font/vietnamese-bold.ttf` (`VI_BOLD_FONT` when `style == "bold"`).
  - Uses `"normal"` hinting whenever `is_portmaster` or a Vietnamese TTF is active (avoiding `"mono"` hinting which clips stacked Vietnamese diacritics).
  - Under `PORTMASTER=1`, font sizes are boosted via `math.min(math.floor(size * 1.2 + 0.5), size + 4)` with `"linear"` filtering for 4" screen legibility.
- **Blocking Progress Overlay (`draw.draw_loading_status(message, portmaster_only)`)**:
  - Exposed to mods via `api.Draw.draw_loading_status`. Draws a centered translucent status box directly to screen, calls `love.graphics.present()` and `love.event.pump()` so long synchronous operations (`scenario.lua:load_towns`, `Map.flush_cache`) remain visually responsive.
- **Themes (`src/internal/theme.lua`)**: Runtime-composable asset overrides loaded during `startup.load_batches()`. Under PortMaster, BMPs are pre-converted at build time to `.png` and `.ck0.png` (key-color transparency baked in) by `portmaster/convert_bmp_to_png.sh` to avoid slow pure-Lua BMP conversion without `libvips`.
