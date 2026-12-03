return {
   action = {
      ally_joins = {
         party_full = "Đội của ngươi đã đầy rồi. Không thể mời thêm ai nữa.",
         success = function(_1)
            return ("%s gia nhập đội của ngươi!")
               :format(basename(_1))
         end
      },
      ammo = {
         current = "Loại đạn hiện tại:",
         is_not_capable = function(_1)
            return ("%s không thể đổi loại đạn.")
               :format(_1)
         end,
         need_to_equip = "Ngươi cần trang bị đạn.",
         normal = "Thường",
         unlimited = "Vô hạn"
      },
      angband = {
         at = "Á á á!!",
         q = "Cái gì...",
         y = "Không... không..."
      },
      autopick = {
         reloaded_autopick_file = "Đã tải lại tệp tự nhặt đồ."
      },
      backpack_squashing = function(_1)
         return ("%s đang bị ba lô đè bẹp!")
            :format(name(_1))
      end,
      bash = {
         air = function(_1)
            return ("%s húc vào khoảng không.")
               :format(name(_1))
         end,
         choked = {
            dialog = "Ngươi cứu ta rồi!",
            execute = function(_1, _2)
               return ("%s húc hết sức vào %s.")
                  :format(name(_1), name(_2))
            end,
            spits = function(_1)
               return ("%s nhổ ra bánh mochi.")
                  :format(name(_1))
            end
         },
         disturbs_sleep = function(_1, _2)
            return ("%s làm phiền giấc ngủ %s.")
               :format(name(_1), his(_2))
         end,
         door = {
            cracked = "Cánh cửa hơi nứt ra.",
            destroyed = "Ngươi húc vào cửa. Cánh cửa bị phá hủy.",
            execute = "Ngươi húc vào cửa.",
            hurt = function(_1)
               return ("%s bị đau cơ.")
                  :format(name(_1))
            end,
            jail = "Đúng như dự đoán, cửa nhà ngục rất cứng."
         },
         execute = function(_1, _2)
            return ("%s húc vào %s.")
               :format(name(_1), name(_2))
         end,
         prompt = "Ngươi muốn húc theo hướng nào? ",
         shatters_pot = function(_1)
            return ("%s đập vỡ cái bình.")
               :format(name(_1))
         end,
         tree = {
            execute = function(_1)
               return ("Ngươi dồn sức húc vào %s.")
                  :format(_1)
            end,
            falls_down = function(_1)
               return ("%s rơi từ trên cây xuống.")
                  :format(_1)
            end,
            no_fruits = "Có vẻ trên cây chẳng còn quả nào."
         }
      },
      cannot_do_in_global = "Không thể làm điều đó khi đang ở bản đồ thế giới.",
      cast = {
         confused = function(_1)
            return ("%s cố niệm phép trong cơn choáng váng.")
               :format(name(_1))
         end,
         fail = function(_1)
            return ("%s niệm phép thất bại.")
               :format(name(_1))
         end,
         other = function(_1, _2)
            return ("%s%s")
               :format(name(_1), _2)
         end,
         overcast_warning = "Ngươi sắp niệm phép quá sức. Ngươi chắc chứ?",
         self = function(_1, _2)
            return ("%s niệm %s.")
               :format(name(_1), _2)
         end,
         silenced = "Sương mù câm lặng làm gián đoạn phép thuật."
      },
      close = {
         blocked = "Có thứ gì đó chắn trên sàn.",
         execute = function(_1)
            return ("%s đóng cửa.")
               :format(name(_1))
         end,
         nothing_to_close = "Không có gì để đóng."
      },
      day_breaks = "Trời sáng rồi.",
      dig = {
         prompt = "Ngươi muốn đào theo hướng nào? ",
         too_exhausted = "Ngươi quá kiệt sức để làm việc đó."
      },
      dip = {
         execute = function(_1, _2)
            return ("Ngươi nhúng %s vào %s.")
               :format(_1, _2)
         end,
         result = {
            bait_attachment = function(_1, _2)
               return ("Ngươi móc mồi vào %s bằng %s.")
                  :format(_1, _2)
            end,
            becomes_blessed = function(_1)
               return ("%s tỏa ánh bạc lấp lánh.")
                  :format(_1)
            end,
            becomes_cursed = function(_1)
               return ("%s bị bao phủ bởi luồng khí hắc ám.")
                  :format(_1)
            end,
            blessed_item = function(_1, _2)
               return ("Ngươi rưới %s lên %s.")
                  :format(_1, _2)
            end,
            dyeing = function(_1)
               return ("Ngươi nhuộm %s.")
                  :format(_1)
            end,
            empty_bottle_shatters = "Ngươi nghe thấy tiếng chai rỗng vỡ tan.",
            gains_acidproof = function(_1)
               return ("%s có khả năng chống axit.")
                  :format(_1)
            end,
            gains_fireproof = function(_1)
               return ("%s có khả năng chống lửa.")
                  :format(_1)
            end,
            good_idea_but = "Ý hay đấy! Nhưng...",
            holy_well_polluted = "Giếng thánh đã bị ô uế.",
            love_food = {
               grin = "Ngươi cười nham hiểm.",
               guilty = "Ngươi thấy hơi áy náy...",
               made = "Ngươi đã làm ra món ăn kích tình! "
            },
            natural_potion = "Ngươi múc nước từ giếng vào chai rỗng.",
            natural_potion_drop = "Ối! Ngươi làm rơi chai rỗng xuống giếng rồi...",
            natural_potion_dry = function(_1)
               return ("%s đã cạn nước.")
                  :format(_1)
            end,
            poisoned_food = "Ngươi cười nham hiểm.",
            put_on = function(_1, _2)
               return ("Ngươi rưới %s lên %s.")
                  :format(_2, _1)
            end,
            snow_melts = {
               blending = "Nhưng tuyết chỉ tan chảy mất.",
               dip = "Tuyết tan chảy mất."
            },
            well_dry = function(_1)
               return ("%s đã khô cạn hoàn toàn.")
                  :format(_1)
            end,
            well_refill = function(_1, _2)
               return ("Ngươi ném %s vào %s.")
                  :format(_1, _2)
            end,
            well_refilled = function(_1)
               return ("%s lóe sáng trong giây lát.")
                  :format(_1)
            end
         },
         rots = function(_1)
            return ("%s bị thối rữa.")
               :format(_1)
         end,
         rusts = function(_1)
            return ("%s bị gỉ sét.")
               :format(_1)
         end,
         unchanged = function(_1)
            return ("%s vẫn không thay đổi.")
               :format(_1)
         end,
         you_get = function(_1)
            return ("Ngươi nhận được %s.")
               :format(_1)
         end
      },
      drink = {
         potion = function(_1, _2)
            return ("%s uống %s.")
               :format(name(_1), _2)
         end,
         well = {
            completely_dried_up = function(_1)
               return ("%s đã cạn kiệt hoàn toàn.")
                  :format(_1)
            end,
            draw = function(_1, _2)
               return ("%s múc nước từ %s.")
                  :format(name(_1), _2)
            end,
            dried_up = function(_1)
               return ("%s đã cạn.")
                  :format(_1)
            end,
            effect = {
               default = "Chà, nước mát uống thật sảng khoái.",
               falls = {
                  dialog = function(_1)
                     return ("%s hét lên: \"C-Cho ta nắm tay với!\"")
                        :format(name(_1))
                  end,
                  floats = function(_1)
                     return ("Chẳng mấy chốc %s nổi lên mặt nước.")
                        :format(he(_1))
                  end,
                  text = function(_1)
                     return ("%s rơi xuống giếng!")
                        :format(name(_1))
                  end
               },
               finds_gold = function(_1)
                  return ("%s tìm thấy vài đồng vàng dưới nước.")
                     :format(name(_1))
               end,
               monster = "Có thứ gì đó chui ra từ cái giếng!",
               pregnancy = function(_1)
                  return ("%s nuốt phải thứ gì đó không ổn.")
                     :format(name(_1))
               end,
               wish_too_frequent = "Ngươi cảm thấy một vận may vừa thoáng qua."
            },
            is_dry = function(_1)
               return ("%s đã cạn.")
                  :format(_1)
            end
         }
      },
      drop = {
         execute = function(_1)
            return ("Ngươi vứt %s.")
               :format(_1)
         end,
         too_many_items = "Chỗ này chật quá rồi. Không thể vứt thêm đồ được nữa.",
         water_is_blessed = "Nước đã được ban phước."
      },
      eat = {
         snatches = function(_1, _2)
            return ("%s giật lấy thức ăn của %s.")
               :format(name(_1), name(_2))
         end
      },
      equip = {
         two_handed = {
            fits_well = function(_1)
               return ("%s rất hợp với lối đánh hai tay.")
                  :format(_1)
            end,
            too_heavy = function(_1)
               return ("%s quá nặng cho lối đánh song thủ.")
                  :format(_1)
            end,
            too_heavy_other_hand = function(_1)
               return ("%s quá nặng cho lối đánh song thủ.")
                  :format(_1)
            end,
            too_heavy_when_riding = function(_1)
               return ("%s quá nặng để dùng khi đang cưỡi thú.")
                  :format(_1)
            end,
            too_light = function(_1)
               return ("%s quá nhẹ cho lối đánh hai tay.")
                  :format(_1)
            end
         },
         you_change = "Ngươi thay đổi trang bị."
      },
      exit = {
         cannot_save_in_usermap = "Không thể lưu game trong bản đồ tự tạo. Vẫn thoát chứ?",
         choices = {
            cancel = "Hủy",
            exit = "Thoát",
            game_setting = "Cài đặt game",
            return_to_title = "Về màn hình chính"
         },
         prompt = "Ngươi có muốn lưu game và thoát không?",
         saved = "Đã lưu game thành công.",
         you_close_your_eyes = "Ngươi nhắm mắt lại và lặng lẽ chìm vào giấc ngủ. (Bấm phím bất kỳ để thoát)"
      },
      exit_map = {
         burdened_by_cargo = "Sức nặng của hàng hóa làm chậm bước di chuyển của ngươi.",
         cannot_enter_jail = "Lính canh xua ngươi ra khỏi nhà ngục.",
         delivered_to_your_home = "Ngươi đã được đưa về nhà.",
         entered = function(_1)
            return ("Ngươi đã tiến vào %s.")
               :format(_1)
         end,
         gate = {
            need_network = "Ngươi cần bật cài đặt mạng.",
            step_into = "Ngươi bước vào cánh cổng. Cánh cổng biến mất."
         },
         it_is_hot = "Nóng quá!",
         larna = "Ngươi đã đặt chân đến thị trấn Larna.",
         left = function(_1)
            return ("Ngươi đã rời khỏi %s.")
               :format(_1)
         end,
         mountain_pass = "Ngươi đã tiến vào Đèo Núi.",
         no_invitation_to_pyramid = "Ngươi không có thư mời.",
         not_permitted = "Ngươi không được phép thám hiểm hầm ngục này.",
         returned_to = function(_1)
            return ("Ngươi đã trở về %s.")
               :format(_1)
         end,
         surface = {
            left = function(_1)
               return ("Ngươi đã rời khỏi mặt đất của %s.")
                  :format(_1)
            end,
            returned_to = function(_1)
               return ("Ngươi đã quay lại mặt đất của %s.")
                  :format(_1)
            end
         }
      },
      gatcha = {
         do_not_have = function(_1)
            return ("Ngươi không có %s.")
               :format(_1)
         end,
         prompt = function(_1)
            return ("Trả %s để quay gasha-gasha?")
               :format(_1)
         end
      },
      get = {
         air = "Ngươi vồ vào khoảng không.",
         building = {
            prompt = "Thực sự tháo dỡ công trình này?",
            remove = "Ngươi tháo dỡ công trình."
         },
         cannot_carry = "Ngươi không thể mang theo nó.",
         not_owned = { "Đó không phải tài sản của ngươi.", "Không thể cứ thế mà lấy được.", "Thứ đó không phải của ngươi." },
         plant = {
            dead = "Ngươi ngắt một cái cây đã chết.",
            young = "Ngươi ngắt một cây non."
         },
         snow = "Ngươi vốc một nắm tuyết."
      },
      hit_key_for_help = "Bấm phím ? để xem trợ giúp.",
      interact = {
         change_tone = {
            hint = {
               action = {
                  show_hidden = "Hiện mục ẩn",
                  change_tone = "Đổi giọng điệu"
               }
            },
            default_tone = "Giọng điệu mặc định",
            is_somewhat_different = function(_1)
               return ("%s trông hơi khác lạ.")
                  :format(name(_1))
            end,
            prompt = function(_1)
               return ("Muốn dạy cho %s câu gì? ")
                  :format(name(_1))
            end,
            title = "Giọng điệu",
            tone_title = "Tiêu đề",
            mod_name = "Mod"
         },
         choices = {
            appearance = "Ngoại hình",
            attack = "Tấn công",
            bring_out = "Dắt ra",
            change_tone = "Đổi giọng điệu",
            give = "Tặng",
            info = "Thông tin",
            inventory = "Túi đồ",
            name = "Đặt tên",
            release = "Thả đi",
            talk = "Nói chuyện",
            teach_words = "Dạy nói"
         },
         choose = "Chọn hướng của mục tiêu.",
         name = {
            cancel = "Ngươi đã đổi ý.",
            prompt = function(_1)
               return ("Ngươi muốn gọi %s là gì? ")
                  :format(him(_1))
            end,
            you_named = function(_1)
               return ("Ngươi đặt tên cho %s là %s.")
                  :format(him(_1), basename(_1))
            end
         },
         prompt = function(_1)
            return ("Ngươi muốn làm gì với %s? ")
               :format(him(_1))
         end,
         release = function(_1)
            return ("Ngươi thả %s đi.")
               :format(name(_1))
         end
      },
      look = {
         find_nothing = "Ngươi nhìn quanh nhưng chẳng thấy gì.",
         target = function(_1)
            return ("Ngươi nhắm vào %s.")
               :format(name(_1))
         end,
         target_ground = "Ngươi nhắm vào mặt đất."
      },
      melee = {
         shield_bash = function(_1, _2)
            return ("%s dùng khiên húc %s.")
               :format(name(_1), name(_2))
         end
      },
      move = {
         carry_too_much = "Ngươi mang quá nặng, không thể nhúc nhích!",
         confused = "*bộp*",
         displace = {
            dialog = { "Ối, xin lỗi.", "Coi chừng đấy." },
            text = function(_1)
               return ("Ngươi đổi chỗ với %s.")
                  :format(name(_1))
            end
         },
         drunk = "*loạng choạng*",
         feature = {
            material = {
               mining = "Ngươi có thể khai thác nguyên liệu tại mỏ khoáng này.",
               plants = "Ngươi có thể thu thập nguyên liệu từ cây cối ở đây.",
               remains = "Ngươi có thể thu thập nguyên liệu từ xác vật nằm đây.",
               spot = "Ngươi có thể lục tìm nơi này để lấy ít nguyên liệu.",
               spring = "Ngươi có thể thu thập nguyên liệu từ con suối này."
            },
            seed = {
               growth = {
                  bud = function(_1)
                     return ("Một chồi %s đang lớn.")
                        :format(_1)
                  end,
                  seed = function(_1)
                     return ("Một hạt %s đã được gieo.")
                        :format(_1)
                  end,
                  tree = function(_1)
                     return ("Cây %s đã ra rất nhiều quả.")
                        :format(_1)
                  end,
                  withered = function(_1)
                     return ("Cây %s đã héo rũ...")
                        :format(_1)
                  end
               },
            },
            stair = {
               down = "Ở đây có cầu thang đi xuống.",
               up = "Ở đây có cầu thang đi lên."
            }
         },
         global = {
            ambush = {
               message = function(_1, _2)
                  return ("Phục kích! (Cách thị trấn gần nhất:%s Sức mạnh địch:%s)")
                     :format(_1, _2)
               end,
               rank = {
                  dragon = "Cấp Rồng",
                  drake = "Cấp Á Long",
                  grizzly_bear = "Cấp Gấu Xám",
                  lich = "Cấp Lich",
                  orc = "Cấp Orc",
                  putit = "Cấp Putit"
               },
            },
            diastrophism = "Một trận kiến tạo địa chất bất ngờ rung chuyển lục địa.",
            nap = "Ngươi chợp mắt một lát.",
            weather = {
               heavy_rain = {
                  message = { "Mưa như trút nước. Ngươi lạc mất đường rồi.", "Chẳng nhìn thấy gì cả!" },
                  sound = { "*tí tách*", "*rào rào*", "*lộp bộp*", "*tõm*", "*xào xạc*" }
               },
               snow = {
                  eat = "Đói quá rồi. Ngươi bốc tuyết ăn tạm.",
                  message = { "Tuyết làm chậm bước đường của ngươi.", "Ngươi bị kẹt trong đống tuyết.", "Đường đầy tuyết thật khó đi." },
                  sound = { "*lạo xạo*", "*bịch*", "*xì*", "*sột soạt*", "*kẽo kẹt*" }
               }
            }
         },
         interrupt = function(_1)
            return ("%s nhìn chằm chằm vào mặt ngươi.")
               :format(name(_1))
         end,
         item_on_cell = {
            building = function(_1)
               return ("%s được xây dựng tại đây.")
                  :format(_1)
            end,
            item = function(_1)
               return ("Ngươi thấy %s ở đây.")
                  :format(_1)
            end,
            more_than_three = function(_1)
               return ("Có %s món đồ nằm ở đây.")
                  :format(_1)
            end,
            not_owned = function(_1)
               return ("Ngươi thấy %s đặt ở đây.")
                  :format(_1)
            end
         },
         leave = {
            abandoning_quest = "Cảnh báo! Ngươi sắp từ bỏ nhiệm vụ hiện tại.",
            prompt = function(_1)
               return ("Ngươi có muốn rời khỏi %s không? ")
                  :format(_1)
            end
         },
         sense_something = "Ngươi cảm thấy có gì đó dưới chân mình.",
         trap = {
            activate = {
               blind = "Hàng lít mực bắn tung tóe.",
               confuse = "Khí thối nồng nặc lan tỏa.",
               mine = "*bùùùm*",
               paralyze = "Khí gây tê lan tỏa.",
               poison = "Khí độc lan tỏa.",
               sleep = "Khí gây ngủ lan tỏa.",
               spears = {
                  target_floating = function(_1)
                     return ("Nhưng chúng không chạm tới %s.")
                        :format(name(_1))
                  end,
                  text = "Nhiều ngọn giáo phóng lên từ mặt đất."
               },
               text = function(_1)
                  return ("%s giẫm trúng bẫy!")
                     :format(name(_1))
               end
            },
            disarm = {
               dismantle = "Ngươi tháo dỡ cái bẫy.",
               fail = "Ngươi gỡ bẫy thất bại.",
               succeed = "Ngươi đã gỡ được bẫy."
            },
            evade = function(_1)
               return ("%s né được bẫy.")
                  :format(name(_1))
            end
         },
         twinkle = "*lấp lánh*",
         walk_into = function(_1)
            return ("Ngươi bước vào %s.")
               :format(_1)
         end
      },
      new_day = "Một ngày trôi qua, bình minh mới lại đến.",
      npc = {
         arena = { "Cố lên!", "Đổ máu nữa đi!", "Đánh nó!", "Dùng cái đầu đi!", "Hú hú!", "Lên đi!", "Đánh hay lắm.", "Yeee!" },
         drunk = {
            annoyed = {
               dialog = "Hết giờ của ngươi rồi, đồ say xỉn!",
               text = function(_1)
                  return ("%s tỏ ra cực kỳ khó chịu với kẻ say xỉn.")
                     :format(name(_1))
               end
            },
            dialog = { "Làm một ly nào cưng.", "Nhìn gì thế?", "Ta đâu có say.", "Vui vẻ chút đi nào." },
            gets_the_worse = function(_1, _2)
               return ("%s say quá hóa rồ và tóm lấy %s.")
                  :format(name(_1), name(_2))
            end
         },
         is_busy_now = function(_1)
            return ("%s hiện đang bận.")
               :format(name(_1))
         end,
         leash = {
            dialog = { "Ái!", "Dừng lại!" },
            untangle = function(_1)
               return ("%s gỡ dây xích ra.")
                  :format(name(_1))
            end
         },
         sand_bag = { "Thả ta ra ngay.", "Ta sẽ không quên chuyện này đâu.", "Đánh ta đi!" }
      },
      offer = {
         claim = function(_1)
            return ("%s chiếm lấy tế đàn bỏ trống.")
               :format(_1)
         end,
         do_not_believe = "Ngươi không tin vào Thần linh.",
         execute = function(_1, _2)
            return ("Ngươi đặt %s lên tế đàn và khẽ gọi tên %s.")
               :format(_1, _2)
         end,
         result = {
            best = function(_1, _2)
               return ("%s rực sáng khắp nơi rồi biến mất.")
                  :format(_1)
            end,
            good = function(_1, _2)
               return ("%s lóe sáng trong chốc lát rồi biến mất. Một ngọn cỏ ba lá rơi xuống từ tế đàn.")
                  :format(_1)
            end,
            okay = function(_1, _2)
               return ("%s sáng lên trong chốc lát rồi biến mất.")
                  :format(_1)
            end,
            poor = function(_1, _2)
               return ("%s biến mất.")
                  :format(_1)
            end
         },
         take_over = {
            attempt = function(_1, _2)
               return ("Làn sương kỳ lạ bao trùm khắp nơi. Ngươi thấy bóng hình của %s và %s đang giao đấu dữ dội.")
                  :format(_1, _2)
            end,
            fail = function(_1)
               return ("%s giữ vững tế đàn.")
                  :format(_1)
            end,
            shadow = "Bóng hình vị thần của ngươi dần trở nên rõ nét hơn.",
            succeed = function(_1)
               return ("%s đoạt lấy tế đàn.")
                  :format(_1)
            end
         }
      },
      open = {
         door = {
            fail = function(_1)
               return ("%s mở cửa thất bại.")
                  :format(name(_1))
            end,
            succeed = function(_1)
               return ("%s mở cửa.")
                  :format(name(_1))
            end
         },
         empty = "Bên trong trống rỗng!",
         goods = function(_1)
            return ("Nhiều món hàng chất lượng rơi ra từ %s.")
               :format(_1)
         end,
         new_year_gift = {
            cursed_letter = "Ngươi tìm thấy một bức thư bị nguyền bên trong.",
            ring = "*reng reng reng*",
            something_inside = "Có thứ gì đó bên trong gói quà.",
            something_jumps_out = "Thứ gì đó nhảy xổ ra từ gói quà!",
            trap = "Là bẫy! Món quà bốc cháy.",
            wonderful = "Thật là một món quà tuyệt vời!",
            younger_sister = "Bên trong gói quà là em gái của ngươi!"
         },
         only_in_home = "Ngươi chỉ có thể dùng nó ở nhà mình.",
         only_in_shop = "Ngươi chỉ có thể dùng nó ở cửa hàng của mình.",
         shackle = {
            dialog = "Moyer hét lên: \"Đồ ngốc!\"",
            text = "Ngươi mở khóa còng chân."
         },
         text = function(_1)
            return ("Ngươi mở %s.")
               :format(_1)
         end
      },
      pick_up = {
         do_you_want_to_remove = function(_1)
            return ("Ngươi có muốn tháo %s không?")
               :format(_1)
         end,
         execute = function(_1, _2)
            return ("%s nhặt %s.")
               :format(name(_1), _2)
         end,
         poison_drips = function(_1)
            return ("Chất độc nhỏ giọt từ tay của %s.")
               :format(name(_1))
         end,
         put_in_container = function(_1)
            return ("Ngươi bỏ %s vào thùng chứa.")
               :format(_1)
         end,
         shopkeepers_inventory_is_full = "Kho đồ của chủ tiệm đã đầy.",
         thieves_guild_quota = function(_1)
            return ("Ngươi vẫn cần bán lượng hàng trị giá %s đồng vàng để thăng hạng trong Hội Đạo Chích.")
               :format(_1)
         end,
         used_by_mount = function(_1)
            return ("%s đang sử dụng nó.")
               :format(name(_1))
         end,
         you_absorb_magic = function(_1, _2)
            return ("%s hấp thụ ma lực từ %s.")
               :format(name(_2), _1)
         end,
         you_buy = function(_1)
            return ("Ngươi mua %s.")
               :format(_1)
         end,
         you_sell = function(_1)
            return ("Ngươi bán %s.")
               :format(_1)
         end,
         you_sell_stolen = function(_1)
            return ("Ngươi bán %s. (Đã bán đồ trộm) ")
               :format(_1)
         end,
         your_inventory_is_full = "Túi đồ của ngươi đã đầy."
      },
      plant = {
         cannot_plant_it_here = "Không thể trồng ở đây.",
         execute = function(_1)
            return ("Ngươi trồng %s.")
               :format(_1)
         end,
         harvest = function(_1)
            return ("Ngươi thu hoạch %s.")
               :format(_1)
         end,
         new_plant_grows = "Một cây mới mọc lên!",
         on_field = function(_1)
            return ("Ngươi trồng %s xuống ruộng.")
               :format(_1)
         end
      },
      playtime_report = function(_1)
         return ("Ngươi đã chơi Elona được %s giờ.")
            :format(_1)
      end,
      quicksave = " *Lưu* ",
      ranged = {
         equip = {
            need_ammo = "Ngươi cần trang bị đạn hoặc mũi tên.",
            need_weapon = "Ngươi cần trang bị vũ khí bắn.",
            wrong_ammo = "Ngươi đang trang bị sai loại đạn."
         },
         load_normal_ammo = "Ngươi nạp đạn thường.",
         no_target = "Không tìm thấy mục tiêu nào."
      },
      read = {
         book = {
            already_decoded = "Ngươi đã giải mã cuốn sách này rồi.",
            book_of_rachel = "Đó là một câu chuyện cổ tích dễ thương do Rachel viết.",
            falls_apart = function(_1)
               return ("%s rã nát thành từng mảnh.")
                  :format(_1)
            end,
            finished_decoding = function(_1)
               return ("Ngươi đã giải mã xong %s!")
                  :format(_1)
            end,
            not_interested = "Ngươi không hứng thú với cuốn sách này. Vẫn muốn đọc chứ? ",
            void_permit = "Theo tấm thẻ, giờ ngươi đã được phép thám hiểm Hư Không."
         },
         cannot_see = function(_1)
            return ("%s chẳng nhìn thấy gì cả.")
               :format(name(_1))
         end,
         recipe = {
            info = "Ngươi có thể thêm công thức của món đồ đã từng chế tạo. (Chưa hỗ trợ)",
            learned = "Ngươi đã học được công thức!"
         },
         scroll = {
            dimmed_or_confused = function(_1)
               return ("%s loạng choạng.")
                  :format(name(_1))
            end,
            execute = function(_1, _2)
               return ("%s đọc %s.")
                  :format(name(_1), _2)
            end
         }
      },
      really_attack = function(_1)
         return ("Thực sự tấn công %s?")
            :format(name(_1))
      end,
      search = {
         crystal = {
            close = "Không khí xung quanh tràn ngập sự tĩnh lặng căng thẳng.",
            far = "Vẫn còn, vẫn nằm rất xa phía trước.",
            normal = "Trái tim ngươi bắt đầu đập rộn ràng trong lồng ngực.",
            sense = "Ngươi cảm nhận có một viên tinh thể xanh lam nằm đâu đó trong khu vực này."
         },
         discover = {
            hidden_path = "Ngươi phát hiện ra một lối đi ẩn.",
            trap = "Ngươi phát hiện ra một cái bẫy."
         },
         execute = "Ngươi dò xét xung quanh một cách cẩn thận.",
         small_coin = {
            close = "Ngươi thấy thứ gì đó lấp lánh.",
            far = "Ngươi linh cảm thấy thứ gì đó.",
            find = "Ngươi tìm thấy một đồng xu nhỏ!"
         }
      },
      shortcut = {
         cannot_use_anymore = "Ngươi không thể dùng phím tắt này nữa.",
         cannot_use_spell_anymore = "Ngươi không thể dùng phép thuật đó nữa.",
         unassigned = "Phím này chưa được gán."
      },
      someone_else_is_using = "Có người khác đang dùng món đồ này.",
      take_screenshot = "Ngươi đã chụp ảnh màn hình.",
      target = {
         level = {
            _0 = function(_1)
               return ("Ngươi dư sức hạ %s dù nhắm mắt khoanh tay.")
                  :format(him(_1))
            end,
            _1 = function(_1)
               return ("Ngươi cá là mình có thể đánh bại %s khi nhắm mắt.")
                  :format(him(_1))
            end,
            _10 = function(_1)
               return ("Nếu %s là gã khổng lồ, ngươi còn chẳng bằng hạt bụi dưới chân kiến.")
                  :format(he(_1))
            end,
            _2 = function(_1)
               return ("%s là một đối thủ dễ xơi.")
                  :format(he(_1))
            end,
            _3 = "Chắc chắn ngươi sẽ thắng.",
            _4 = "Sẽ không phải trận chiến dễ dàng.",
            _5 = "Đối thủ trông khá mạnh.",
            _6 = function(_1)
               return ("%s mạnh gấp ít nhất hai lần ngươi.")
                  :format(he(_1))
            end,
            _7 = "Ngươi sẽ chết chắc nếu không có phép màu.",
            _8 = "Ngươi chắc chắn một trăm phần trăm sẽ bị giết.",
            _9 = function(_1)
               return ("%s có thể băm vằm ngươi dù nhắm tịt mắt.")
                  :format(he(_1))
            end
         },
         out_of_sight = "Vị trí này nằm ngoài tầm nhìn.",
         you_are_targeting = function(_1, _2)
            return ("Ngươi đang nhắm vào %s. (Khoảng cách %s)")
               :format(name(_1), _2)
         end
      },
      throw = {
         execute = function(_1, _2)
            return ("%s ném %s.")
               :format(name(_1), _2)
         end,
         hits = function(_1)
            return ("Nó trúng %s!")
               :format(name(_1))
         end,
         monster_ball = {
            cannot_be_captured = "Không thể thu phục sinh vật này.",
            capture = function(_1)
               return ("Ngươi đã thu phục %s.")
                  :format(name(_1))
            end,
            does_not_work = "Thứ này không có tác dụng ở khu vực này.",
            not_enough_power = "Sức mạnh của quả cầu chưa đủ để thu phục sinh vật này.",
            not_weak_enough = "Ngươi cần làm sinh vật này suy yếu hơn để thu phục."
         },
         shatters = "Nó rơi xuống đất và vỡ tan.",
         snow = {
            dialog = { "Này!", "Lần này ngươi xong đời rồi.", "*khúc khích*", "Hi hi hi!", "Ngươi sẽ phải trả giá.", "*cười nham hiểm*" },
            hits_snowman = function(_1)
               return ("Nó trúng vào %s và làm vỡ tan.")
                  :format(_1)
            end,
            melts = "Nó rơi xuống đất và tan chảy."
         },
         tomato = "*nát bét*"
      },
      time_stop = {
         begins = function(_1)
            return ("%s ngừng thời gian lại.")
               :format(name(_1))
         end,
         ends = "Thời gian bắt đầu trôi trở lại."
      },
      unlock = {
         do_not_have_lockpicks = "Ngươi không có dụng cụ phá khóa.",
         easy = "Dễ ợt.",
         fail = "Ngươi mở khóa thất bại.",
         lockpick_breaks = "Dụng cụ phá khóa của ngươi bị gãy.",
         succeed = "Ngươi đã mở khóa thành công.",
         too_difficult = "Ổ khóa này vượt quá kỹ năng của ngươi.",
         try_again = "Thử lại chứ?",
         use_lockpick = "Ngươi dùng dụng cụ phá khóa.",
         use_skeleton_key = "Ngươi cũng dùng cả chìa khóa vạn năng."
      },
      use_stairs = {
         blocked_by_barrier = "Lối đi bị chắn bởi một kết giới kỳ lạ.",
         cannot_during_debug = "Không thể thực hiện hành động này khi đang ở chế độ debug.",
         cannot_go = {
            down = "Không thể đi xuống được nữa.",
            up = "Không thể đi lên được nữa."
         },
         kotatsu = {
            prompt = "Thực sự chui vào Kotatsu?",
            use = "Trong này tối om!"
         },
         locked = "Cửa đã khóa. Có vẻ ngươi cần một chiếc chìa khóa đặc biệt để mở.",
         lost_balance = "Khôngggg! Ngươi trượt chân và lăn xuống!",
         no = {
            downstairs = "Ở đây không có cầu thang đi xuống.",
            upstairs = "Ở đây không có cầu thang đi lên."
         },
         prompt_give_up_game = "Ngươi có muốn bỏ cuộc trò chơi không?",
         prompt_give_up_quest = "Thực sự từ bỏ nhiệm vụ và đi tiếp?",
         unlock = {
            normal = "Ngươi mở khóa cánh cửa.",
            stones = "Những viên đá phép tỏa sáng dịu nhẹ khi ngươi tiến lại gần cánh cửa phong ấn."
         }
      },
      weather = {
         changes = "Thời tiết thay đổi.",
         ether_wind = {
            starts = "Gió Ether bắt đầu thổi. Ngươi cần tìm chỗ trú ẩn!",
            stops = "Gió Ether đã tan."
         },
         rain = {
            becomes_heavier = "Mưa nặng hạt hơn.",
            becomes_lighter = "Mưa ngớt dần.",
            draw_cloud = "Ngươi vẽ một đám mây mưa.",
            starts = "Trời bắt đầu mưa.",
            starts_heavy = "Bất ngờ, mưa trút xuống xối xả từ bầu trời.",
            stops = "Trời đã tạnh mưa."
         },
         snow = {
            starts = "Tuyết bắt đầu rơi.",
            stops = "Tuyết đã ngừng rơi."
         }
      },
      which_direction = {
         ask = "Hướng nào?",
         cannot_see_location = "Không thể nhìn thấy vị trí đó.",
         default = "Hướng nào? ",
         door = "Ngươi muốn đóng cánh cửa nào? ",
         out_of_range = "Nằm ngoài tầm rồi.",
         spell = "Ngươi muốn niệm phép theo hướng nào? ",
         wand = "Ngươi muốn bắn gậy phép theo hướng nào? "
      },
      zap = {
         execute = function(_1)
            return ("Ngươi bắn %s.")
               :format(_1)
         end,
         fail = function(_1)
            return ("%s sử dụng sức mạnh của cây gậy thất bại.")
               :format(name(_1))
         end
      }
   }
}
