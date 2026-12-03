return {
   buff = {
      elona = {
         holy_shield = {
            apply = function(_1)
               return ("%s bắt đầu tỏa sáng.")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("Tăng PV thêm %s / Kháng+ hoảng sợ")
                  :format(_1)
            end,
            name = "Khiên Thần Thánh"
         },
         mist_of_silence = {
            apply = function(_1)
               return ("%s bị bao phủ bởi màn sương mờ.")
                  :format(name(_1))
            end,
            description = "Ngăn niệm phép",
            name = "Sương Mù Tĩnh Lặng"
         },
         regeneration = {
            apply = function(_1)
               return ("%s bắt đầu hồi phục vết thương.")
                  :format(name(_1))
            end,
            description = "Tăng cường hồi phục",
            name = "Tái Tạo"
         },
         elemental_shield = {
            apply = function(_1)
               return ("%s nhận được kháng nguyên tố.")
                  :format(name(_1))
            end,
            description = "Kháng+ lửa, băng, sét",
            name = "Khiên Nguyên Tố"
         },
         speed = {
            apply = function(_1)
               return ("%s tăng tốc.")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("Tăng tốc độ thêm %s")
                  :format(_1)
            end,
            name = "Tăng Tốc"
         },
         slow = {
            apply = function(_1)
               return ("%s chậm lại.")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("Giảm tốc độ đi %s")
                  :format(_1)
            end,
            name = "Làm Chậm"
         },
         hero = {
            apply = function(_1)
               return ("%s cảm thấy tràn đầy khí phách anh hùng.")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("Tăng Sức mạnh, Khéo léo thêm %s / Kháng+ hoảng sợ, hỗn loạn")
                  :format(_1)
            end,
            name = "Anh Hùng"
         },
         mist_of_frailness = {
            apply = function(_1)
               return ("%s cảm thấy yếu ớt.")
                  :format(name(_1))
            end,
            description = "Giảm một nửa DV và PV",
            name = "Sương Mù Suy Nhược"
         },
         element_scar = {
            apply = function(_1)
               return ("%s mất đi kháng nguyên tố.")
                  :format(name(_1))
            end,
            description = "Kháng- lửa, băng, sét",
            name = "Vết Sẹo Nguyên Tố"
         },
         holy_veil = {
            apply = function(_1)
               return ("%s nhận được sự bảo hộ thần thánh.")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("Ban bảo hộ khỏi lời nguyền (sức mạnh:%s)")
                  :format(_1)
            end,
            name = "Màn Che Thần Thánh"
         },
         nightmare = {
            apply = function(_1)
               return ("%s bắt đầu đau khổ.")
                  :format(name(_1))
            end,
            description = "Kháng- tinh thần, thần kinh",
            name = "Ác Mộng"
         },
         divine_wisdom = {
            apply = function(_1)
               return ("%s bắt đầu suy nghĩ sáng suốt.")
                  :format(name(_1))
            end,
            description = function(_1, _2)
               return ("Tăng Học thức, Ma thuật thêm %s, kỹ năng đọc viết thêm %s")
                  :format(_1, _2)
            end,
            name = "Trí Tuệ Thần Thánh"
         },
         punishment = {
            apply = function(_1)
               return ("%s hứng chịu cơn thịnh nộ của Thần.")
                  :format(name(_1))
            end,
            description = function(_1, _2)
               return ("Giảm tốc độ đi %s, giảm PV %s%%")
                  :format(_1, _2)
            end,
            name = "Trừng Phạt"
         },
         lulwys_trick = {
            apply = function(_1)
               return ("%s lặp đi lặp lại tên của Lulwy.")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("Tăng tốc độ thêm %s")
                  :format(_1)
            end,
            name = "Mẹo của Lulwy"
         },
         incognito = {
            apply = function(_1)
               return ("%s bắt đầu cải trang.")
                  :format(name(_1))
            end,
            description = "Ban cho thân phận mới",
            name = "Ẩn Danh"
         },
         death_word = {
            apply = function(_1)
               return ("%s nhận án tử hình.")
                  :format(name(_1))
            end,
            description = "Chắc chắn chết khi lời nguyền kết thúc",
            name = "Lời Nguyền Tử Thần"
         },
         boost = {
            apply = function(_1)
               return ("%s nhận được sức mạnh khổng lồ.")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("Tăng tốc độ thêm %s / Tăng mạnh chỉ số thể chất")
                  :format(_1)
            end,
            name = "Bùng Nổ"
         },
         contingency = {
            apply = function(_1)
               return ("%s lập khế ước với Tử Thần.")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("%s%% cơ hội hồi máu thay vì chịu sát thương chí tử")
                  :format(_1)
            end,
            name = "Khế Ước Tử Thần"
         },
         lucky = {
            apply = function(_1)
               return ("%s cảm thấy hôm nay thật may mắn!")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("Tăng vận may thêm %s.")
                  :format(_1)
            end,
            name = "Vận May"
         },
         food_str = {
            apply = function(_1)
               return ("%s cảm thấy Sức mạnh tăng trưởng nhanh.")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("Tăng tốc độ phát triển Sức mạnh thêm %s")
                  :format(_1)
            end,
            name = "Phát Triển Sức Mạnh"
         },
         food_end = {
            apply = function(_1)
               return ("%s cảm thấy Thể lực tăng trưởng nhanh.")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("Tăng tốc độ phát triển Thể lực thêm %s")
                  :format(_1)
            end,
            name = "Phát Triển Thể Lực"
         },
         food_dex = {
            apply = function(_1)
               return ("%s cảm thấy Khéo léo tăng trưởng nhanh.")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("Tăng tốc độ phát triển Khéo léo thêm %s")
                  :format(_1)
            end,
            name = "Phát Triển Khéo Léo"
         },
         food_per = {
            apply = function(_1)
               return ("%s cảm thấy Nhạy bén tăng trưởng nhanh.")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("Tăng tốc độ phát triển Nhạy bén thêm %s")
                  :format(_1)
            end,
            name = "Phát Triển Nhạy Bén"
         },
         food_ler = {
            apply = function(_1)
               return ("%s cảm thấy Học thức tăng trưởng nhanh.")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("Tăng tốc độ phát triển Học thức thêm %s")
                  :format(_1)
            end,
            name = "Phát Triển Học Thức"
         },
         food_wil = {
            apply = function(_1)
               return ("%s cảm thấy Ý chí tăng trưởng nhanh.")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("Tăng tốc độ phát triển Ý chí thêm %s")
                  :format(_1)
            end,
            name = "Phát Triển Ý Chí"
         },
         food_mag = {
            apply = function(_1)
               return ("%s cảm thấy Ma thuật tăng trưởng nhanh.")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("Tăng tốc độ phát triển Ma thuật thêm %s")
                  :format(_1)
            end,
            name = "Phát Triển Ma Thuật"
         },
         food_chr = {
            apply = function(_1)
               return ("%s cảm thấy Quyến rũ tăng trưởng nhanh.")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("Tăng tốc độ phát triển Quyến rũ thêm %s")
                  :format(_1)
            end,
            name = "Phát Triển Quyến Rũ"
         },
         food_spd = {
            apply = function(_1)
               return ("%s cảm thấy Tốc độ tăng trưởng nhanh.")
                  :format(name(_1))
            end,
            description = function(_1)
               return ("Tăng tốc độ phát triển Tốc độ thêm %s")
                  :format(_1)
            end,
            name = "Phát Triển Tốc Độ"
         }
      }
   }
}
