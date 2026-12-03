return {
   misc = {
      ["and"] = " và ",
      artifact_regeneration = function(_1, _2)
         return ("%s biến hình dạng thành %s.")
            :format(_1, _2)
      end,
      black_cat_licks = function(_1, _2)
         return ("%s liếm %s.")
            :format(name(_1), _2)
      end,
      caught_by_assassins = "Ngươi bị sát thủ phục kích. Phải bảo vệ thân chủ!",
      corpse_is_dried_up = function(_1, _2)
         return ("%s bị phơi khô dưới ánh nắng.")
            :format(_1)
      end,
      curse = {
         blood_sucked = function(_1)
            return ("Thứ gì đó hút máu của %s.")
               :format(name(_1))
         end,
         creature_summoned = "Nhiều sinh vật bị triệu hồi từ xoáy ma thuật.",
         experience_reduced = function(_1)
            return ("%s bị mất kinh nghiệm.")
               :format(name(_1))
         end,
         gold_stolen = function(_1)
            return ("Một bàn tay gian xảo móc mất ít vàng từ ví của %s.")
               :format(name(_1))
         end
      },
      custom = {
         do_you_want_to_delete = function(_1)
            return ("Ngươi có chắc muốn xóa %s? ")
               :format(_1)
         end,
         fail_to_retrieve_file = "Không thể đọc tệp đã chỉ định.",
         incompatible = "Mục đã chọn không tương thích.",
         key_hint = "BackSpace [Xóa]  ",
         pet_team = {
            list = "Danh sách đội",
            name = "Tên",
            which_team = "Ngươi muốn đấu với đội nào? "
         },
         show_room = {
            list = "Danh sách phòng",
            name = "Tên",
            which_show_room = "Ngươi muốn thăm phòng nào? "
         }
      },
      death = {
         crawl_up = "Bò dậy",
         date = function(_1, _2, _3)
            return ("%s/%s/%s")
               :format(_1, _2, _3)
         end,
         dying_message = function(_1)
            return ("\"%s\"")
               :format(_1)
         end,
         good_bye = "Vĩnh biệt... ",
         lie_on_your_back = "Nằm xuống yên nghỉ",
         rank = function(_1)
            return ("Hạng %s")
               :format(_1)
         end,
         you_are_about_to_be_buried = "Ngươi sắp bị chôn vùi...",
         you_died = function(_1, _2)
            return ("%s tại %s.")
               :format(capitalize(_1), _2)
         end,
         you_have_been_buried = "Ngươi đã được an táng. Tạm biệt... (Bấm phím bất kỳ để thoát)",
         you_leave_dying_message = "Ngươi để lại lời trăn trối."
      },
      dungeon_level = function(_1, _2) return ("%s Tầng %s"):format(_1, _2) end,
      extract_seed = function(_1)
         return ("Ngươi tách được hạt giống từ %s.")
            :format(_1)
      end,
      fail_to_cast = {
         creatures_are_summoned = "Nhiều sinh vật bị triệu hồi từ xoáy ma thuật.",
         dimension_door_opens = function(_1)
            return ("Một cánh cổng không gian mở ra trước mặt %s.")
               :format(name(_1))
         end,
         is_confused_more = function(_1)
            return ("%s càng thêm bối rối.")
               :format(name(_1))
         end,
         mana_is_absorbed = function(_1)
            return ("Ma lực của %s bị hấp thụ.")
               :format(name(_1))
         end,
         too_difficult = "Khó quá!"
      },
      get_rotten = function(_1, _2)
         return ("%s bị thiu.")
            :format(_1)
      end,
      hostile_action = {
         get_excited = "Bầy thú trở nên kích động!",
         gets_furious = function(_1)
            return ("%s nổi giận đùng đùng!")
               :format(name(_1))
         end,
         glares_at_you = function(_1)
            return ("%s lườm ngươi.")
               :format(name(_1))
         end
      },
      identify = {
         almost_identified = function(_1, _2)
            return ("Ngươi cảm nhận phẩm chất của %s là %s.")
               :format(_1, _2)
         end,
         fully_identified = function(_1, _2)
            return ("Ngươi thẩm định %s đạt phẩm chất %s.")
               :format(_1, _2)
         end
      },
      income = {
         sent_to_your_house = function(_1)
            return ("Tiền lương %s vàng đã được gửi về nhà ngươi.")
               :format(_1)
         end,
         sent_to_your_house2 = function(_1, _2)
            return ("Tiền lương %s vàng và %s vật phẩm đã được gửi về nhà ngươi.")
               :format(_1, _2)
         end
      },
      living_weapon_taste_blood = function(_1)
         return ("%s đã uống đủ máu!")
            :format(_1)
      end,
      love_miracle = {
         uh = "Ưm...!"
      },
      map = {
         jail = {
            guard_approaches = "Ngươi nghe tiếng bước chân tiến về phía xà lim.",
            leave_here = "Này nhóc, sếp bảo thả ngươi ra rồi đấy. Đừng có vác mặt lại đây nữa, rõ chưa?",
            repent_of_sin = "Ngươi ăn năn hối lỗi.",
            unlocks_your_cell = "Lính canh uể oải mở khóa xà lim cho ngươi."
         },
         museum = {
            chats = { "*xì xào*", "Hừm. Không tệ.", "Cái gì đây?", "Ồ...", "Ta cũng muốn được nhồi bông...", "Thì ra đây là thứ nổi tiếng đó sao..." },
            chats2 = { "*lầm bầm*", "Kinh quá! Ghê tởm thật.", "Này. Nó chết thật chưa thế?", "Biến đi!", "Tuyệt vời thật đấy.", "Sờ thử được không?" }
         },
         shelter = {
            eat_stored_food = "Ngươi ăn lương thực dự trữ.",
            no_longer_need_to_stay = "Ngươi không cần ở trong hầm trú ẩn nữa."
         },
         shop = {
            chats = { "*lầm bầm*", "Ta muốn cái này! Muốn cái này!", "Ồ cái gì đây?", "Ta chỉ xem thôi", "Ví rỗng tuếch rồi...", "Thì ra đây là món nổi tiếng đó..." }
         }
      },
      no_target_around = "Ngươi nhìn quanh nhưng chẳng thấy gì.",
      pregnant = {
         gets_pregnant = function(_1)
            return ("%s đã mang thai.")
               :format(name(_1))
         end,
         pats_stomach = function(_1)
            return ("%s xoa bụng đầy bất an.")
               :format(name(_1))
         end,
         pukes_out = function(_1)
            return ("Nhưng %s nôn thốc ra ngay lập tức.")
               :format(he(_1))
         end,
         something_breaks_out = function(_1)
            return ("Thứ gì đó xé toạc cơ thể %s chui ra ngoài!")
               :format(name(_1))
         end,
         something_is_wrong = { "Ta sắp sinh rồi!", "Bụng ta có gì đó không ổn..." }
      },
      quest = {
         kamikaze_attack = {
            message = "Sứ giả: \"Quân ta đã rút lui an toàn. Ngươi không cần đánh nữa. Hãy rút ngay lập tức!\"",
            stairs_appear = "Bỗng nhiên, cầu thang hiện ra."
         }
      },
      ranking = {
         changed = function(_1, _2, _3, _4)
            return ("Thay đổi hạng (%s %s -> %s) <%s>")
               :format(_1, _2, _3, _4)
         end,
         closer_to_next_rank = "Ngươi tiến thêm một bước tới thứ hạng kế tiếp."
      },
      resurrect = function(_1, _2)
         return ("%s đã hồi sinh!")
            :format(capitalize(_1))
      end,
      ["return"] = {
         air_becomes_charged = "Không khí quanh ngươi trở nên đậm đặc ma lực.",
         forbidden = "Cấm dùng phép Quay về khi đang làm nhiệm vụ. Ngươi vẫn muốn quay về?",
         lord_of_dungeon_might_disappear = "Chúa tể hầm ngục có thể biến mất nếu ngươi trốn lúc này.",
         no_location = "Ngươi chưa biết địa điểm nào để quay về.",
         where_do_you_want_to_go = "Ngươi muốn đi đâu?"
      },
      save = {
         cannot_save_in_user_map = "Không thể lưu game trong bản đồ tự tạo.",
         need_to_save_in_town = "Để cập nhật game, hãy lưu trong thị trấn ở phiên bản trước rồi thử lại.",
         take_a_while = "Quá trình cập nhật dữ liệu có thể mất một lúc.",
         update = function(_1)
            return ("Đang cập nhật dữ liệu lưu từ Ver.%s.")
               :format(_1)
         end
      },
      score = {
         rank = function(_1)
            return ("Hạng %s")
               :format(_1)
         end,
         score = function(_1)
            return ("%s")
               :format(_1)
         end
      },
      shakes_head = function(_1)
         return ("%s lắc đầu.")
            :format(name(_1))
      end,
      sound = {
         can_no_longer_stand = "Thế là quá đủ rồi.",
         get_anger = function(_1)
            return ("%s không thể chịu đựng thêm nữa.")
               :format(name(_1))
         end,
         waken = function(_1)
            return ("%s nghe thấy tiếng động và tỉnh giấc.")
               :format(name(_1))
         end
      },
      spell_passes_through = function(_1)
         return ("Phép thuật xuyên qua %s.")
            :format(name(_1))
      end,
      status_ailment = {
         breaks_away_from_gravity = function(_1)
            return ("%s thoát khỏi trọng lực.")
               :format(name(_1))
         end,
         calms_down = function(_1)
            return ("%s bình tĩnh lại.")
               :format(name(_1))
         end,
         choked = "Ưgh...!",
         insane = { function(_1)
               return ("%s bắt đầu cởi bỏ quần áo.")
                  :format(name(_1))
                    end, function(_1)
               return ("%s la hét.")
                  :format(name(_1))
                         end, function(_1)
               return ("%s nhảy múa.")
                  :format(name(_1))
                              end, "Weeeeeee!", "Tha cho ta! Tha cho ta!", "P-P-Pika!", "Suỵt!", "Vậy ta phải giết.", "Đồ sên trần!" },
         sleepy = "Ngươi buồn ngủ rồi."
      },
      tax = {
         accused = function(_1)
            return ("Ngươi bị truy tố vì trốn thuế suốt %s tháng.")
               :format(_1)
         end,
         bill = "Hóa đơn thuế đã được gửi về nhà ngươi.",
         caution = "Cảnh báo!",
         have_to_go_embassy = "Ngươi phải tới Đại sứ quán Palmia nộp thuế ngay lập tức. ",
         left_bills = function(_1)
            return ("Ngươi đang nợ thuế %s tháng.")
               :format(_1)
         end,
         lose_fame = function(_1)
            return ("Ngươi mất %s danh vọng.")
               :format(_1)
         end,
         no_duty = "Ngươi chưa phải đóng thuế cho đến khi đạt cấp 6.",
         warning = "Cảnh cáo!!"
      },
      walk_down_stairs = "Ngươi bước xuống cầu thang. ",
      walk_up_stairs = "Ngươi bước lên cầu thang. ",
      wet = {
         gets_wet = function(_1)
            return ("%s bị ướt sũng.")
               :format(name(_1))
         end,
         is_revealed = function(_1)
            return ("%s bị lộ nguyên hình.")
               :format(name(_1))
         end
      },
      wields_proudly = {
         the = ""
      }
   }
}
