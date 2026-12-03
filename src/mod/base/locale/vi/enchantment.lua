return {
   enchantment = {
      it = function(desc)
         return ("Nó %s"):format(desc)
      end,
      item_ego = {
         major = {
            elona = {
               silence = function(_1) return ("%s tĩnh lặng"):format(_1) end,
               res_blind = function(_1) return ("%s kháng mù"):format(_1) end,
               res_confuse = function(_1) return ("%s kháng rối loạn"):format(_1) end,
               fire = function(_1) return ("%s lửa"):format(_1) end,
               cold = function(_1) return ("%s băng"):format(_1) end,
               lightning = function(_1) return ("%s sét"):format(_1) end,
               healer = function(_1) return ("%s hồi phục"):format(_1) end,
               res_paralyze = function(_1) return ("%s kháng tê liệt"):format(_1) end,
               res_fear = function(_1) return ("%s kháng sợ hãi"):format(_1) end,
               res_sleep = function(_1) return ("%s kháng ngủ"):format(_1) end,
               defender = function(_1) return ("%s hộ vệ"):format(_1) end,
            }
         },
         minor = {
            elona = {
               singing = function(_1) return ("%s ngân vang"):format(_1) end,
               servants = function(_1) return ("%s của tôi tớ"):format(_1) end,
               followers = function(_1) return ("%s của tín đồ"):format(_1) end,
               howling = function(_1) return ("%s gào thét"):format(_1) end,
               glowing = function(_1) return ("%s phát sáng"):format(_1) end,
               conspicuous = function(_1) return ("%s nổi bật"):format(_1) end,
               magical = function(_1) return ("%s ma thuật"):format(_1) end,
               enchanted = function(_1) return ("%s phù phép"):format(_1) end,
               mighty = function(_1) return ("%s hùng mạnh"):format(_1) end,
               trustworthy = function(_1) return ("%s đáng tin"):format(_1) end
            }
         }
      },
      level = "#",
      with_parameters = {
         ammo = {
            max = function(_1)
               return ("[Tối đa %s]")
                  :format(_1)
            end,
            text = function(_1)
               return ("có thể nạp %s.")
                  :format(_1)
            end
         },
         attribute = {
            in_food = {
               decreases = function(_1)
                  return ("chứa thứ làm suy giảm %s của bạn.")
                     :format(_1)
               end,
               increases = function(_1)
                  return ("chứa dưỡng chất thiết yếu giúp tăng %s của bạn.")
                     :format(_1)
               end
            },
            other = {
               decreases = function(_1, _2)
                  return ("làm giảm %s đi %s.")
                     :format(_1, _2)
               end,
               increases = function(_1, _2)
                  return ("tăng %s thêm %s.")
                     :format(_1, _2)
               end
            }
         },
         extra_damage = function(_1)
            return ("gây thêm sát thương %s.")
               :format(_1)
         end,
         invokes = function(_1)
            return ("kích hoạt %s.")
               :format(_1)
         end,
         resistance = {
            decreases = function(_1)
               return ("làm yếu khả năng kháng %s.")
                  :format(_1)
            end,
            increases = function(_1)
               return ("ban cho khả năng kháng %s.")
                  :format(_1)
            end
         },
         skill = {
            decreases = function(_1)
               return ("làm giảm kỹ năng %s.")
                  :format(_1)
            end,
            increases = function(_1)
               return ("cải thiện kỹ năng %s.")
                  :format(_1)
            end
         },
         skill_maintenance = {
            in_food = function(_1)
               return ("giúp bạn rèn luyện %s nhanh hơn.")
                  :format(_1)
            end,
            other = function(_1)
               return ("duy trì %s.")
                  :format(_1)
            end
         }
      }
   }
}
