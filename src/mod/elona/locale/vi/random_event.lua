return {
   random_event = {
      skip = function(_1)
         return ("\"%s\"")
            :format(_1)
      end,
      title = function(_1)
         return (" < %s > ")
            :format(_1)
      end,
      _ = {
         elona = {
            avoiding_misfortune = {
               choices = {
                  _1 = "Tốt rồi."
               },
               text = "Bạn chợt có linh cảm xấu trong thoáng chốc nhưng cảm giác ấy nhanh chóng tan biến.",
               title = "Tránh Khỏi Vận Rủi"
            },
            camping_site = {
               choices = {
                  _1 = "(Tìm kiếm)",
                  _2 = "(Rời đi)"
               },
               text = "Bạn phát hiện một khu cắm trại bị bỏ lại. Đồ ăn thừa và đồ phế thải vẫn còn vương vãi. Biết đâu bạn sẽ tìm thấy vài món hữu ích.",
               title = "Khu Cắm Trại"
            },
            corpse = {
               bury = "Bạn trân trọng chôn cất thi thể.",
               choices = {
                  _1 = "(Lục soát)",
                  _2 = "(Chôn cất)"
               },
               loot = "Bạn lục soát di vật còn lại.",
               text = "Bạn thấy xác của một nhà thám hiểm. Xương cốt và trang bị nằm rải rác trên mặt đất chờ ngày phân hủy.",
               title = "Thi Thể"
            },
            small_luck = {
               choices = {
                  _1 = "Tuyệt."
               },
               text = "Bạn vấp phải một hòn đá và tìm thấy vài nguyên liệu trên mặt đất. ",
               title = "May Mắn Nhỏ"
            },
            smell_of_food = {
               choices = {
                  _1 = "Đói bụng quá!"
               },
               text = "Mùi thơm ngọt ngào của thức ăn thoảng đến từ hư không. Bụng bạn réo ầm lên nhưng chẳng tìm nổi mùi hương từ đâu tới.",
               title = "Hương Thức Ăn"
            },
            strange_feast = {
               choices = {
                  _1 = "(Ăn)",
                  _2 = "(Rời đi)"
               },
               text = "Bạn tình cờ bắt gặp một bữa tiệc kỳ lạ.",
               title = "Bữa Tiệc Kỳ Lạ"
            },
            murderer = {
               choices = {
                  _1 = "Tội nghiệp thay."
               },
               scream = function(_1)
                  return ("%s hét lên, \"Aaaaaaaa!\"")
                     :format(name(_1))
               end,
               text = "Đột nhiên, một tiếng thét thảm thiết vang lên từ đâu đó trong thị trấn. Bạn thấy vài lính canh vội vã chạy ngang qua.",
               title = "Kẻ Sát Nhân"
            },
            mad_millionaire = {
               choices = {
                  _1 = "Quá may mắn!"
               },
               text = "Một gã nhà giàu điên khùng đang vung tiền khắp mặt đất.",
               title = "Triệu Phú Điên",
               you_pick_up = function(_1)
                  return ("Bạn nhặt được %s đồng vàng.")
                     :format(_1)
               end
            },
            wandering_priest = {
               choices = {
                  _1 = "Cảm ơn."
               },
               text = "Một tu sĩ tiến lại gần và niệm phép lên bạn. Không vấn đề gì.",
               title = "Tu Sĩ Lang Thang"
            },
            gaining_faith = {
               choices = {
                  _1 = "Tuyệt vời."
               },
               text = "Trong giấc mơ, một vị thánh hiện ra và ban phước cho bạn.",
               title = "Đức Tin Gia Tăng"
            },
            treasure_of_dream = {
               choices = {
                  _1 = "Woohoo!"
               },
               text = "Bạn đã chôn kho báu trong mơ. Bạn vội bật dậy và ghi chép lại vị trí.",
               title = "Kho Báu Trong Mơ"
            },
            wizards_dream = {
               choices = {
                  _1 = "Một giấc mơ kỳ quặc."
               },
               text = "Trong mơ, bạn gặp một pháp sư ria mép đỏ. Ngươi là ai? Hmm, ta đoán mình đã vào nhầm giấc mơ của người khác rồi. Xin lỗi vì đã quấy rầy giấc ngủ của ngươi. Để đền bù... Vị pháp sư vẽ một vòng tròn trong không trung rồi biến mất. Bạn cảm thấy hơi đau đầu.",
               title = "Giấc Mơ Của Pháp Sư"
            },
            lucky_day = {
               choices = {
                  _1 = "Woohoo!"
               },
               text = "Meo meo meo!",
               title = "Ngày May Mắn"
            },
            quirk_of_fate = {
               choices = {
                  _1 = "Woohoo!"
               },
               text = "Meo meo? Ngươi tìm thấy ta rồi!",
               title = "Sự Trớ Trêu Của Số Phận"
            },
            monster_dream = {
               choices = {
                  _1 = "Ưư... hừ..."
               },
               text = "Bạn đang chiến đấu với một con quái vật gớm ghiếc. Khi bạn sắp đâm dao găm vào cổ nó, con quái vật thét lên. Ngươi là ta! Ta là ngươi! Bạn giật mình tỉnh giấc bởi chính tiếng rên khẽ của mình.",
               title = "Giấc Mơ Quái Vật"
            },
            dream_harvest = {
               choices = {
                  _1 = "Ngọt ngào thật."
               },
               text = "Trong mơ, bạn thu hoạch nguyên liệu thật yên bình.",
               title = "Thu Hoạch Trong Mơ"
            },
            your_potential = {
               choices = {
                  _1 = "Woohoo!"
               },
               text = "Đột nhiên bạn khai mở được thiên phú của mình!",
               title = "Tiềm Năng Của Bạn"
            },
            development = {
               choices = {
                  _1 = "Tốt quá!"
               },
               text = "Bạn nằm thao thức, chìm sâu vào suy tư. Khi ký ức về chuyến hành trình nối tiếp nhau ùa về, bạn bất chợt nảy ra một lý thuyết mới để cải thiện kỹ năng.",
               title = "Phát Triển"
            },
            creepy_dream = {
               choices = {
                  _1 = "Kỳ lạ thật..."
               },
               text = "Trong mơ, nhiều cặp mắt u ám nhìn chằm chằm vào bạn và tiếng cười chẳng rõ từ đâu vang vọng xung quanh. Keh-la keh-la keh-la Ta tìm thấy ngươi rồi... Ta tìm thấy ngươi rồi.. keh-la keh-la keh-la Sau vài lần trằn trọc, giấc mơ tan biến.",
               title = "Giấc Mơ Rùng Rợn"
            },
            cursed_whispering = {
               choices = {
                  _1 = "Không... ngủ được..."
               },
               no_effect = "Lời cầu nguyện của bạn hóa giải lời nguyền.",
               text = "Giấc ngủ của bạn bị quấy nhiễu bởi tiếng thì thầm chói tai vọng ra từ hư không.",
               title = "Tiếng Thì Thầm Nguyền Rủa"
            },
            regeneration = {
               choices = {
                  _1 = "Tốt rồi."
               },
               text = "Toàn thân bạn nóng bừng. Khi tỉnh dậy, vết sẹo trên cánh tay đã biến mất.",
               title = "Tái Tạo"
            },
            meditation = {
               choices = {
                  _1 = "Tốt rồi."
               },
               text = "Trong mơ, bạn ngồi thiền và cảm nhận sự bình yên trong tâm hồn.",
               title = "Thiền Định"
            },
            malicious_hand = {
               choices = {
                  _1 = "Lũ trộm chết tiệt..."
               },
               no_effect = "Tên trộm không lấy trộm được tiền của bạn.",
               text = "Một bàn tay gian xảo lén lút cuỗm mất tiền của bạn.",
               title = "Bàn Tay Gian Xảo",
               you_lose = function(_1)
                  return ("Bạn mất %s đồng vàng.")
                     :format(_1)
               end
            },
            great_luck = {
               choices = {
                  _1 = "Quá may mắn!"
               },
               text = "Bạn vấp phải một hòn đá và nhặt được một đồng bạch kim.",
               title = "Đại Cát"
            },
            marriage = {
               choices = {
                  _1 = "Không có em, đời chẳng còn ý nghĩa."
               },
               text = function(_1)
                  return ("Cuối cùng, bạn và %s đã nên duyên vợ chồng! Sau lễ cưới, bạn nhận được vài món quà.")
                     :format(name(_1))
               end,
               title = "Hôn Lễ"
            },
            reunion_with_pet = {
               choices = {
                  _1 = "một chú chó!",
                  _2 = "một chú mèo!",
                  _3 = "một chú gấu!",
                  _4 = "một cô bé!"
               },
               text = "Khi tiến gần thị trấn mỏ, bạn nghe thấy tiếng gọi quen thuộc liền dừng bước. Đồng hành cũ bị thất lạc trong vụ đắm tàu giờ đang vui mừng chạy về phía bạn! Đồng hành của bạn là...",
               title = "Đoàn tụ với đồng hành"
            },
         }
      }
   }
}
