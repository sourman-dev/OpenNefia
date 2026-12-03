return {
   item = {
      acid = {
         damaged = function(_1, _2)
            return ("%s của %s bị axit ăn mòn.")
               :format(_2, name(_1))
         end,
         immune = function(_1, _2)
            return ("%s của %s miễn nhiễm với axit.")
               :format(_2, name(_1))
         end
      },
      approximate_curse_state = {
         cursed = "(Đáng sợ)",
         doomed = "(Kinh hoàng)"
      },
      armor_class = {
         heavy = "(Nặng)",
         light = "(Nhẹ)",
         medium = "(Trung bình)"
      },
      charges = function(_1)
         return ("(Lần dùng: %s)")
            :format(_1)
      end,
      chest_empty = "(Rỗng)",
      cargo_buying_price = function(price)
         return ("(Giá thu mua: %s)"):format(price)
      end,
      aphrodisiac = "(Kích dục)",
      poisoned = "(Có độc)",
      interval = function(hours)
         return ("(Còn: %s giờ)"):format(hours)
      end,
      serial_no = function(serial_no)
         return (" số sê-ri %s"):format(serial_no)
      end,
      altar_god_name = function(god_name)
         return (" <%s>"):format(god_name)
      end,
      harvest_grown = function(weight)
         return (" nặng %s"):format(weight)
      end,
      coldproof_blanket = {
         protects_item = function(_1, _2)
            return ("%s bảo vệ đồ đạc của %s khỏi băng giá.")
               :format(_1, name(_2))
         end,
         is_broken_to_pieces = function(_1)
            return ("%s vỡ tan tành.")
               :format(_1)
         end,
      },
      desc = {
         bit = {
            acidproof = "Chống axit.",
            alive = "Nó đang sống.",
            blessed_by_ehekatl = "Được Ehekatl ban phước.",
            eternal_force = "Kẻ địch phải chết.",
            fireproof = "Chống lửa.",
            handmade = "Vật phẩm thủ công.",
            precious = "Rất quý giá.",
            showroom_only = "Chỉ dùng được trong phòng trưng bày.",
            stolen = "Đồ ăn cắp."
         },
         bonus = function(_1, _2)
            return ("Thay đổi chỉ số đánh trúng thêm %s và sát thương thêm %s.")
               :format(_1, _2)
         end,
         deck = "Thẻ bài đã thu thập",
         dv_pv = function(_1, _2)
            return ("Thay đổi DV thêm %s và PV thêm %s.")
               :format(_1, _2)
         end,
         have_to_identify = "Ngươi cần giám định vật phẩm để biết thông tin.",
         it_is_made_of = function(_1)
            return ("Làm từ %s.")
               :format(_1)
         end,
         living_weapon = function(growth, experience)
            return ("[LV:%d EXP:%d%%]")
               :format(growth, experience)
         end,
         no_information = "Không có thông tin về vật phẩm này.",
         speeds_up_ether_disease = "Đẩy nhanh bệnh Ether khi trang bị.",
         weapon = {
            it_can_be_wielded = {
               melee = "Có thể cầm làm vũ khí cận chiến.",
               ranged = "Có thể cầm làm vũ khí tầm xa.",
               ammo = "Có thể trang bị làm đạn dược.",
            },
            light = "Đây là vũ khí nhẹ.",
            heavy = "Đây là vũ khí nặng.",
            dice = function(dice_x, dice_y, pierce)
               return ("(%dd%d Xuyên giáp %d%%)")
                  :format(dice_x, dice_y, pierce)
            end
         },
         window = {
            error = "Không rõ định nghĩa vật phẩm. Nếu có thể, hãy báo lại menu nào đã mở cửa sổ Thông tin (phím x) (VD: Uống, Bắn gậy, Ăn...).",
            title = "Thông tin vật phẩm"
         }
      },
      filter_name = {
         elona = {
            equip_ammo = "đạn dược",
            drink = "thuốc",
            scroll = "cuộn phép",
            rod = "gậy phép",
            food = "thức ăn",
            furniture = "nội thất",
            furniture_well = "giếng",
            junk = "đồ linh tinh",
            ore = "quặng",
         },
         default = "Không rõ"
      },
      fireproof_blanket = {
         protects_item = function(_1, _2)
            return ("%s bảo vệ đồ đạc của %s khỏi lửa.")
               :format(_1, name(_2))
         end,
         turns_to_dust = function(_1)
            return ("%s hóa thành tro bụi.")
               :format(_1)
         end,
      },
      item_on_the_ground = {
         breaks_to_pieces = function(_1, _2)
            return ("%s trên mặt đất vỡ tan tành.")
               :format(_1)
         end,
         gets_broiled = function(_1)
            return ("%s trên mặt đất được nướng chín vàng.")
               :format(_1)
         end,
         turns_to_dust = function(_1, _2)
            return ("%s trên mặt đất hóa thành tro bụi.")
               :format(_1)
         end,
      },
      items_are_destroyed = "Quá nhiều dữ liệu vật phẩm! Một số vật phẩm trong khu vực này đã bị hủy.",
      kitty_bank_rank = {
         _0 = "(500 GP)",
         _1 = "(2k GP)",
         _2 = "(10K GP)",
         _3 = "(50K GP)",
         _4 = "(500K GP)",
         _5 = "(5M GP)",
         _6 = "(500M GP)"
      },
      title_paren = {
         great = function(_1)
            return ("<%s>"):format(_1)
         end,
         god = function(_1)
            return ("{%s}"):format(_1)
         end,
         article = function(_1)
            return ("%s"):format(_1)
         end
      },
      someones_item = {
         breaks_to_pieces = function(_1, _2, _3)
            return ("%s của %s vỡ tan tành.")
               :format(_1, name(_3))
         end,
         gets_broiled = function(_1, _2)
            return ("%s của %s được nướng chín vàng.")
               :format(_1, name(_2))
         end,
         turns_to_dust = function(_1, _2, _3)
            return ("%s của %s hóa thành tro bụi.")
               :format(_1, name(_3))
         end,
         equipment_turns_to_dust = function(_1, _2, _3)
            return ("%s đang trang bị của %s hóa thành tro bụi.")
               :format(_1, name(_3))
         end,
         falls_and_disappears = "Thứ gì đó rơi xuống đất rồi biến mất...",
         falls_from_backpack = "Thứ gì đó từ ba lô của ngươi rơi xuống đất.",
      },
      stacked = function(_1, _2)
         return ("Đã gộp %s. (Tổng:%s)")
            :format(_1, _2)
      end,
      unknown_item = "vật phẩm không rõ (phiên bản không tương thích)",
      qualified_name = function(name, originalnameref2)
         return name
      end
   },
}
