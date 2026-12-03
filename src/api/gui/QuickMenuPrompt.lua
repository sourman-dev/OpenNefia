local Draw = require("api.Draw")
local Gui = require("api.Gui")
local I18N = require("api.I18N")

local IInput = require("api.gui.IInput")
local IUiLayer = require("api.gui.IUiLayer")
local InputHandler = require("api.gui.InputHandler")
local UiTheme = require("api.gui.UiTheme")
local QuickMenuList = require("api.gui.QuickMenuList")
local draw = require("internal.draw")

local is_portmaster = os.getenv("PORTMASTER") == "1"

local QuickMenuPrompt = class.class("QuickMenuPrompt", IUiLayer)

QuickMenuPrompt:delegate("input", IInput)

local last_page

function QuickMenuPrompt:init()
   local function qm_label(key, fallback)
      return I18N.get_optional("ui.quick_menu." .. key) or fallback
   end
   local pages = {
      {
         title = qm_label("page.info", "Info"),
         items = {
            { text = qm_label("item.help", "Help"), action = "help" },
            { text = qm_label("item.log", "Log"), action = "message_log" },
            { text = qm_label("item.chara", "Chara"), action = "chara_info" },
            nil,
            { text = qm_label("item.journal", "Journal"), action = "journal" },
            nil
         }
      },
      {
         title = qm_label("page.action", "Action"),
         items = {
            { text = qm_label("item.wear", "Wear"), action = "wear" },
            { text = qm_label("item.rest", "Rest"), action = "rest" },
            { text = qm_label("item.spell", "Spell"), action = "cast" },
            { text = qm_label("item.skill", "Skill"), action = "skill" },
            { text = qm_label("item.fire", "Fire"), action = "fire" },
            { text = qm_label("item.dig", "Dig"), action = "dig" }
         }
      },
      {
         title = qm_label("page.etc", "Etc"),
         items = {
            { text = qm_label("item.pray", "Pray"), action = "pray" },
            { text = qm_label("item.ammo", "Ammo"), action = "ammo" },
            { text = qm_label("item.interact", "Interact"), action = "interact" },
            nil,
            { text = qm_label("item.bash", "Bash"), action = "bash" },
            nil
         }
      },
   }
   self.list = QuickMenuList:new(pages)
   self.list:select_page(1)

   self.frame = 0

   self.input = InputHandler:new()
   self.input:forward_to(self.list)
   self.input:bind_keys(self:make_keymap())

   if last_page then
   end
end

function QuickMenuPrompt:make_keymap()
   return {
      escape = function()
         self.canceled = true
      end,
      cancel = function()
         self.canceled = true
      end
   }
end

function QuickMenuPrompt:relayout(x, y)
   self.t = UiTheme.load(self)
   if is_portmaster then
      self.wheel_w = 362
      self.wheel_h = 292
      self.wheel_x = math.floor((Draw.get_width() - self.wheel_w) / 2)
      self.wheel_y = math.floor((Draw.get_height() - draw.get_hud_bottom_height() - self.wheel_h) / 2)
      self.list:relayout(self.wheel_x, self.wheel_y)
   else
      self.list:relayout(50, 345)
   end
end

function QuickMenuPrompt:on_query()
   Gui.play_sound("base.cursor1")
end

function QuickMenuPrompt:draw()
   if is_portmaster and self.wheel_x then
      local pad_x = 20
      local pad_top = 16
      local pad_bottom = 42
      local bx = self.wheel_x - pad_x
      local by = self.wheel_y - pad_top
      local bw = self.wheel_w + pad_x * 2
      local bh = self.wheel_h + pad_top + pad_bottom

      Draw.set_color(10, 12, 18, 185)
      Draw.filled_rect(bx, by, bw, bh)
      Draw.set_color(194, 170, 146, 220)
      Draw.line_rect(bx, by, bw, bh)

      self.list:draw()

      Draw.set_font(12, "bold")
      local hint = I18N.get_optional("ui.quick_menu.handheld_hint") or "D-Pad: Select  A: Confirm  L2/R2: Page  B: Close"
      local hx = bx + math.floor((bw - Draw.text_width(hint)) / 2)
      local hy = by + bh - Draw.text_height() - 10
      Draw.text_shadowed(hint, hx, hy, {235, 225, 200}, {0, 0, 0})
   else
      self.list:draw()
   end
end

function QuickMenuPrompt:update(dt)
   local result = self.list:update(dt)
   if result then
      return result.action or ""
   end

   if self.canceled then
      return nil, "canceled"
   end
end

return QuickMenuPrompt
