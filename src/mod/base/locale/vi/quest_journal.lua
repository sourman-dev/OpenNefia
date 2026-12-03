return {
   quest = {
      journal = {
         common = {
            client = function(_1) return ("Người giao: %s"):format(_1) end,
            complete = "Hoàn thành",
            deadline = function(_1) return ("Hạn chót : %s"):format(_1) end,
            detail = function(_1) return ("Chi tiết : %s"):format(_1) end,
            job = "Ủy thác",
            location = function(_1) return ("Địa điểm : %s"):format(_1) end,
            remaining = function(_1) return ("%s"):format(_1) end,
            report_to_the_client = "Báo cáo lại cho người giao nhiệm vụ.",
            reward = function(_1) return ("Phần thưởng: %s"):format(_1) end
         },
         item = {
            fools_magic_stone = "Đá ma thuật của Kẻ Khờ",
            kings_magic_stone = "Đá ma thuật của Đức Vua",
            letter_to_the_king = "Thư gửi Đức Vua",
            old_talisman = "Lá bùa cũ",
            sages_magic_stone = "Đá ma thuật của Hiền Triết"
         },
         main = {
            progress = {
               _0 = "Mình nên đi thám hiểm hầm ngục mang tên Lesimas, nằm ở phía nam Vernis.",
               _1 = "Trinh sát bị thương nhờ mình đưa thư cho quốc vương Palmia. Palmia nằm ở phía đông Vernis.",
               _2 = "Erystia sẽ có việc giao cho mình nếu muốn làm việc cho Palmia. Cô ấy ở trong thư viện lâu đài.",
               _3 = "Erystia nhờ tìm nhà thám hiểm tên Karam trong hầm ngục Lesimas. Lần cuối báo về, anh ta ở tầng 16. Có lẽ phải xuống sâu hơn mới tìm thấy anh ta.",
               _4 = "Mình phải lập tức mang thông tin Karam giao cho về báo cho Erystia.",
               _5 = "Cần tìm 3 viên đá ma thuật để phá phong ấn Lesimas. Chúng nằm ở Tháp Lửa, Hầm Mộ Kẻ Bị Nguyền và Lâu Đài Cổ.",
               _6 = "Với 3 viên đá ma thuật trong tay, mình phải xuống tầng sâu nhất của Lesimas để phá phong ấn, rồi mang về món Cổ Vật Bí Ẩn của Lesimas.",
               _7 = "Ngươi đã hoàn thành cốt truyện chính."
            },
            title = "Nhiệm vụ Chính"
         }
      }
   }
}
