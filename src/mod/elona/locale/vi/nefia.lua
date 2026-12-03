return {
   nefia = {
      level = function(_1) return ("%s"):format(ordinal(_1)) end,
      prefix = {
         _0 = {
            _0 = function(_1) return ("%s Tân Thủ"):format(_1) end,
            _1 = function(_1) return ("%s Mạo Hiểm"):format(_1) end,
            _2 = function(_1) return ("%s Nguy Hiểm"):format(_1) end,
            _3 = function(_1) return ("%s Kinh Hoàng"):format(_1) end,
            _4 = function(_1) return ("%s Đế Vương"):format(_1) end
         },
         _1 = {
            _0 = function(_1) return ("%s An Toàn"):format(_1) end,
            _1 = function(_1) return ("%s Kịch Tính"):format(_1) end,
            _2 = function(_1) return ("%s Hầu Cận"):format(_1) end,
            _3 = function(_1) return ("%s Bóng Tối"):format(_1) end,
            _4 = function(_1) return ("%s Hỗn Mang"):format(_1) end
         }
      },
      no_dungeon_master = "Nơi này thật tẻ nhạt. Chủ hầm ngục đã không còn ở đây nữa.",

      _ = {
         elona = {
            dungeon = {
               name = "Hầm ngục"
            },
            forest = {
               name = "Rừng"
            },
            tower = {
               name = "Tháp"
            },
            fort = {
               name = "Pháo đài"
            },
         }
      }
   }
}
