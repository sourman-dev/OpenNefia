return {
   ui = {
      inv = {
         buy = {
            how_many = function(_1)
               return ("Bao nhiêu? (1 đến %s)")
                  :format(_1)
            end,
            not_enough_money = { "Ngươi kiểm tra ví rồi lắc đầu.", "Ngươi cần kiếm thêm tiền!" },
            prompt = function(_1, _2)
               return ("Ngươi có chắc muốn mua %s với giá %s vàng?")
                  :format(_1, _2)
            end,
            window = {
               price = "Giá"
            }
         },
         cannot_use_cargo_items = "Chỉ dùng được hàng hóa khi ở mặt đất.",
         common = {
            does_not_exist = "Vật phẩm không tồn tại.",
            invalid = function(_1, _2)
               return ("Phát hiện ID vật phẩm không hợp lệ. Vật phẩm Số:%s, Id:%s đã bị xóa khỏi túi đồ.")
                  :format(_1, _2)
            end,
            inventory_is_full = "Túi đồ đã đầy.",
            set_as_no_drop = "Vật phẩm đang khóa chống rơi. Có thể bỏ khóa trong menu <Kiểm tra>.",
            shortcut = {
               cargo = "Không thể gán phím tắt cho hàng hóa."
            }
         },
         drop = {
            cannot_anymore = "Không thể vứt thêm vật phẩm được nữa.",
            how_many = function(_1)
               return ("Bao nhiêu? (1 đến %s)")
                  :format(_1)
            end,
            multi = "Ngươi có thể vứt liên tục nhiều vật phẩm."
         },
         eat = {
            too_bloated = { "Ngươi quá no để ăn tiếp.", "Ngươi đã no căng bụng rồi.", "Dạ dày ngươi không thể tiêu hóa thêm nữa." }
         },
         equip = {
            blessed = "Ngươi cảm thấy như có ánh mắt dõi theo đầy thiện ý.",
            cursed = "Ngươi bỗng thấy ớn lạnh sống lưng.",
            doomed = "Ngươi vừa tiến thêm một bước tới diệt vong.",
            too_heavy = "Món này quá nặng để trang bị.",
            you_equip = function(_1)
               return ("Ngươi trang bị %s.")
                  :format(_1)
            end
         },
         examine = {
            no_drop = {
               set = function(_1)
                  return ("Đã khóa chống rơi cho %s.")
                     :format(_1)
               end,
               unset = function(_1)
                  return ("Đã bỏ khóa chống rơi cho %s.")
                     :format(_1)
               end
            }
         },
         give = {
            abortion = "Hủy bỏ...",
            cursed = "Món này bị nguyền!",
            engagement = function(_1)
               return ("%s đỏ mặt.")
                  :format(name(_1))
            end,
            inventory_is_full = function(_1)
               return ("Túi đồ của %s đã đầy.")
                  :format(name(_1))
            end,
            is_sleeping = function(_1)
               return ("%s đang ngủ.")
                  :format(name(_1))
            end,
            love_potion = {
               dialog = { "Đồ khốn!", "Ngươi định làm trò gì thế!", "Lính canh! Lính canh!" },
               text = function(_1)
                  return ("%s tức giận ném nó xuống đất.")
                     :format(name(_1))
               end
            },
            no_more_drink = "Đủ rồi đấy.",
            present = {
               dialog = "Cảm ơn nhiều!",
               text = function(_1, _2)
                  return ("Ngươi tặng %s cho %s.")
                     :format(_2, name(_1))
               end
            },
            refuse_dialog = {
               too_heavy = "Nặng quá!",
               is_furniture = "Không đời nào.",
               is_junk = "Ta không cần thứ này.",
               is_cargo = "Đừng hòng!"
            },
            refuses = function(_1, _2)
               return ("%s từ chối nhận %s.")
                  :format(name(_1), _2)
            end,
            too_creepy = "Ta không nhận đâu. Trông ghê quá.",
            you_hand = function(_1, _2)
               return ("Ngươi đưa %s cho %s.")
                  :format(_1, name(_2))
            end
         },
         identify = {
            fully = function(_1)
               return ("Vật phẩm được giám định hoàn toàn là %s.")
                  :format(_1)
            end,
            need_more_power = "Cần kỹ năng Giám định cao hơn để biết thêm chi tiết.",
            partially = function(_1)
               return ("Vật phẩm được giám định sơ bộ là %s.")
                  :format(_1)
            end
         },
         offer = {
            no_altar = "Ở đây không có bàn thờ nào."
         },
         put = {
            container = {
               cannot_hold_cargo = "Hòm chứa không đựng được hàng hóa.",
               full = "Hòm chứa đã đầy.",
               too_heavy = function(_1)
                  return ("Hòm chỉ đựng được vật nặng dưới %s.")
                     :format(_1)
               end
            },
            guild = {
               have_no_quota = "Ngươi không có chỉ tiêu cho Hội Pháp Sư.",
               remaining = function(_1)
                  return ("Cần thêm %s điểm hội để thăng hạng.")
                     :format(_1)
               end,
               you_deliver = function(_1)
                  return ("Ngươi giao nộp %s. ")
                     :format(_1)
               end,
               you_fulfill = "Ngươi đã hoàn thành chỉ tiêu!"
            },
            harvest = function(_1, _2, _3, _4)
               return ("Ngươi giao nộp %s. +%s Đã giao(%s) Chỉ tiêu (%s)")
                  :format(_1, _2, _3, _4)
            end,
            tax = {
               do_not_have_to = "Ngươi chưa phải nộp thuế lúc này.",
               not_enough_money = "Ngươi không đủ tiền.",
               you_pay = function(_1)
                  return ("Ngươi đã nộp %s.")
                     :format(_1)
               end
            }
         },
         sell = {
            how_many = function(_1)
               return ("Bao nhiêu? (1 đến %s)")
                  :format(_1)
            end,
            not_enough_money = function(_1)
               return ("%s kiểm tra ví rồi lắc đầu.")
                  :format(name(_1))
            end,
            prompt = function(_1, _2)
               return ("Ngươi có chắc muốn bán %s với giá %s vàng?")
                  :format(_1, _2)
            end
         },
         steal = {
            do_not_rob_ally = "Ngươi không muốn ăn trộm của đồng hành.",
            has_nothing = function(_1)
               return ("%s không có gì để trộm.")
                  :format(name(_1))
            end,
            there_is_nothing = "Không có gì để trộm."
         },
         take = {
            can_claim_more = function(_1)
               return ("Ngươi có thể nhận thêm %s gia bảo nữa.")
                  :format(_1)
            end,
            no_claim = "Ngươi không còn lượt nhận.",
            really_leave = "Chắc chắn bỏ lại các vật phẩm này?"
         },
         take_ally = {
            cursed = function(_1)
               return ("%s bị nguyền nên không thể tháo ra.")
                  :format(_1)
            end,
            refuse_dialog = "Của ta mà.",
            swallows_ring = function(_1, _2)
               return ("%s tức giận nuốt chửng %s.")
                  :format(name(_1), _2)
            end,
            window = {
               equip = "Trang bị:",
               equip_weight = function(_1, _2)
                  return ("Nặng TB: %s%s"):format(_1, _2)
               end
            },
            you_take = function(_1)
               return ("Ngươi lấy lại %s.")
                  :format(_1)
            end
         },
         throw = {
            cannot_see = "Không nhìn thấy vị trí đó.",
            location_is_blocked = "Vị trí đó bị chặn rồi."
         },
         title = {
            general = "Kiểm tra món nào? ",
            give = "Muốn tặng món nào? ",
            buy = "Muốn mua món nào? ",
            sell = "Muốn bán món nào? ",
            identify = "Muốn giám định món nào? ",
            use = "Dùng món nào? ",
            open = "Mở món nào? ",
            cook = "Nấu món nào? ",
            dip_source = "Pha trộn món nào? ",
            dip = function(_1)
               return ("Muốn áp dụng hiệu ứng của %s lên món nào?")
                  :format(_1)
            end,
            offer = "Muốn hiến tế món nào cho Thần? ",
            drop = "Vứt món nào? ",
            trade = "Muốn đổi món nào? ",
            present = function(_1)
               return ("Ngươi muốn đổi món gì lấy %s?")
                  :format(_1)
            end,
            take = "Lấy món nào? ",
            target = "Nhắm vào đâu? ",
            put = "Đặt món nào? ",
            receive = "Muốn nhận món nào? ",
            throw = "Ném món nào? ",
            steal = "Trộm món nào? ",
            trade2 = "Đổi món nào? ",
            reserve = "Muốn giữ chỗ món nào? ",
            get = "Muốn nhặt món nào? ",
            equip = "Trang bị món nào?",
            eat = "Ăn món nào? ",
            read = "Đọc món nào? ",
            drink = "Uống món nào? ",
            zap = "Bắn gậy nào? "
         },
         trade = {
            too_low_value = function(_1)
               return ("Ngươi không có món nào xứng giá %s.")
                  :format(_1)
            end,
            you_receive = function(_1, _2)
               return ("Ngươi nhận được %s để đổi lấy %s.")
                  :format(_2, _1)
            end
         },
         trade_medals = {
            inventory_full = "Túi đồ đã đầy.",
            medal_value = function(_1)
               return ("%s Xu")
                  :format(_1)
            end,
            medals = function(_1)
               return ("(Xu: %s)")
                  :format(_1)
            end,
            not_enough_medals = "Ngươi không đủ xu.",
            window = {
               medal = "Huy chương"
            },
            you_receive = function(_1)
               return ("Ngươi nhận được %s!")
                  :format(_1)
            end
         },
         window = {
            change = "Đổi",
            ground = "Mặt đất",
            main_hand = "Tay chính",
            name = "Tên",
            select_item = function(_1)
               return ("%s")
                  :format(_1)
            end,
            tag = {
               multi_drop = "Vứt nhiều",
               no_drop = "Khóa rơi"
            },
            total_weight = function(_1, _2, _3)
               return ("Nặng %s/%s  Hàng hóa %s")
                  :format(_1, _2, _3)
            end,
            weight = "Nặng"
         }
      }
   }
}
