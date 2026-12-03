return {
   win = {
      conquer_lesimas = "Không thể tin nổi! Ngươi đã chinh phục Lesimas!",
      watch_event_again = "Ngươi có muốn xem lại sự kiện này không?",
      window = {
         arrived_at_tyris = function(_1, _2, _3)
            return ("Năm %s, ngày %s/%s, ngươi đặt chân đến North Tyris.")
               :format(_1, _3, _2)
         end,
         caption = "Hành trình",
         comment = function(_1)
            return ("Khi hạ gục Zeome, ngươi đã nói: \"%s\"")
               :format(_1)
         end,
         have_killed = function(_1, _2)
            return ("Ngươi đã tiêu diệt %s sinh vật và chinh phục\ntới tầng sâu thứ %s của các hầm ngục.")
               :format(_2, _1)
         end,
         lesimas = function(_1, _2, _3)
            return ("Năm %s, ngày %s/%s, ngươi đã chinh phục Lesimas.")
               :format(_1, _3, _2)
         end,
         score = function(_1)
            return ("Điểm số hiện tại của ngươi là %s điểm.")
               :format(_1)
         end,
         title = "*Chiến thắng*",
         your_journey_continues = "Cuộc hành trình vẫn tiếp tục..."
      },
      you_acquired_codex = function(_1, _2)
         return ("Phước lành cho %s, %s! Cuối cùng ngươi đã đoạt được mật điển!")
            :format(_2, _1)
      end,
      words = {
         _0 = "Cuối cùng cũng xong!",
         _1 = "Chuyện đương nhiên thôi.",
         _2 = "Tuyệt vờiiii!",
         _3 = "Heh.",
         _4 = "Đêm nay chắc khỏi ngủ.",
         _5 = "Đùa nhau đấy à."
      },
      event = {
         text = {
            _0 = "<Câu này chưa được dịch.>",
            _1 = "<Câu này chưa được dịch.>",
            _2 = "<Câu này chưa được dịch.>",
            _3 = "<Câu này chưa được dịch.>",
            _4 = "<Câu này chưa được dịch.>",
            _5 = "<Câu này chưa được dịch.>",
            _6 = "<Câu này chưa được dịch.>",
            _7 = "<Câu này chưa được dịch.>",
            _8 = "<Câu này chưa được dịch.>",
            _9 = "<Câu này chưa được dịch.>",
            _10 = "<Câu này chưa được dịch.>",
            _11 = "<Câu này chưa được dịch.>",
         }
      }
   }
}
