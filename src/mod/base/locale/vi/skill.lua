return {
   skill = {
      gained = function(_1)
         return ("Ngươi đã học được kỹ năng mới: %s.")
            :format(_1)
      end,

      default = {
         on_decrease = function(_1, _2)
            return ("Kỹ năng %s của %s bị suy giảm.")
               :format(_2, name(_1))
         end,
         on_increase = function(_1, _2)
            return ("Kỹ năng %s của %s được nâng cao.")
               :format(_2, name(_1))
         end
      },

      _ = {
         elona = {
            stat_strength = {
               name = "Sức mạnh",
               short_name = " STR",

               on_decrease = function(_1)
                  return ("Cơ bắp của %s mềm nhũn ra.")
                     :format(name(_1))
               end,
               on_increase = function(_1)
                  return ("Cơ bắp của %s trở nên rắn chắc hơn.")
                     :format(name(_1))
               end
            },
            stat_constitution = {
               name = "Thể lực",
               short_name = " CON",

               on_decrease = function(_1)
                  return ("%s mất dần sự kiên nhẫn.")
                     :format(name(_1))
               end,
               on_increase = function(_1)
                  return ("%s bắt đầu thấy hứng thú khi bị đánh mạnh.")
                     :format(name(_1))
               end
            },
            stat_dexterity = {
               name = "Khéo léo",
               short_name = " DEX",

               on_decrease = function(_1)
                  return ("%s trở nên vụng về.")
                     :format(name(_1))
               end,
               on_increase = function(_1)
                  return ("%s trở nên khéo léo hơn.")
                     :format(name(_1))
               end
            },
            stat_perception = {
               name = "Nhạy bén",
               short_name = " PER",

               on_decrease = function(_1)
                  return ("%s dần mất cảm nhận với thế giới xung quanh.")
                     :format(name(_1))
               end,
               on_increase = function(_1)
                  return ("%s cảm nhận thế giới xung quanh nhạy bén hơn.")
                     :format(name(_1))
               end
            },
            stat_learning = {
               name = "Học thức",
               short_name = " LER",

               on_decrease = function(_1)
                  return ("%s mất đi tính hiếu kỳ.")
                     :format(name(_1))
               end,
               on_increase = function(_1)
                  return ("%s cảm thấy ham học hỏi hơn.")
                     :format(name(_1))
               end
            },
            stat_will = {
               name = "Ý chí",
               short_name = " WIL",

               on_decrease = function(_1)
                  return ("Ý chí của %s yếu đi.")
                     :format(name(_1))
               end,
               on_increase = function(_1)
                  return ("Ý chí của %s trở nên sắt đá.")
                     :format(name(_1))
               end
            },
            stat_magic = {
               name = "Ma thuật",
               short_name = " MAG",

               on_decrease = function(_1)
                  return ("Ma lực của %s suy yếu.")
                     :format(name(_1))
               end,
               on_increase = function(_1)
                  return ("Ma lực của %s mạnh mẽ hơn.")
                     :format(name(_1))
               end
            },
            stat_charisma = {
               name = "Quyến rũ",
               short_name = " CHR",

               on_decrease = function(_1)
                  return ("%s bắt đầu né tránh ánh nhìn của mọi người.")
                     :format(name(_1))
               end,
               on_increase = function(_1)
                  return ("%s thích thú khoe dáng vẻ %s.")
                     :format(name(_1), his(_1))
               end
            },
            stat_speed = {
               name = "Tốc độ",

               on_decrease = function(_1)
                  return ("Tốc độ của %s giảm xuống.")
                     :format(name(_1))
               end,
               on_increase = function(_1)
                  return ("Tốc độ của %s tăng lên.")
                     :format(name(_1))
               end
            },
            stat_luck = {
               name = "Vận may",

               on_decrease = function(_1)
                  return ("%s trở nên xui xẻo.")
                     :format(name(_1))
               end,
               on_increase = function(_1)
                  return ("%s trở nên may mắn hơn.")
                     :format(name(_1))
               end
            },
            stat_life = {
               name = "Sinh lực",

               on_decrease = function(_1)
                  return ("Sinh lực của %s giảm xuống.")
                     :format(name(_1))
               end,
               on_increase = function(_1)
                  return ("Sinh lực của %s tăng lên.")
                     :format(name(_1))
               end
            },
            stat_mana = {
               name = "Ma lực",

               on_decrease = function(_1)
                  return ("Ma lực tối đa của %s giảm xuống.")
                     :format(name(_1))
               end,
               on_increase = function(_1)
                  return ("Ma lực tối đa của %s tăng lên.")
                     :format(name(_1))
               end
            },

            action_absorb_magic = {
               description = "Hồi MP",
               name = "Hấp thụ Ma lực"
            },
            spell_acid_ground = {
               description = "Tạo vũng axit",
               name = "Nền Axit"
            },
            alchemy = {
               description = "Cho phép ngươi thực hiện thuật giả kim.",
               name = "Giả kim"
            },
            anatomy = {
               description = "Tăng cơ hội thu được xác sinh vật.",
               name = "Giải phẫu"
            },
            axe = {
               description = "Thể hiện kỹ năng dùng rìu của ngươi.",
               name = "Rìu"
            },
            blunt = {
               description = "Thể hiện kỹ năng dùng vũ khí cùn của ngươi.",
               name = "Chùy"
            },
            buff_boost = {
               name = "Cường hóa"
            },
            bow = {
               description = "Thể hiện kỹ năng dùng cung của ngươi.",
               name = "Cung"
            },
            carpentry = {
               description = "Kỹ năng đốn gỗ và chế tác đồ mộc.",
               name = "Nghề mộc"
            },
            casting = {
               description = "Giảm tỉ lệ niệm phép thất bại.",
               name = "Niệm phép"
            },
            action_change = {
               description = "Biến đổi mục tiêu",
               name = "Biến đổi"
            },
            spell_chaos_ball = {
               description = "Vùng (Hỗn mang)",
               name = "Cầu Hỗn mang"
            },
            action_chaos_breath = {
               description = "Hơi thở (Hỗn mang)",
               name = "Hơi thở Hỗn mang"
            },
            spell_chaos_eye = {
               description = "Mục tiêu (Hỗn mang)",
               name = "Mắt Hỗn mang"
            },
            action_cheer = {
               description = "Cường hóa đồng hành",
               name = "Cổ vũ"
            },
            action_cold_breath = {
               description = "Hơi thở (Băng)",
               name = "Hơi thở Băng"
            },
            buff_contingency = {
               name = "Ứng biến"
            },
            control_magic = {
               description = "Ngăn phép thuật của ngươi đánh trúng đồng hành.",
               name = "Kiểm soát Ma thuật"
            },
            cooking = {
               description = "Nâng cao tay nghề nấu nướng của ngươi.",
               name = "Nấu ăn"
            },
            crossbow = {
               description = "Thể hiện kỹ năng dùng nỏ của ngươi.",
               name = "Nỏ"
            },
            spell_crystal_spear = {
               description = "Mục tiêu (Ma thuật)",
               name = "Ngọn giáo Pha lê"
            },
            spell_cure_of_eris = {
               description = "Tự hồi phục",
               name = "Phép chữa của Eris"
            },
            spell_cure_of_jure = {
               description = "Tự hồi phục",
               name = "Phép chữa của Jure"
            },
            action_curse = {
               description = "Nguyền mục tiêu",
               name = "Nguyền rủa"
            },
            spell_dark_eye = {
               description = "Mục tiêu (Bóng tối)",
               name = "Mắt Bóng tối"
            },
            spell_darkness_bolt = {
               description = "Tia (Bóng tối)",
               name = "Tia Bóng tối"
            },
            action_darkness_breath = {
               description = "Hơi thở (Bóng tối)",
               name = "Hơi thở Bóng tối"
            },
            buff_death_word = {
               name = "Lời nguyền Chết"
            },
            action_decapitation = {
               description = "Kết liễu mục tiêu",
               name = "Trảm thủ"
            },
            detection = {
               description = "Dùng để dò tìm vị trí ẩn giấu và cạm bẫy.",
               name = "Dò tìm"
            },
            action_dimensional_move = {
               description = "Dịch chuyển bản thân",
               name = "Bước nhảy Không gian"
            },
            disarm_trap = {
               description = "Cho phép ngươi gỡ các loại bẫy khó hơn.",
               name = "Gỡ bẫy"
            },
            action_distant_attack_4 = {
               name = "Đánh xa"
            },
            action_distant_attack_7 = {
               name = "Đánh xa"
            },
            buff_divine_wisdom = {
               name = "Trí tuệ Thần linh"
            },
            spell_dominate = {
               description = "Thu phục mục tiêu",
               name = "Chế ngự"
            },
            spell_door_creation = {
               description = "Tạo cửa",
               name = "Tạo Cửa"
            },
            action_drain_blood = {
               description = "Hút HP",
               name = "Hút máu"
            },
            action_draw_charge = {
               description = "Rút năng lượng",
               name = "Rút Sức mạnh"
            },
            action_draw_shadow = {
               description = "Kéo mục tiêu",
               name = "Kéo Bóng"
            },
            action_drop_mine = {
               description = "Đặt mìn",
               name = "Đặt Mìn"
            },
            dual_wield = {
               description = "Dùng khi cầm hai vũ khí cùng lúc.",
               name = "Song vũ khí"
            },
            buff_element_scar = {
               name = "Vết thương Nguyên tố"
            },
            buff_elemental_shield = {
               name = "Khiên Nguyên tố"
            },
            action_ether_ground = {
               description = "Tạo vùng Ether",
               name = "Nền Ether"
            },
            evasion = {
               description = "Tăng khả năng né đòn tấn công của kẻ địch.",
               name = "Né tránh"
            },
            action_eye_of_dimness = {
               description = "Làm mờ mắt mục tiêu",
               name = "Mắt U ám"
            },
            action_eye_of_ether = {
               description = "Nhiễm Ether mục tiêu",
               name = "Mắt Ether"
            },
            action_eye_of_insanity = {
               description = "Làm điên loạn mục tiêu",
               name = "Mắt Điên loạn"
            },
            action_eye_of_mana = {
               description = "Gây sát thương MP",
               name = "Mắt Ma lực"
            },
            eye_of_mind = {
               description = "Tăng tỉ lệ tung đòn chí mạng.",
               name = "Tâm nhãn"
            },
            action_eye_of_mutation = {
               description = "Đột biến mục tiêu",
               name = "Mắt Đột biến"
            },
            faith = {
               description = "Giúp ngươi gần gũi với thần linh hơn.",
               enchantment_description = "khiến ngươi thêm sùng đạo.",
               name = "Đức tin"
            },
            action_fill_charge = {
               description = "Nạp lại năng lượng",
               name = "Nạp Sức mạnh"
            },
            spell_fire_ball = {
               description = "Vùng (Lửa)",
               name = "Cầu Lửa"
            },
            spell_fire_bolt = {
               description = "Tia (Lửa)",
               name = "Tia Lửa"
            },
            action_fire_breath = {
               description = "Hơi thở (Lửa)",
               name = "Hơi thở Lửa"
            },
            spell_fire_wall = {
               description = "Tạo tường lửa",
               name = "Tường Lửa"
            },
            firearm = {
               description = "Thể hiện kỹ năng dùng súng của ngươi.",
               name = "Súng ống"
            },
            fishing = {
               description = "Thể hiện kỹ năng câu cá của ngươi.",
               enchantment_description = "giúp ngươi câu cá giỏi hơn.",
               name = "Câu cá"
            },
            spell_four_dimensional_pocket = {
               description = "Triệu hồi Túi 4 chiều",
               name = "Túi 4 Chiều"
            },
            gardening = {
               description = "Kỹ năng gieo hạt và thu hoạch cây trồng.",
               name = "Làm vườn"
            },
            gene_engineer = {
               description = "Cho phép ngươi điều khiển gen.",
               name = "Kỹ nghệ Gen"
            },
            spell_gravity = {
               description = "Tạo trọng lực",
               name = "Trọng lực"
            },
            greater_evasion = {
               description = "Giúp ngươi né được các đòn đánh thiếu chính xác.",
               name = "Siêu né tránh"
            },
            action_grenade = {
               description = "Vùng (Âm thanh)",
               name = "Lựu đạn"
            },
            action_harvest_mana = {
               description = "Hồi phục MP",
               name = "Thu hoạch Ma lực"
            },
            spell_heal_critical = {
               description = "Tự hồi phục",
               name = "Đại Hồi phục"
            },
            spell_heal_light = {
               description = "Tự hồi phục",
               name = "Tiểu Hồi phục"
            },
            healing = {
               description = "Hồi phục vết thương theo thời gian.",
               name = "Hồi phục"
            },
            spell_healing_rain = {
               description = "Hồi máu vùng",
               name = "Mưa Hồi phục"
            },
            spell_healing_touch = {
               description = "Hồi máu mục tiêu",
               name = "Chạm Hồi phục"
            },
            heavy_armor = {
               description = "Kỹ năng hành động hiệu quả khi mặc giáp nặng.",
               name = "Giáp nặng"
            },
            buff_hero = {
               name = "Anh hùng"
            },
            spell_holy_light = {
               description = "Gỡ một lời nguyền",
               name = "Ánh sáng Thánh"
            },
            buff_holy_shield = {
               name = "Khiên Thánh"
            },
            buff_holy_veil = {
               name = "Màn chắn Thánh"
            },
            spell_ice_ball = {
               description = "Vùng (Băng)",
               name = "Cầu Băng"
            },
            spell_ice_bolt = {
               description = "Tia (Băng)",
               name = "Tia Băng"
            },
            spell_identify = {
               description = "Giám định một vật phẩm",
               name = "Giám định"
            },
            buff_incognito = {
               name = "Cải trang"
            },
            action_insult = {
               description = "Lăng mạ mục tiêu",
               name = "Lăng mạ"
            },
            investing = {
               description = "Giảm số tiền cần để đầu tư vào cửa hàng.",
               name = "Đầu tư"
            },
            jeweler = {
               description = "Kỹ năng chế tác đá quý và trang sức.",
               name = "Kim hoàn"
            },
            light_armor = {
               description = "Kỹ năng hành động hiệu quả khi mặc giáp nhẹ.",
               name = "Giáp nhẹ"
            },
            spell_lightning_bolt = {
               description = "Tia (Sét)",
               name = "Tia Sét"
            },
            action_lightning_breath = {
               description = "Hơi thở (Sét)",
               name = "Hơi thở Sét"
            },
            literacy = {
               description = "Cho phép ngươi đọc các cuốn sách khó.",
               enchantment_description = "giúp ngươi đọc thông viết thạo.",
               name = "Học vấn"
            },
            lock_picking = {
               description = "Cho phép ngươi mở những ổ khóa phức tạp hơn.",
               name = "Mở khóa"
            },
            long_sword = {
               description = "Thể hiện kỹ năng dùng trường kiếm của ngươi.",
               name = "Trường kiếm"
            },
            buff_lulwys_trick = {
               name = "Mẹo của Lulwy"
            },
            magic_capacity = {
               description = "Giảm sát thương phản hồi khi niệm phép quá tải.",
               name = "Dung lượng Ma lực"
            },
            spell_magic_dart = {
               description = "Mục tiêu (Ma thuật)",
               name = "Phi tiêu Ma thuật"
            },
            magic_device = {
               description = "Tăng hiệu quả khi sử dụng ma cụ.",
               name = "Ma cụ"
            },
            spell_magic_map = {
               description = "Hiện bản đồ xung quanh",
               name = "Bản đồ Ma thuật"
            },
            spell_magic_storm = {
               description = "Vùng (Ma thuật)",
               name = "Bão Ma thuật"
            },
            action_manis_disassembly = {
               description = "Gần như giết mục tiêu",
               name = "Giải thể của Mani"
            },
            marksman = {
               description = "Tăng sát thương bắn tầm xa.",
               name = "Xạ thủ"
            },
            martial_arts = {
               description = "Thể hiện kỹ năng chiến đấu tay không.",
               name = "Võ thuật"
            },
            meditation = {
               description = "Hồi phục điểm ma lực theo thời gian.",
               enchantment_description = "cường hóa khả năng thiền định.",
               name = "Thiền định"
            },
            medium_armor = {
               description = "Kỹ năng hành động hiệu quả khi mặc giáp trung.",
               name = "Giáp trung"
            },
            memorization = {
               description = "Giúp ngươi tích trữ thêm lượt dùng phép.",
               enchantment_description = "tăng cường trí nhớ của ngươi.",
               name = "Ghi nhớ"
            },
            spell_meteor = {
               description = "Đòn hủy diệt diện rộng",
               name = "Thiên thạch"
            },
            action_mewmewmew = {
               description = "?",
               name = "Meomeomeo!"
            },
            spell_mind_bolt = {
               description = "Tia (Tâm linh)",
               name = "Tia Tâm linh"
            },
            action_mind_breath = {
               description = "Hơi thở (Tâm linh)",
               name = "Hơi thở Tâm linh"
            },
            mining = {
               description = "Thể hiện tay nghề đào mỏ của ngươi.",
               name = "Đào mỏ"
            },
            action_mirror = {
               description = "Soi thấu bản thân",
               name = "Gương soi"
            },
            spell_mist_of_darkness = {
               description = "Tạo sương mù",
               name = "Sương mù Bóng tối"
            },
            buff_mist_of_frailness = {
               name = "Sương mù Suy yếu"
            },
            buff_mist_of_silence = {
               name = "Sương mù Câm lặng"
            },
            spell_mutation = {
               description = "Tự đột biến",
               name = "Đột biến"
            },
            negotiation = {
               description = "Thuyết phục người khác cho ngươi giá hời hơn.",
               name = "Đàm phán"
            },
            spell_nerve_arrow = {
               description = "Mục tiêu (Thần kinh)",
               name = "Tên Thần kinh"
            },
            action_nerve_breath = {
               description = "Hơi thở (Thần kinh)",
               name = "Hơi thở Thần kinh"
            },
            spell_nether_arrow = {
               description = "Mục tiêu (Âm ty)",
               name = "Tên Âm ty"
            },
            action_nether_breath = {
               description = "Hơi thở (Âm ty)",
               name = "Hơi thở Âm ty"
            },
            buff_nightmare = {
               name = "Ác mộng"
            },
            spell_oracle = {
               description = "Tiết lộ cổ vật",
               name = "Lời sấm"
            },
            performer = {
               description = "Thể hiện tài nghệ biểu diễn của ngươi.",
               name = "Biểu diễn"
            },
            pickpocket = {
               description = "Thể hiện ngón nghề trộm cắp của ngươi.",
               name = "Móc túi"
            },
            action_poison_breath = {
               description = "Hơi thở (Độc)",
               name = "Hơi thở Độc"
            },
            polearm = {
               description = "Thể hiện kỹ năng dùng thương giáo của ngươi.",
               name = "Thương giáo"
            },
            action_power_breath = {
               description = "Hơi thở",
               name = "Hơi thở Mạnh mẽ"
            },
            action_prayer_of_jure = {
               description = "Tự hồi HP",
               name = "Lời cầu của Jure"
            },
            action_pregnant = {
               description = "Làm mục tiêu mang thai",
               name = "Cấy thai"
            },
            buff_punishment = {
               name = "Trừng phạt"
            },
            spell_raging_roar = {
               description = "Vùng (Âm thanh)",
               name = "Tiếng gầm Dữ dội"
            },
            action_rain_of_sanity = {
               description = "Chữa điên loạn vùng",
               name = "Cơn mưa Tỉnh táo"
            },
            buff_regeneration = {
               name = "Tái tạo"
            },
            spell_restore_body = {
               description = "Hồi phục thể chất",
               name = "Hồi phục Thể chất"
            },
            spell_restore_spirit = {
               description = "Hồi phục tinh thần",
               name = "Hồi phục Tinh thần"
            },
            spell_resurrection = {
               description = "Hồi sinh người chết",
               name = "Hồi sinh"
            },
            spell_return = {
               description = "Trở về",
               name = "Hồi quy"
            },
            riding = {
               description = "Cho phép ngươi cưỡi sinh vật.",
               name = "Cưỡi thú"
            },
            action_scavenge = {
               description = "Trộm thức ăn",
               name = "Kiếm ăn"
            },
            scythe = {
               description = "Thể hiện kỹ năng dùng lưỡi hái của ngươi.",
               name = "Lưỡi hái"
            },
            spell_sense_object = {
               description = "Hiện vật phẩm quanh đây",
               name = "Cảm nhận Vật thể"
            },
            sense_quality = {
               description = "Giúp ngươi cảm nhận phẩm chất của đồ vật.",
               name = "Cảm nhận Phẩm chất"
            },
            action_shadow_step = {
               description = "Dịch chuyển tới mục tiêu",
               name = "Bước Ảnh"
            },
            shield = {
               description = "Tăng hiệu quả khi sử dụng khiên.",
               name = "Khiên"
            },
            short_sword = {
               description = "Thể hiện kỹ năng dùng đoản kiếm của ngươi.",
               name = "Đoản kiếm"
            },
            spell_short_teleport = {
               description = "Dịch chuyển bản thân",
               name = "Dịch chuyển Gần"
            },
            buff_slow = {
               name = "Làm chậm"
            },
            action_sound_breath = {
               description = "Hơi thở (Âm thanh)",
               name = "Hơi thở Âm thanh"
            },
            buff_speed = {
               name = "Tăng tốc"
            },
            stave = {
               description = "Thể hiện kỹ năng dùng trượng của ngươi.",
               name = "Trượng"
            },
            stealth = {
               description = "Giúp ngươi di chuyển lặng lẽ.",
               name = "Ẩn mình"
            },
            action_suicide_attack = {
               description = "Tự sát",
               name = "Đòn Tự sát"
            },
            action_summon_cats = {
               description = "Triệu hồi mèo",
               name = "Triệu hồi Mèo"
            },
            action_summon_fire = {
               description = "Triệu hồi quái vật lửa",
               name = "Triệu hồi Lửa"
            },
            spell_summon_monsters = {
               description = "Triệu hồi quái thù địch",
               name = "Triệu hồi Quái vật"
            },
            action_summon_pawn = {
               description = "Triệu hồi quân cờ",
               name = "Triệu hồi Quân tốt"
            },
            action_summon_sister = {
               description = "Triệu hồi em gái",
               name = "Triệu hồi Em gái"
            },
            spell_summon_wild = {
               description = "Triệu hồi thú hoang",
               name = "Triệu hồi Hoang dã"
            },
            action_summon_yeek = {
               description = "Triệu hồi Yeek",
               name = "Triệu hồi Yeek"
            },
            action_suspicious_hand = {
               description = "Trộm từ mục tiêu",
               name = "Bàn tay Khả nghi"
            },
            action_swarm = {
               description = "Đánh vòng tròn",
               name = "Bầy đàn"
            },
            tactics = {
               description = "Tăng sát thương cận chiến.",
               name = "Chiến thuật"
            },
            tailoring = {
               description = "Kỹ năng may vá nguyên liệu và chế tạo trang phục.",
               enchantment_description = "giúp ngươi may vá khéo hơn.",
               name = "May vá"
            },
            spell_teleport = {
               description = "Dịch chuyển bản thân",
               name = "Dịch chuyển"
            },
            spell_teleport_other = {
               description = "Dịch chuyển mục tiêu",
               name = "Dịch chuyển Kẻ khác"
            },
            throwing = {
               description = "Thể hiện kỹ năng ném vật thể của ngươi.",
               name = "Ném"
            },
            action_touch_of_fear = {
               description = "Làm mục tiêu khiếp sợ",
               name = "Cái chạm Kinh hoàng"
            },
            action_touch_of_hunger = {
               description = "Làm mục tiêu đói lả",
               name = "Cái chạm Đói khát"
            },
            action_touch_of_nerve = {
               description = "Làm tê liệt mục tiêu",
               name = "Cái chạm Tê liệt"
            },
            action_touch_of_poison = {
               description = "Đầu độc mục tiêu",
               name = "Cái chạm Độc tố"
            },
            action_touch_of_sleep = {
               description = "Ru ngủ mục tiêu",
               name = "Cái chạm Mê ngủ"
            },
            action_touch_of_weakness = {
               description = "Làm suy yếu mục tiêu",
               name = "Cái chạm Suy nhược"
            },
            traveling = {
               description = "Giúp ngươi nhận thêm EXP khi du hành.",
               name = "Du hành"
            },
            two_hand = {
               description = "Dùng khi cầm một vũ khí bằng hai tay.",
               name = "Hai tay"
            },
            spell_uncurse = {
               description = "Giải nguyền vật phẩm",
               name = "Giải nguyền"
            },
            action_vanish = {
               description = "Tự tẩu thoát.",
               name = "Biến mất"
            },
            spell_vanquish_hex = {
               description = "Xóa mọi lời nguyền",
               name = "Diệt Nguyền"
            },
            spell_wall_creation = {
               description = "Tạo tường",
               name = "Tạo Tường"
            },
            spell_web = {
               description = "Tạo mạng nhện",
               name = "Tơ nhện"
            },
            weight_lifting = {
               description = "Cho phép ngươi mang vác nhiều đồ hơn.",
               name = "Cử tạ"
            },
            spell_wish = {
               description = "Điều ước",
               name = "Ước nguyện"
            },
            spell_wizards_harvest = {
               description = "Thu hoạch ngẫu nhiên",
               name = "Mùa màng Pháp sư"
            }
         },
      }
   }
}
