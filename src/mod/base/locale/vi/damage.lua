return {
   damage = {
      critical_hit = "Chí mạng!",
      death_word_breaks = "Lời nguyền chết chóc tan vỡ.",
      evade = {
         ally = function(_1, _2)
            return ("%s khéo léo né được đòn của %s.")
               :format(name(_2), name(_1))
         end,
         other = function(_1, _2)
            return ("%s khéo léo né được đòn của %s.")
               :format(name(_2), name(_1))
         end
      },
      explode_click = "*tách*",
      furthermore = "Hơn thế nữa,",
      get_off_corpse = function(_1)
         return ("%s bước ra khỏi xác của %s.")
            :format(you(), name(_1))
      end,
      is_engulfed_in_fury = function(_1)
         return ("%s nổi cơn thịnh nộ!")
            :format(name(_1))
      end,
      is_frightened = function(_1)
         return ("%s hoảng sợ.")
            :format(name(_1))
      end,
      is_healed = function(_1)
         return ("%s được hồi phục.")
            :format(name(_1))
      end,
      lay_hand = function(_1)
         return ("%s hô vang: \"Đặt tay chữa lành!\"")
            :format(name(_1))
      end,
      levels = {
         critically = function(_1, _2)
            return ("làm %s trọng thương!")
               :format(him(_1))
         end,
         moderately = function(_1, _2)
            return ("gây thương tích vừa cho %s.")
               :format(him(_1))
         end,
         scratch = function(_1, _2)
            return ("chỉ làm xước da.")
         end,
         severely = function(_1, _2)
            return ("làm %s bị thương nặng.")
               :format(him(_1))
         end,
         slightly = function(_1, _2)
            return ("làm %s bị thương nhẹ.")
               :format(him(_1))
         end
      },
      magic_reaction_hurts = function(_1)
         return ("Phản ứng ma thuật làm %s bị thương!")
            :format(name(_1))
      end,
      miss = {
         ally = function(_1, _2)
            return ("%s né được %s.")
               :format(name(_2), name(_1))
         end,
         other = function(_1, _2)
            return ("%s đánh trượt %s.")
               :format(name(_1), name(_2))
         end
      },
      reactions = {
         is_severely_hurt = function(_1)
            return ("%s bị thương rất nặng!")
               :format(name(_1))
         end,
         screams = function(_1)
            return ("%s hét lên.")
               :format(name(_1))
         end,
         writhes_in_pain = function(_1)
            return ("%s quằn quại trong đau đớn.")
               :format(name(_1))
         end
      },
      reactive_attack = {
         acids = "Axit lan ra khắp mặt đất.",
         ether_thorns = function(_1)
            return ("%s bị nhiều gai Ether đâm trúng.")
               :format(name(_1))
         end,
         thorns = function(_1)
            return ("%s bị nhiều gai đâm trúng.")
               :format(name(_1))
         end
      },
      runs_away_in_terror = function(_1)
         return ("%s hoảng loạn bỏ chạy.")
            :format(name(_1))
      end,
      sand_bag = {
         "Giết ta luôn đi!",
         "Không... đừng mà...!",
         "Ta không chịu nổi nữa rồi...",
         "Á!",
         "Ư...",
         "Hự..."
      },
      sleep_is_disturbed = function(_1)
         return ("Giấc ngủ của %s bị quấy rầy.")
            :format(name(_1))
      end,
      splits = function(_1)
         return ("%s tách đôi!")
            :format(name(_1))
      end,
      vorpal = {
         melee = "*xuyên thấu*",
         ranged = "*xuyên thấu*"
      },
      weapon = {
         attacks_and = function(_1, _2, _3)
            return ("%s %s %s và")
               :format(name(_1), _2, name(_3))
         end,
         attacks_throwing = function(_1, _2, _3)
            return ("%s %s %s và")
               :format(name(_1), _2, name(_3))
         end,
         attacks_unarmed = function(_1, _2, _3)
            return ("%s %s %s.")
               :format(name(_1), _2, name(_3))
         end,
         attacks_unarmed_and = function(_1, _2, _3)
            return ("%s %s %s và")
               :format(name(_1), _2, name(_3))
         end,
         attacks_with = function(_1, _2, _3, _4)
            return ("%s %s %s bằng %s %s.")
               :format(name(_1), _2, name(_3), _4, his(_1))
         end
      },
      wields_proudly = function(_1, _2)
         return ("%s kiêu hãnh vung %s.")
            :format(name(_1), _2)
      end,
      you_feel_sad = "Ngươi thoáng thấy buồn.",

      melee = {
         default = {
            enemy = "đấm",
            ally = "đấm",
            weapon = "tay",
         },

         elona = {
            claw = {
               enemy = "cào",
               ally = "cào",
               weapon = "vuốt",
            },

            bite = {
               enemy = "cắn",
               ally = "cắn",
               weapon = "nanh",
            },

            gaze = {
               enemy = "nhìn chằm chằm",
               ally = "nhìn chằm chằm",
               weapon = "mắt",
            },

            sting = {
               enemy = "chích",
               ally = "chích",
               weapon = "ngòi",
            },

            touch = {
               enemy = "chạm vào",
               ally = "chạm vào",
               weapon = "tay",
            },

            spore = {
               enemy = "tấn công",
               ally = "tấn công",
               weapon = "bào tử",
            }
         }
      }
   }
}
