local Draw = require("api.Draw")
local Pos = require("api.Pos")
local Gui = require("api.Gui")

local IPaged = require("api.gui.IPaged")
local IUiList = require("api.gui.IUiList")
local UiTheme = require("api.gui.UiTheme")
local IInput = require("api.gui.IInput")
local InputHandler = require("api.gui.InputHandler")
local PagedListModel = require("api.gui.PagedListModel")
local KeyHandler = require("api.gui.KeyHandler")
local config = require("internal.config")

local is_portmaster = os.getenv("PORTMASTER") == "1"

local QuickMenuList = class.class("QuickMenuList", {IUiList, IPaged})

QuickMenuList:delegate("model", IUiList)
QuickMenuList:delegate("model", IPaged)
QuickMenuList:delegate("input", IInput)

function QuickMenuList:init(pages)
   self.page_contents = pages

   local items = {}

   local null = { type = "null", text = "" }
   local function mkitem(item)
      if item then
         return { type = "item", text = item.text, action = item.action }
      else
         return { type = "item", text = "" }
      end
   end

   for i, page in ipairs(pages) do
      local ind = (i-1) * 9
      local page_prev = pages[i-1]
      local page_next = pages[i+1]

      if page_prev then
         items[1+ind] = { type = "special", text = page_prev.title, special = "prev" }
      else
         items[1+ind] = null
      end

      items[5+ind] = { type = "special", text = page.title }

      if page_next then
         items[9+ind] = { type = "special", text = page_next.title, special = "next" }
      else
         items[9+ind] = null
      end

      items[2+ind] = mkitem(page.items[1])
      items[3+ind] = mkitem(page.items[2])
      items[4+ind] = mkitem(page.items[3])

      items[6+ind] = mkitem(page.items[4])
      items[7+ind] = mkitem(page.items[5])
      items[8+ind] = mkitem(page.items[6])
   end

   self.model = PagedListModel:new(items, 9)

   self.frame = 0
   self.selected_slot = nil

   local keys = KeyHandler:new(false, not is_portmaster)
   self.input = InputHandler:new(keys)
   self.input:bind_keys(self:make_keymap())
   self.input:ignore_modifiers { "alt" }

   if is_portmaster then
      self:select_default_slot()
   end
end

local POSITIONS = {
   { 25,  50  }, -- W (prev page)
   { 50,  15  }, -- NW
   { 50,  85  }, -- SW
   { 100, 0   }, -- N
   { 100, 50  }, -- C (page name)
   { 100, 100 }, -- S
   { 150, 15  }, -- NE
   { 150, 85  }, -- SE
   { 175, 50  }  -- E (next page)
}

local HANDHELD_SLOT_SIZE = 92
local HANDHELD_POSITIONS = {
   { 10,  100 }, -- 1: W (prev page)
   { 75,  18  }, -- 2: NW
   { 75,  182 }, -- 3: SW
   { 140, 0   }, -- 4: N
   { 140, 100 }, -- 5: C (page name)
   { 140, 200 }, -- 6: S
   { 205, 18  }, -- 7: NE
   { 205, 182 }, -- 8: SE
   { 270, 100 }, -- 9: E (next page)
}

local IND_WEST = 1
local IND_NORTHWEST = 2
local IND_SOUTHWEST = 3
local IND_NORTH = 4
local IND_CENTER = 5
local IND_SOUTH = 6
local IND_NORTHEAST = 7
local IND_SOUTHEAST = 8
local IND_EAST = 9

local IND_CARDINAL = table.set { IND_NORTH, IND_SOUTH, IND_WEST, IND_EAST }

local HANDHELD_NAV = {
   [IND_WEST]      = { north = {2, 4}, south = {3, 6}, east = {2, 4, 3, 6, 7}, west = {9, 7, 8} },
   [IND_NORTHWEST] = { north = {4, 7}, south = {3, 6}, east = {4, 7}, west = {1, 9}, },
   [IND_SOUTHWEST] = { north = {2, 4}, south = {6, 8}, east = {6, 8}, west = {1, 9}, },
   [IND_NORTH]     = { north = {6, 3, 8}, south = {6, 3, 8}, east = {7, 9, 8}, west = {2, 1, 3} },
   [IND_SOUTH]     = { north = {4, 2, 7}, south = {4, 2, 7}, east = {8, 9, 7}, west = {3, 1, 2} },
   [IND_NORTHEAST] = { north = {4, 2}, south = {8, 6}, east = {9, 1}, west = {4, 2} },
   [IND_SOUTHEAST] = { north = {7, 4}, south = {6, 3}, east = {9, 1}, west = {6, 3} },
   [IND_EAST]      = { north = {7, 4}, south = {8, 6}, west = {7, 4, 8, 6, 2}, east = {1, 2, 3} },
}

function QuickMenuList:is_slot_selectable(slot_idx)
   if slot_idx == IND_CENTER then
      return false
   end
   local item = self:get(slot_idx)
   return item ~= nil and item.type ~= "null" and string.nonempty(item.text)
end

function QuickMenuList:select_default_slot()
   for _, idx in ipairs({ IND_NORTHWEST, IND_NORTH, IND_SOUTHWEST, IND_SOUTH, IND_NORTHEAST, IND_SOUTHEAST, IND_WEST, IND_EAST }) do
      if self:is_slot_selectable(idx) then
         self.selected_slot = idx
         return
      end
   end
   self.selected_slot = nil
end

function QuickMenuList:move_handheld_cursor(dir)
   local cur = self.selected_slot
   if cur == nil or not self:is_slot_selectable(cur) then
      self:select_default_slot()
      return
   end

   local candidates = HANDHELD_NAV[cur] and HANDHELD_NAV[cur][dir]
   if not candidates then
      return
   end
   for _, next_idx in ipairs(candidates) do
      if self:is_slot_selectable(next_idx) then
         self.selected_slot = next_idx
         Gui.play_sound("base.cursor1")
         return
      end
   end
end

function QuickMenuList:make_keymap()
   if is_portmaster then
      return {
         north = function() self:move_handheld_cursor("north") end,
         south = function() self:move_handheld_cursor("south") end,
         west = function() self:move_handheld_cursor("west") end,
         east = function() self:move_handheld_cursor("east") end,
         previous_page = function()
            local prev = self.page
            self:previous_page()
            if self.page ~= prev then
               Gui.play_sound("base.pop1")
               self:select_default_slot()
            end
         end,
         next_page = function()
            local prev = self.page
            self:next_page()
            if self.page ~= prev then
               Gui.play_sound("base.pop1")
               self:select_default_slot()
            end
         end,
         enter = function()
            if self.selected_slot and self:is_slot_selectable(self.selected_slot) then
               self.finished = true
            end
         end,
      }
   end

   local keys = {
      north = function(pressed)
         if self.chosen and not pressed then
            self.finished = true
         elseif self.chosen == IND_WEST then
            self.chosen = IND_NORTHWEST
            self.finished = true
         elseif self.chosen == IND_EAST then
            self.chosen = IND_NORTHEAST
            self.finished = true
         else
            self.chosen = IND_NORTH
         end
      end,
      south = function(pressed)
         if self.chosen and not pressed then
            self.finished = true
         elseif self.chosen == IND_WEST then
            self.chosen = IND_SOUTHWEST
            self.finished = true
         elseif self.chosen == IND_EAST then
            self.chosen = IND_SOUTHEAST
            self.finished = true
         else
            self.chosen = IND_SOUTH
         end
      end,
      west = function(pressed)
         if self.chosen and not pressed then
            self.finished = true
         elseif self.chosen == IND_NORTH then
            self.chosen = IND_NORTHWEST
            self.finished = true
         elseif self.chosen == IND_SOUTH then
            self.chosen = IND_SOUTHWEST
            self.finished = true
         else
            self.chosen = IND_WEST
         end
      end,
      east = function(pressed)
         if self.chosen and not pressed then
            self.finished = true
         elseif self.chosen == IND_NORTH then
            self.chosen = IND_NORTHEAST
            self.finished = true
         elseif self.chosen == IND_SOUTH then
            self.chosen = IND_SOUTHEAST
            self.finished = true
         else
            self.chosen = IND_EAST
         end
      end,
      northwest = function()
         self.chosen = IND_NORTHWEST
         self.finished = true
      end,
      northeast = function()
         self.chosen = IND_NORTHEAST
         self.finished = true
      end,
      southwest = function()
         self.chosen = IND_SOUTHWEST
         self.finished = true
      end,
      southeast = function()
         self.chosen = IND_SOUTHEAST
         self.finished = true
      end,
   }

   return keys
