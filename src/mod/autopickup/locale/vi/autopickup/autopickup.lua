return {
   act = {
      destroy = {
         prompt = function(_1) return ("Phá hủy %s?"):format(_1) end,
         execute = function(_1) return ("%s đã bị phá hủy."):format(_1) end,
      },
      pick_up = {
         prompt = function(_1) return ("Nhặt %s?"):format(_1) end,
      },
   }
}
