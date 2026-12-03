---
--- This file is run when the REPL starts up and affects its private
--- environment. Any globals set here will be accessable in the REPL.
---

local function try_require(path)
   local ok, mod = pcall(require, path)
   if ok then
      return mod
   end
   return nil
end

Tools = try_require("mod.tools.api.Tools")
Itemgen = require("mod.elona.api.Itemgen")
Charagen = require("mod.elona.api.Charagen")
Compat = require("mod.elona_sys.api.Compat")
Benchmark = try_require("mod.tools.api.Benchmark")
Magic = require("mod.elona_sys.api.Magic")
Effect = require("mod.elona.api.Effect")
Quest = require("mod.elona_sys.api.Quest")
Scene = require("mod.elona_sys.scene.api.Scene")
ElonaCommand = require("mod.elona.api.ElonaCommand")
PicViewer = try_require("mod.tools.api.PicViewer")
Skill = require("mod.elona_sys.api.Skill")
Wish = require("mod.elona.api.Wish")
PlotViewer = try_require("mod.plot.api.PlotViewer")
Weather = require("mod.elona.api.Weather")
TreemapViewer = try_require("mod.treemap.api.gui.TreemapViewer")
MapEdit = require("mod.elona.api.MapEdit")
UiTestPrompt = try_require("mod.tools.api.UiTestPrompt")
Sidequest = require("mod.elona_sys.sidequest.api.Sidequest")
MapViewer = try_require("mod.tools.api.MapViewer")
MapEditor = try_require("mod.map_editor.api.MapEditor")
MapSerial = try_require("mod.tools.api.MapSerial")

Log.set_level("info")

local test = function()
end

Event.unregister("base.on_game_initialize", "debug")
Event.register("base.on_game_initialize", "debug", function() Repl.defer_execute(test) end)

p = Chara.player()

-- Local Variables:
-- open-nefia-always-send-to-repl: t
-- End:
