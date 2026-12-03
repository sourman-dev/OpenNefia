local IUiElement = require("api.gui.IUiElement")
local InstancedMap = require("api.InstancedMap")
local DrawLayerSpec = require("api.draw.DrawLayerSpec")
local field_renderer = require("internal.field_renderer")
local Draw = require("api.Draw")

local MapRenderer = class.class("MapRenderer", IUiElement)

function MapRenderer:init(map, draw_layer_spec)
   if draw_layer_spec == nil then
      local Gui = require("api.Gui")
      draw_layer_spec = Gui.current_draw_layer_spec()
   end

   class.assert_is_an(DrawLayerSpec, draw_layer_spec)
   self.draw_layer_spec = draw_layer_spec
   self.renderer = field_renderer:new(1, 1, self.draw_layer_spec)
   self.renderer.draw_layer_spec = draw_layer_spec
   self.map = nil
   self.zoom = 1.0
   self.canvas_w = 1
   self.canvas_h = 1

   self:set_map(map)
end

function MapRenderer:set_zoom(zoom)
   zoom = math.clamp(zoom or 1.0, 1.0, 2.0)
   if self.zoom == zoom then
      return
   end
   self.zoom = zoom
   if self.x and self.y and self.width and self.height then
      self:relayout(self.x, self.y, self.width, self.height)
   end
end

function MapRenderer:get_zoom()
   return self.zoom
end

function MapRenderer:set_draw_layer_spec(draw_layer_spec)
   class.assert_is_an(DrawLayerSpec, draw_layer_spec)
   self.draw_layer_spec = draw_layer_spec
   self.renderer:set_draw_layer_spec(draw_layer_spec)
end

function MapRenderer:set_map(map)
   if map ~= nil then
      class.assert_is_an(InstancedMap, map)
      self.map = map
      self.renderer:set_map_size(self.map:width(), self.map:height(), self.draw_layer_spec)
      local rw = self.canvas_w or self.width
      local rh = self.canvas_h or self.height
      if self.x and rw and rh then
         self.renderer:relayout(0, 0, rw, rh)
      end
      self.map:redraw_all_tiles()
      self:update(0)
   else
      self.map = nil
   end
end

function MapRenderer:on_theme_switched()
   if self.map then
      self.map:redraw_all_tiles()
   end

   self.renderer:on_theme_switched()
end

function MapRenderer:iter_draw_layers()
   return self.draw_layer_spec:iter()
end

function MapRenderer:get_draw_layer(tag)
   return self.renderer:get_layer(tag)
end

function MapRenderer:set_draw_layer_enabled(tag, enabled)
   self.draw_layer_spec:set_draw_layer_enabled(tag, enabled)
   return self.renderer:set_layer_enabled(tag, enabled)
end

function MapRenderer:set_draw_pos(draw_x, draw_y)
   self.renderer:set_draw_pos(draw_x, draw_y)
end

function MapRenderer:update_draw_pos(sx, sy)
   self.renderer:update_draw_pos(sx, sy)
end

function MapRenderer:get_draw_pos()
   return self.renderer:draw_pos()
end

function MapRenderer:relayout(x, y, width, height)
   self.x = x
   self.y = y
   self.width = math.max(1, math.floor(width))
   self.height = math.max(1, math.floor(height))
   self.canvas_w = math.max(1, math.ceil(self.width / self.zoom))
   self.canvas_h = math.max(1, math.ceil(self.height / self.zoom))

   self.canvas = Draw.create_canvas(self.canvas_w, self.canvas_h)
   self.canvas:setFilter("nearest", "nearest", 1)
   self.renderer:relayout(0, 0, self.canvas_w, self.canvas_h)
end

function MapRenderer:force_screen_update()
   self.renderer:force_screen_update()
end

function MapRenderer:relayout_inner(x, y, width, height)
end

function MapRenderer:draw()
   if self.map then
      Draw.with_canvas(self.canvas, function()
                          Draw.clear(0, 0, 0)
                          self.renderer:draw(nil, nil, self.canvas_w, self.canvas_h)
                       end)
      Draw.set_color(255, 255, 255)
      if self.zoom ~= 1.0 then
         local sx, sy, sw, sh = love.graphics.getScissor()
         love.graphics.setScissor(self.x, self.y, self.width, self.height)
         love.graphics.draw(self.canvas, self.x, self.y, 0, self.zoom, self.zoom)
         love.graphics.setScissor(sx, sy, sw, sh)
      else
         Draw.image(self.canvas, self.x, self.y)
      end
   end
end

function MapRenderer:update(dt)
   if self.map then
      self.renderer:update(self.map, dt)
   end
end

return MapRenderer
