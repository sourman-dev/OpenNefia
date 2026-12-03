return {
   death_by = {
      chara = {
         death_cause = function(_1)
            return ("bị %s hạ sát")
               :format(basename(_1))
         end,
         destroyed = {
            active = function(_1, _2)
               return ("nghiền nát %s.")
                  :format(him(_1))
            end,
            passive = function(_1)
               return ("%s đã bị hạ sát.")
                  :format(name(_1))
            end
         },
         killed = {
            active = function(_1, _2)
               return ("kết liễu %s.")
                  :format(him(_1))
            end,
            passive = function(_1)
               return ("%s đã bỏ mạng.")
                  :format(name(_1))
            end
         },
         minced = {
            active = function(_1, _2)
               return ("băm nát %s.")
                  :format(him(_1))
            end,
            passive = function(_1)
               return ("%s bị băm nhuyễn.")
                  :format(name(_1))
            end
         },
         transformed_into_meat = {
            active = function(_1, _2)
               return ("chặt %s thành từng khúc thịt.")
                  :format(him(_1))
            end,
            passive = function(_1)
               return ("%s bị biến thành mấy khúc thịt.")
                  :format(name(_1))
            end
         }
      },
      other = {
         _1 = {
            death_cause = "sập bẫy mà chết",
            text = function(_1)
               return ("%s dính bẫy và bỏ mạng.")
                  :format(name(_1))
            end
         },
         _11 = {
            death_cause = "bị bàn tay vô hình ám sát",
            text = function(_1)
               return ("%s bị bàn tay vô hình ám sát.")
                  :format(name(_1))
            end
         },
         _12 = {
            death_cause = "chết vì ngộ độc thực phẩm",
            text = function(_1)
               return ("%s chết vì ngộ độc thực phẩm.")
                  :format(name(_1))
            end
         },
         _13 = {
            death_cause = "chết vì mất máu",
            text = function(_1)
               return ("%s chết vì mất quá nhiều máu.")
                  :format(name(_1))
            end
         },
         _14 = {
            death_cause = "chết vì bệnh Ether",
            text = function(_1)
               return ("%s chết vì bệnh Ether.")
                  :format(name(_1))
            end
         },
         _15 = {
            death_cause = "tan chảy",
            text = function(_1)
               return ("%s tan chảy thành nước.")
                  :format(name(_1))
            end
         },
         _16 = {
            death_cause = "tự sát",
            text = function(_1)
               return ("%s vỡ tan tành.")
                  :format(name(_1))
            end
         },
         _17 = {
            death_cause = "chết vì bom nguyên tử",
            text = function(_1)
               return ("%s bị thổi bay thành nguyên tử.")
                  :format(name(_1))
            end
         },
         _18 = {
            death_cause = "bước vào trinh nữ sắt mà chết",
            text = function(_1)
               return ("%s bước vào trinh nữ sắt và bỏ mạng.")
                  :format(name(_1))
            end
         },
         _19 = {
            death_cause = "lên máy chém",
            text = function(_1)
               return ("%s bị đưa lên máy chém và chết.")
                  :format(name(_1))
            end
         },
         _2 = {
            death_cause = "tan xác vì phản chấn ma thuật",
            text = function(_1)
               return ("%s chết vì cạn kiệt ma lực quá độ.")
                  :format(name(_1))
            end
         },
         _20 = {
            death_cause = "treo cổ tự sát",
            text = function(_1)
               return ("%s tự treo cổ kết liễu đời mình.")
                  :format(name(_1))
            end
         },
         _21 = {
            death_cause = "nghẹn bánh mochi mà chết",
            text = function(_1)
               return ("%s bị nghẹn bánh mochi mà chết.")
                  :format(name(_1))
            end
         },
         _3 = {
            death_cause = "chết đói",
            text = function(_1)
               return ("%s chết vì kiệt sức đói khát.")
                  :format(name(_1))
            end
         },
         _4 = {
            death_cause = "chết thảm vì trúng độc",
            text = function(_1)
               return ("%s chết vì trúng độc.")
                  :format(name(_1))
            end
         },
         _5 = {
            death_cause = "chết vì lời nguyền",
            text = function(_1)
               return ("%s chết vì lời nguyền.")
                  :format(name(_1))
            end
         },
         _6 = {
            backpack = "ba lô",
            death_cause = function(_1)
               return ("bị %s đè bẹp")
                  :format(_1)
            end,
            text = function(_1, _2)
               return ("%s bị %s đè bẹp.")
                  :format(name(_1), _2)
            end
         },
         _7 = {
            death_cause = "ngã cầu thang mà chết",
            text = function(_1)
               return ("%s trượt chân ngã cầu thang và tử vong.")
                  :format(name(_1))
            end
         },
         _8 = {
            death_cause = "bị khán giả đánh chết",
            text = function(_1)
               return ("%s bị khán giả nổi giận đánh chết.")
                  :format(name(_1))
            end
         },
         _9 = {
            death_cause = "chết cháy hóa thành tro",
            text = function(_1)
               return ("%s bị thiêu rụi thành tro.")
                  :format(name(_1))
            end
         }
      }
   }
}
