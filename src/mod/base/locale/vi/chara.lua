return {
   chara = {
      age_unknown = "Không rõ",
      contract_expired = function(_1)
         return ("Thời hạn hợp đồng với %s đã hết.")
            :format(basename(_1))
      end,
      corruption = {
         add = "Bệnh Ether của ngươi đang trở nặng.",
         remove = "Triệu chứng bệnh Ether có vẻ dịu xuống.",
         symptom = "Triệu chứng bệnh Ether bắt đầu bộc phát trên cơ thể ngươi."
      },
      gain_level = {
         other = function(_1)
            return ("%s đã trưởng thành hơn.")
               :format(name(_1))
         end,
         self = function(_1)
            return ("%s đã lên cấp.")
               :format(name(_1))
         end
      },
      garbage = "đống rác",
      height = {
         gain = function(_1)
            return ("%s cao thêm một chút.")
               :format(name(_1))
         end,
         lose = function(_1)
            return ("%s thấp đi một chút.")
               :format(name(_1))
         end
      },
      impression = {
         gain = function(_1, _2)
            return ("Quan hệ với %s trở thành <%s>!")
               :format(basename(_1), _2)
         end,
         lose = function(_1, _2)
            return ("Quan hệ với %s tụt xuống <%s>...")
               :format(basename(_1), _2)
         end
      },
      job = {
         alien = {
            alien_kid = "bé ngoài hành tinh",
            child = "đứa trẻ",
            child_of = function(_1)
               return ("con của %s")
                  :format(_1)
            end
         },
         baker = function(_1)
            return ("thợ làm bánh %s")
               :format(trim_job(_1))
         end,
         blackmarket = function(_1)
            return ("chủ chợ đen %s")
               :format(trim_job(_1))
         end,
         blacksmith = function(_1)
            return ("thợ rèn %s")
               :format(trim_job(_1))
         end,
         dye_vendor = function(_1)
            return ("thợ nhuộm %s")
               :format(trim_job(_1))
         end,
         fanatic = { "Tín đồ cuồng tín Opatos", "Tín đồ cuồng tín Mani", "Tín đồ cuồng tín Ehekatl" },
         fence = function(_1)
            return ("kẻ tiêu thụ đồ gian %s")
               :format(trim_job(_1))
         end,
         fisher = function(_1)
            return ("ngư dân %s")
               :format(trim_job(_1))
         end,
         food_vendor = function(_1)
            return ("người bán thức ăn %s")
               :format(trim_job(_1))
         end,
         general_vendor = function(_1)
            return ("người bán tạp hóa %s")
               :format(trim_job(_1))
         end,
         goods_vendor = function(_1)
            return ("người bán hàng hóa %s")
               :format(trim_job(_1))
         end,
         horse_master = function(_1)
            return ("chủ trại ngựa %s")
               :format(trim_job(_1))
         end,
         innkeeper = function(_1)
            return ("chủ quán trọ %s")
               :format(trim_job(_1))
         end,
         magic_vendor = function(_1)
            return ("người bán ma pháp %s")
               :format(trim_job(_1))
         end,
         of_derphy = function(_1)
            return ("%s của Derphy")
               :format(_1)
         end,
         of_lumiest = function(_1)
            return ("%s của Lumiest")
               :format(_1)
         end,
         of_noyel = function(_1)
            return ("%s của Noyel")
               :format(_1)
         end,
         of_palmia = function(_1)
            return ("%s của thành phố Palmia")
               :format(_1)
         end,
         of_port_kapul = function(_1)
            return ("%s của Port Kapul")
               :format(_1)
         end,
         of_vernis = function(_1)
            return ("%s của Vernis")
               :format(_1)
         end,
         of_yowyn = function(_1)
            return ("%s của Yowyn")
               :format(_1)
         end,
         own_name = function(_1, _2)
            return ("%s %s")
               :format(_2, _1)
         end,
         shade = "bóng ma",
         slave_master = "Kẻ buôn nô lệ",
         souvenir_vendor = function(_1)
            return ("người bán đồ lưu niệm %s")
               :format(trim_job(_1))
         end,
         spell_writer = function(_1)
            return ("người chép phép %s")
               :format(trim_job(_1))
         end,
         street_vendor = function(_1)
            return ("người bán rong %s")
               :format(trim_job(_1))
         end,
         street_vendor2 = function(_1)
            return ("người bán rong %s")
               :format(trim_job(_1))
         end,
         trader = function(_1)
            return ("thương nhân %s")
               :format(trim_job(_1))
         end,
         trainer = function(_1)
            return ("huấn luyện viên %s")
               :format(trim_job(_1))
         end,
         wandering_vendor = function(_1)
            return ("thương nhân lang thang %s")
               :format(trim_job(_1))
         end
      },
      place_failure = {
         ally = function(_1)
            return ("%s bị lạc đường.")
               :format(name(_1))
         end,
         other = function(_1)
            return ("%s đã chết.")
               :format(name(_1))
         end
      },
      quality = {
         god = function(_1)
            return ("{%s}")
               :format(_1)
         end,
         great = function(_1)
            return ("<%s>")
               :format(_1)
         end
      },
      something = "thứ gì đó",
      weight = {
         gain = function(_1)
            return ("%s tăng cân.")
               :format(name(_1))
         end,
         lose = function(_1)
            return ("%s sụt cân.")
               :format(name(_1))
         end
      },
      you = "ngươi"
   }
}
