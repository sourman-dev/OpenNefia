return {
   god = {
      desc = {
         ability = function(_1) return (" Kỹ năng: %s"):format(_1) end,
         bonus = function(_1) return ("   Thưởng: %s"):format(_1) end,
         offering = function(_1) return ("Hiến tế: %s"):format(_1) end,
         window = {
            abandon = "Từ bỏ Thần linh",
            believe = function(_1)
               return ("Tôn thờ %s")
                  :format(_1)
            end,
            cancel = "Hủy",
            convert = function(_1)
               return ("Cải đạo sang %s")
                  :format(_1)
            end,
            title = function(_1)
               return ("< %s >")
                  :format(_1)
            end
         }
      },
      enraged = function(_1)
         return ("%s nổi giận.")
            :format(_1)
      end,
      indifferent = " Vị thần của bạn tỏ ra thờ ơ với lễ vật của bạn.",
      pray = {
         do_not_believe = "Bạn không tin vào vị thần nào.",
         indifferent = function(_1)
            return ("%s tỏ ra thờ ơ với bạn.")
               :format(_1)
         end,
         prompt = "Thực sự muốn cầu nguyện với Thần linh của bạn?",
         servant = {
            no_more = "Không thể có quá 2 tôi tớ của Thần linh trong đội của bạn.",
            party_is_full = "Đội của bạn đã đầy. Món quà được giữ lại.",
            prompt_decline = "Bạn có muốn từ chối món quà này không?"
         },
         you_pray_to = function(_1)
            return ("Bạn cầu nguyện với %s.")
               :format(_1)
         end
      },
      switch = {
         follower = function(_1)
            return ("Bạn trở thành tín đồ của %s!")
               :format(_1)
         end,
         unbeliever = "Giờ bạn là kẻ vô thần."
      }
   }
}
