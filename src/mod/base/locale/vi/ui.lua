return {
   ui = {
      auto_turn = "TỰ ĐỘNG",
      zoom_level = function(_1)
         return ("Thu phóng: %d%%"):format(_1)
      end,
      adventurers = {
         fame_lv = "Danh vọng(LV)",
         hospital = "Bệnh viện",
         location = "Vị trí",
         name_and_rank = "Tên và Hạng",
         rank_counter = function(_1) return ("Hạng %s"):format(_1) end,
         title = "Xếp hạng Nhà thám hiểm",
         unknown = "Không rõ"
      },
      alias = {
         hint = {
            action = {
               lock_alias = "Khóa danh hiệu",
               reroll = "Đổi ngẫu nhiên",
            }
         },
         list = "Danh sách danh hiệu",
         locked = "Đã khóa",
         title = "Chọn Danh hiệu"
      },
      ally_list = {
         alive = "(Sống)",
         call = {
            prompt = "Gọi ai?",
            title = "Danh sách đồng hành",
            waiting = "(Đang chờ)"
         },
         dead = "(Chết)",
         gene_engineer = {
            body_skill = "Cơ thể/Kỹ năng",
            none = "Không có",
            prompt = "Ai là đối tượng?",
            skill_too_low = "Kỹ năng Kỹ nghệ Gen chưa đủ cao.",
            title = "Danh sách đồng hành"
         },
         name = "Tên",
         pet_arena = {
            ["in"] = "Tham chiến",
            is_dead = function(_1)
               return ("%s đã chết.")
                  :format(he(_1))
            end,
            need_at_least_one = "Cần ít nhất 1 đồng hành để bắt đầu trận đấu.",
            prompt = "Thí sinh",
            title = "Danh sách đồng hành",
            too_many = "Quá nhiều thí sinh."
         },
         proceed = "Tiến hành",
         ranch = {
            breed_power = "Sức sinh sản",
            prompt = "Ai sẽ trông coi trang trại?",
            title = "Danh sách đồng hành"
         },
         sell = {
            prompt = "Bán ai?",
            title = "Danh sách đồng hành",
            value = "Giá trị"
         },
         shop = {
            chr_negotiation = "Quyến rũ/Đàm phán",
            prompt = "Ai sẽ làm chủ tiệm?",
            title = "Danh sách đồng hành"
         },
         status = "Trạng thái",
         stayer = {
            prompt = "Ai sẽ ở lại nhà?",
            title = "Danh sách đồng hành"
         },
         title = "Danh sách đồng hành",
         waiting = "Đang chờ"
      },
      analysis = {
         result = "Kết quả phân tích",
         title = "Tự phân tích"
      },
      appearance = {
         basic = {
            body = "Cơ thể  ",
            category = "Loại",
            cloth = "Áo      ",
            custom = "Tùy biến",
            done = "Xong    ",
            hair = "Tóc     ",
            hair_color = "Màu tóc ",
            pants = "Quần    ",
            portrait = "Chân dung",
            riding = "Cưỡi    ",
            set_detail = "Chi tiết",
            sub_hair = "Tóc phụ ",
            title = "Ngoại hình"
         },
         detail = {
            body_color = "Màu da  ",
            cloth_color = "Màu áo  ",
            etc_1 = "Khác 1  ",
            etc_2 = "Khác 2  ",
            etc_3 = "Khác 3  ",
            eyes = "Mắt     ",
            pants_color = "Màu quần",
            set_basic = "Cơ bản"
         },
         equipment = {
            belt = "Đai     ",
            chest = "Ngực    ",
            done = "Xong    ",
            glove = "Găng tay",
            leg = "Chân    ",
            mantle = "Áo choàng",
            part = "Bộ phận",
            title = "Bộ phận cần ẩn"
         },
      },
      article = function(_1)
         return ("[%s]")
            :format(_1)
      end,
      assign_shortcut = function(_1)
         return ("Đã gán phím tắt cho nút {%s}.")
            :format(_1)
      end,
      autodig = {
         disabled = "Đã tắt tự động đào.",
         enabled = "Đã bật tự động đào.",
         mode = "Tự đào"
      },
      autopick = {
         destroyed = function(_1)
            return ("%s đã bị phá hủy.")
               :format(name(_1))
         end,
         do_you_really_destroy = function(_1)
            return ("Phá hủy %s?")
               :format(name(_1))
         end,
         do_you_really_open = function(_1)
            return ("Mở %s?")
               :format(name(_1))
         end,
         do_you_really_pick_up = function(_1)
            return ("Nhặt %s?")
               :format(name(_1))
         end
      },
      board = {
         difficulty = "$",
         difficulty_counter = function(_1)
            return ("$ x %s")
               :format(_1)
         end,
         do_you_meet = "Ngươi có muốn gặp người ủy thác không?",
         no_new_notices = "Có vẻ không có thông báo mới nào.",
         title = "Bảng thông báo"
      },
      body_part = {
         _0 = "",
         _1 = "Đầu",
         _10 = "Tầm xa",
         _11 = "Đạn",
         _2 = "Cổ",
         _3 = "Lưng",
         _4 = "Thân",
         _5 = "Tay",
         _6 = "Nhẫn",
         _7 = "Cánh tay",
         _8 = "Eo",
         _9 = "Chân"
      },
      bye = "Tạm biệt.",
      cast_style = {
         default = " niệm phép thuật.",
         spider = " phun tơ nhện.",
         spill = " rỉ dịch cơ thể.",
         tentacle = " vươn xúc tu ra.",
         gaze = " nhìn chằm chằm.",
         spore = " phát tán bào tử.",
         machine = " rung lên bần bật."
      },
      chara_sheet = {
         attribute = {
            fame = "D.Vọng",
            karma = "Nghiệp",
            life = "Sinh",
            mana = "Ma lực",
            melee = "Cận chiến",
            sanity = "T.Thần",
            shoot = "Xạ kích",
            speed = "Tốc độ"
         },
         attributes = "Thuộc tính - Tiềm năng",
         blessing_and_hex = "Bùa & Nguyền",
         buff = {
            duration = function(_1)
               return ("(%s) ")
                  :format(_1)
            end,
            hint = "Gợi ý:",
            is_not_currently = "Nhân vật này hiện không có bùa lợi hay lời nguyền nào."
         },
         category = {
            resistance = "Kháng",
            skill = "Kỹ năng",
            weapon_proficiency = "Thông thạo vũ khí"
         },
         combat_rolls = "Chỉ số chiến đấu",
         damage = {
            dist = "Xa",
            evade = "Né",
            hit = "Trúng",
            melee = "Gần",
            protect = "Giáp",
            unarmed = "Quyền"
         },
         exp = {
            exp = "EXP",
            god = "Thần",
            guild = "Hội",
            level = "Cấp",
            next_level = "Cấp kế"
         },
         extra_info = "Thông tin thêm",
         hint = {
            action = {
               blessing_and_hex = "Thông tin Bùa/Nguyền",
               final_confirmation = "Xác nhận",
               hint = "Gợi ý",
               learn_skill = "Học kỹ năng",
               spend_bonus = "Dùng điểm thưởng",
               track_skill = "Theo dõi kỹ năng",
               train_skill = "Luyện kỹ năng"
            }
         },
         history = "Hành trình",
         personal = {
            age = "Tuổi",
            age_counter = function(_1) return ("%s"):format(_1) end,
            aka = "B.Danh",
            class = "Nghề",
            height = "Cao",
            name = "Tên",
            race = "Tộc",
            sex = "Giới",
            weight = "Nặng"
         },
         potential = {
            superb = "Tuyệt",
            great = "Cao",
            good = "Khá",
            bad = "Kém",
            hopeless = "Tệ"
         },
         skill = {
            detail = "Chi tiết",
            level = "Cấp(Tiềm năng)",
            name = "Tên",
            resist = function(_1)
               return ("Kháng %s")
                  :format(_1)
            end
         },
         time = {
            days = "Ngày",
            days_counter = function(_1)
               return ("%s ngày")
                  :format(_1)
            end,
            kills = "Diệt",
            time = "Giờ",
            turn_counter = function(_1)
               return ("%s lượt")
                  :format(_1)
            end,
            turns = "Lượt"
         },
         title = {
            default = "Hồ sơ Nhân vật",
            learning = "Học Kỹ năng",
            training = "Luyện Kỹ năng"
         },
         train_which_skill = "Luyện kỹ năng nào?",
         weight = {
            cargo_limit = "GH.Hàng",
            cargo_weight = "N.Hàng",
            deepest_level = "T.Sâu",
            equip_weight = "N.Đồ",
            level_counter = function(_1)
               return ("Tầng %s")
                  :format(_1)
            end
         },
         you_can_spend_bonus = function(_1)
            return ("Ngươi có thể dùng %s điểm thưởng.")
               :format(_1)
         end
      },
      chat = {
         key_hint = "Bấm phím bất kỳ để đóng"
      },
      time_warn_message = {
         _1 = "Larnneire cổ vũ: \"Cố lên nhé!\"",
         _2 = "Lomias cười nhếch mép: \"Chiến đi nào.\"",
         _3 = "Kumiromi lo lắng: \"Cậu... ổn chứ..?\"",
         _4 = "Lulwy khẩy mũi: \"Cứng cỏi hơn ta tưởng đấy, mèo con.\"",
         _5 = "Larnneire kêu lên: \"Đừng... trước khi quá muộn...\"",
         _6 = "Lomias cười khẩy: \"Thậm chí còn chưa thực sự bắt đầu đâu... đúng không?\"",
         _7 = "Lulwy cảnh báo: \"Nghỉ chút đi, mèo con. Ngươi mà gục thì vô dụng với ta lắm.\"",
         _8 = "Lulwy bật cười: \"Xem ra khuyên cũng vô ích. Thôi được, muốn làm gì tùy ngươi.\"",
         _12 = "Opatos cười vang: \"Muwahahahahahaha!\"",
         _24 = "Ehekatl ôm chầm lấy ngươi: \"Đừng chết nhé! Hứa với ta đừng chết đấy!\"",
      },
      curse_state = {
         blessed = "được ban phước",
         cursed = "bị nguyền",
         doomed = "hủy diệt"
      },
      date = function(_1, _2, _3)
         return ("%s %s/%s")
            :format(_1, _3, _2)
      end,
      date_hour = function(_1)
         return ("%sg")
            :format(_1)
      end,
      economy = {
         basic_tax = "Thuế cơ bản",
         excise_tax = "Thuế tiêu thụ",
         finance = "Tài chính thị trấn",
         finance_detail = "Chi tiết tài chính",
         information = "Thông tin thị trấn",
         population = "Dân số",
         population_detail = "Chi tiết dân số"
      },
      equip = {
         acidproof = "Ch.Axit",
         ailment = {
            _0 = "Mù",
            _1 = "Tê",
            _2 = "Loạn",
            _3 = "Sợ",
            _4 = "Ngủ",
            _5 = "Độc"
         },
         cannot_be_taken_off = function(_1)
            return ("Không thể tháo %s ra được.")
               :format(itemname(_1))
         end,
         category_name = "Loại/Tên",
         damage_bonus = "Sát thương+",
         equip_weight = "Nặng trang bị",
         fireproof = "Ch.Lửa",
         hit_bonus = "Chính xác+",
         main_hand = "Tay*",
         maintenance = {
            _0 = "SM",
            _1 = "TL",
            _2 = "KL",
            _3 = "NB",
            _4 = "HT",
            _5 = "YC",
            _6 = "MT",
            _7 = "QR",
            _8 = "TĐ",
            _9 = "VM"
         },
         title = "Trang bị",
         weight = "Nặng",
         you_unequip = function(_1)
            return ("Ngươi tháo %s.")
               :format(itemname(_1))
         end
      },
      exhelp = {
         title = "- Cẩm nang du hành của Norne -"
      },
      furniture = {
         _0 = "",
         _1 = "ngớ ngẩn",
         _2 = "tệ hại",
         _3 = "ngầu",
         _4 = "được quý bà ưa chuộng",
         _5 = "mê hoặc",
         _6 = "điên rồ",
         _7 = "tráng lệ",
         _8 = "hoàng gia",
         _9 = "tuyệt tác",
         _10 = "thiên giới",
         _11 = "thần thánh"
      },
      gold = " vàng",
      home = {
         elona = {
            cave = "hang động",
            shack = "túp lều",
            cozy_house = "nhà ấm cúng",
            estate = "dinh thự",
            cyber_house = "nhà công nghệ",
            small_castle = "lâu đài nhỏ"
         }
      },
      impression = {
         _0 = "Kẻ thù",
         _1 = "Căm ghét",
         _2 = "Khó chịu",
         _3 = "Bình thường",
         _4 = "Thân thiện",
         _5 = "Bạn bè",
         _6 = "Chiến hữu",
         _7 = "Tri kỷ",
         _8 = "*Yêu*"
      },
      invalid_target = "Không có mục tiêu hợp lệ theo hướng đó.",
      inventory_command = {
         general = "Kiểm tra",
         give = "Tặng",
         buy = "Mua",
         sell = "Bán",
         identify = "Giám định",
         use = "Dùng",
         open = "Mở",
         cook = "Nấu",
         dip_source = "Pha trộn",
         dip = "Vật nhận trộn",
         offer = "Hiến tế",
         drop = "Vứt",
         trade = "Đổi",
         present = "Tặng quà",
         take = "Lấy",
         target = "Nhắm",
         put = "Đặt",
         receive = "Nhận",
         throw = "Ném",
         steal = "Móc túi",
         trade2 = "Đổi",
         reserve = "Giữ chỗ",
         get = "Nhặt",
         eat = "Ăn",
         equip = "Mặc",
         read = "Đọc",
         drink = "Uống",
         zap = "Bắn gậy"
      },
      manual = {
         keys = {
            action = {
               apply = "Áp dụng",
               bash = "Húc",
               cast = "Niệm phép",
               dig = "Đào",
               fire = "Bắn",
               go_down = "Đi xuống",
               go_up = "Đi lên",
               interact = "Tương tác",
               open = "Mở",
               search = "Tìm kiếm",
               target = "Mục tiêu",
               title = "Phím Hành động",
               wait = "Chờ"
            },
            info = {
               chara = "Hồ sơ NV",
               feat = "Đặc tính",
               help = "Trợ giúp",
               journal = "Sổ tay",
               log = "Nhật ký",
               material = "Nguyên liệu",
               title = "Phím Thông tin"
            },
            item = {
               ammo = "Đạn",
               blend = "Pha trộn",
               drop = "Vứt",
               eat = "Ăn",
               examine = "Kiểm tra",
               get = "Nhặt",
               quaff = "Uống",
               read = "Đọc",
               throw = "Ném",
               title = "Phím Vật phẩm",
               tool = "Dụng cụ",
               wear_wield = "Mặc/Cầm",
               zap = "Bắn gậy"
            },
            list = "Danh sách phím",
            other = {
               close = "Đóng",
               console = "Bảng lệnh",
               export_chara_sheet = "Xuất hồ sơ NV",
               give = "Tặng",
               hide_interface = "Ẩn giao diện",
               offer = "Hiến tế",
               pray = "Cầu nguyện",
               save = "Lưu game",
               title = "Phím Khác"
            }
         },
         topic = "Chủ đề"
      },
      mark = {
         _0 = ".",
         _1 = "?",
         _2 = "!",
         _3 = ""
      },
      material = {
         detail = "Chi tiết",
         name = "Tên",
         amount = function(name, amount)
            return ("%s x %d"):format(name, amount)
         end
      },
      menu = {
         change = "Đổi",
         chara = {
            chara = "Nhân vật",
            feat = "Đặc tính",
            material = "Nguyên liệu",
            wear = "Trang bị"
         },
         log = {
            chat = "Trò chuyện",
            journal = "Sổ tay",
            log = "Nhật ký"
         },
         spell = {
            skill = "Kỹ năng",
            spell = "Phép"
         },
         town = {
            chart = "Sơ đồ",
            economy = "Thị trấn",
            politics = "Luật pháp"
         }
      },
      message = {
         key_hint = "Lên,Xuống [Cuộn 1 dòng]   Trái,Phải [Cuộn 1 trang]   Bấm phím khác để đóng"
      },
      more = "(Tiếp)",
      no = "Không..",
      no_gold = "(Ngươi không đủ tiền!)",
      npc_list = {
         age_counter = function(_1)
            return ("(%s)")
               :format(_1)
         end,
         gold_counter = function(_1)
            return ("%sgp")
               :format(_1)
         end,
         info = "Thông tin",
         init_cost = "Phí thuê(Lương)",
         name = "Tên",
         title = "Danh sách NPC",
         wage = "Lương"
      },
      onii = {
         _0 = "anh trai",
         _1 = "chị gái"
      },
      platinum = " bạch kim",
      playtime = function(_1, _2, _3)
         return ("%02d:%02d:%02d Giây")
            :format(_1, _2, _3)
      end,
      politics = {
         global = "Toàn cầu",
         law = "Luật",
         law_of = function(_1)
            return ("Luật của %s")
               :format(_1)
         end,
         lawless = "Thành phố này cho phép giết người.",
         name = function(_1)
            return ("Thủ đô của vương quốc này là %s.")
               :format(_1)
         end,
         taxes = function(_1)
            return ("Thuế tiêu thụ tại thành phố này là %s%%.")
               :format(_1)
         end,
         well_pollution = function(_1)
            return ("Giếng bị ô nhiễm. (%s người đã chết)")
               :format(_1)
         end
      },
      quality = {
         _0 = "",
         _1 = "tệ",
         _2 = "tốt",
         _3 = "tuyệt vời",
         _4 = "kỳ tích",
         _5 = "thần thánh",
         _6 = "đặc biệt"
      },
      quick_menu = {
         action = "Hành động",
         ammo = "Đạn",
         bash = "Húc",
         chara = "Nhân vật",
         dig = "Đào",
         etc = "Khác",
         fire = "Bắn",
         help = "Trợ giúp",
         info = "Thông tin",
         interact = "Tương tác",
         journal = "Sổ tay",
         log = "Nhật ký",
         pray = "Cầu nguyện",
         rest = "Nghỉ",
         skill = "Kỹ năng",
         spell = "Phép",
         wear = "Trang bị",
         handheld_hint = "D-Pad: Chọn  A: Xác nhận  L2/R2: Trang  B: Đóng",
         page = {
            info = "Thông tin",
            action = "Hành động",
            etc = "Khác",
         },
         item = {
            help = "Trợ giúp",
            log = "Nhật ký",
            chara = "Nhân vật",
            journal = "Sổ tay",
            wear = "Trang bị",
            rest = "Nghỉ",
            spell = "Phép",
            skill = "Kỹ năng",
            fire = "Bắn",
            dig = "Đào",
            pray = "Cầu nguyện",
            ammo = "Đạn",
            interact = "Tương tác",
            bash = "Húc",
         },
      },
      random_item = {
         potion = {
            _0 = "trong suốt",
            _1 = "xanh lục",
            _2 = "xanh lam",
            _3 = "vàng óng",
            _4 = "nâu",
            _5 = "đỏ",
            name = "thuốc"
         },
         ring = {
            _0 = "sắt",
            _1 = "ngọc lục",
            _2 = "ngọc bích",
            _3 = "vàng",
            _4 = "gỗ",
            _5 = "gỉ sét",
            name = "nhẫn"
         },
         amulet = {
            name = "bùa hộ mệnh"
         },
         staff = {
            _0 = "sắt",
            _1 = "dây leo",
            _2 = "ngọc bích",
            _3 = "vàng",
            _4 = "gỗ",
            _5 = "gỉ sét",
            name = "gậy phép"
         },
         scroll = {
            _0 = "mờ nhòe",
            _1 = "phủ rêu",
            _2 = "rách nát",
            _3 = "tẻ nhạt",
            _4 = "cũ kỹ",
            _5 = "đẫm máu",
            name = "cuộn giấy"
         },
         spellbook = {
            _0 = "dày cộm",
            _1 = "phủ rêu",
            _2 = "rõ nét",
            _3 = "sang trọng",
            _4 = "cũ kỹ",
            _5 = "đẫm máu",
            name = "sách phép"
         }
      },
      reserve = {
         name = "Tên",
         not_reserved = "-",
         reserved = "Đã giữ",
         status = "Trạng thái",
         title = "Danh sách giữ chỗ",
         unavailable = "À, cuốn sách đó hiện không có sẵn."
      },
      resistance = {
         _0 = "Cực yếu",
         _1 = "Yếu",
         _2 = "Không kháng",
         _3 = "Ít",
         _4 = "Thường",
         _5 = "Mạnh",
         _6 = "Tuyệt đối"
      },
      save = "*đang lưu*",
      save_on_suspend = "Mất tiêu điểm ứng dụng. Đang lưu nhanh.",
      scene = {
         has_been_played = "Cảnh này đã được phát.",
         scene_no = "Cảnh số ",
         which = "Muốn xem lại cảnh nào?",
         you_can_play = "Ngươi có thể xem lại các cảnh đã mở khóa."
      },
      sex = {
         male = "Nam",
         female = "Nữ"
      },
      sex2 = {
         male = "cậu bé",
         female = "cô bé"
      },
      sex3 = {
         female = "nữ",
         male = "nam"
      },
      skill = {
         cost = "Tiêu hao",
         detail = "Chi tiết",
         name = "Tên",
         title = "Kỹ năng"
      },
      spell = {
         effect = "Hiệu ứng",
         lv_chance = "Cấp/Tỉ lệ",
         name = "Tên",
         power = "Uy lực:",
         cost_stock = "Hao(Tồn)",
         title = "Phép thuật",
         turn_counter = "lượt"
      },
      syujin = {
         _0 = "chủ nhân",
         _1 = "tiểu thư"
      },
      time = {
         _0 = "Nửa đêm",
         _1 = "Bình minh",
         _2 = "Buổi sáng",
         _3 = "Buổi trưa",
         _4 = "Hoàng hôn",
         _5 = "Ban đêm",
         _6 = "",
         _7 = ""
      },
      town_chart = {
         chart = function(_1)
            return ("Sơ đồ %s")
               :format(_1)
         end,
         empty = "Trống",
         no_economy = "Khu vực này không có nền kinh tế vận hành.",
         title = "Sơ đồ Thị trấn"
      },
      unit_of_weight = "s",
      weight = {
         _0 = "cực nhẹ",
         _1 = "nhỏ",
         _2 = "vừa tay",
         _3 = "khá lớn",
         _4 = "khổng lồ",
         _5 = "siêu to",
         _6 = "cỡ quái vật",
         _7 = "lớn hơn người",
         _8 = "cỡ huyền thoại",
         _9 = "nặng hơn voi"
      },
      yes = "Có",

      now_loading = "Đang tải...",

      sense_quality = function(_1, _2)
         return (" (%s)[%s]"):format(capitalize(_1), capitalize(_2))
      end,

      key_hint = {
         key = {
            cursor = "Con trỏ",
            enter_key = "Enter/A",
            left_right = "Trái,Phải",
            shortcut = "0~9",
         },
         action = {
            back = "Quay lại",
            change = "Đổi",
            switch_menu = "Chuyển",
            close = "Đóng",
            help = "Trợ giúp",
            known_info = "Thông tin biết",
            mode = "Chế độ",
            page = "Trang",
            portrait = "Chân dung",
            select = "Chọn",
            shortcut = "Phím tắt",
            window = "Cửa sổ"
         },
      }
   }
}