end

function QuickMenuList:relayout(x, y)
   self.x = x
   self.y = y
   self.t = UiTheme.load(self)
end

function QuickMenuList:get_item_color(item)
   return {255, 255, 255}
end

function QuickMenuList:draw_item(item, i, x, y, key_name)
   if item.type == "null" then
      return
   end

   if self.diagonal_only and IND_CARDINAL[i] then
      return
   end

   local asset
   if item.type == "special" then
      asset = self.t.base.quick_menu_item_special
   else
      asset = self.t.base.quick_menu_item
   end

   local frame = math.floor(self.frame * config.base.anime_wait)
   local cnt = frame + i - 1
   local alpha = cnt % 10 * cnt % 10 * 12 * (((cnt % 50) < 10) and 1 or 0)

   local active_slot = is_portmaster and self.selected_slot or self.chosen
   if active_slot == i then
      alpha = 140
   end

   local slot_w = is_portmaster and HANDHELD_SLOT_SIZE or nil
   local slot_h = is_portmaster and HANDHELD_SLOT_SIZE or nil

   Draw.set_color(255, 255, 255)
   asset:draw(x, y, slot_w, slot_h)

   Draw.set_color(255, 255, 255, alpha)
   Draw.set_blend_mode("add")
   asset:draw(x, y, slot_w, slot_h)

   Draw.set_blend_mode("alpha")

   if is_portmaster then
      if active_slot == i then
         Draw.set_color(255, 225, 110, 230)
         Draw.line_rect(x + 2, y + 2, slot_w - 4, slot_h - 4)
      end
      local tx = x + slot_w / 2 - Draw.text_width(item.text) / 2
      local ty = y + slot_h / 2 - Draw.text_height() / 2
      Draw.text_shadowed(item.text, tx, ty)
   else
      Draw.text_shadowed(item.text, x + 25 - Draw.text_width(item.text) / 2, y + 19)
   end
end

function QuickMenuList:draw_target_text(target)
end

function QuickMenuList:can_select(item, i)
   return item.type ~= "null"
end

function QuickMenuList:get_item_pos(i)
   local pos = is_portmaster and HANDHELD_POSITIONS[i] or POSITIONS[i]
   return self.x + pos[1], self.y + pos[2]
end

function QuickMenuList:draw()
   Draw.set_font(is_portmaster and 15 or 12, is_portmaster and "bold" or nil) -- 12 + sizeFix

   for i, item in self.model:iter() do
      local x, y = self:get_item_pos(i)
      self:draw_item(item, i, x, y, nil)
   end
end

function QuickMenuList:update(dt)
   self.frame = self.frame + (dt / (config.base.screen_refresh * (16.66 / 1000)))
   self.result = nil

   self.diagonal_only = self.input:is_modifier_held("alt")

   if is_portmaster then
      if self.selected_slot and self.finished then
         local item = self:get(self.selected_slot)
         self.finished = false

         if item and item.special then
            if item.special == "prev" then
               self:previous_page()
            elseif item.special == "next" then
               self:next_page()
            end
            self:select_default_slot()
         elseif item then
            return item, nil
         end
      end
      return
   end

   if self.chosen and self.finished then
      local consider = not self.diagonal_only or not IND_CARDINAL[self.chosen]

      if not consider then
         self.chosen = nil
         self.finished = false
         return
      end

      local item = self:get(self.chosen)

      self.chosen = nil
      self.finished = false

      if item.special then
         if item.special == "prev" then
            self:previous_page()
         elseif item.special == "next" then
            self:next_page()
         end
         self.chosen = nil
         self.finished = false
      else
         return item, nil
      end
   end
end

return QuickMenuList
