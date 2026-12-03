return {
   effect = {
      elona = {
         bleeding = {
            apply = function(_1)
               return ("%s bắt đầu chảy máu.")
                  :format(name(_1))
            end,
            heal = function(_1)
               return ("Vết thương của %s ngừng chảy máu.")
                  :format(name(_1))
            end,
            indicator = {
               _0 = "Chảy máu",
               _1 = "Chảy máu!",
               _2 = "Xuất huyết"
            },
         },
         blindness = {
            apply = function(_1)
               return ("%s bị mù.")
                  :format(name(_1))
            end,
            heal = function(_1)
               return ("%s đã nhìn thấy lại.")
                  :format(name(_1))
            end,
            indicator = "Bị mù",
         },
         confusion = {
            apply = function(_1)
               return ("%s bị lú lẫn.")
                  :format(name(_1))
            end,
            heal = function(_1)
               return ("%s hết lú lẫn.")
                  :format(name(_1))
            end,
            indicator = "Lú lẫn",
         },
         dimming = {
            apply = function(_1)
               return ("%s trở nên mơ màng.")
                  :format(name(_1))
            end,
            heal = function(_1)
               return ("%s tỉnh táo trở lại.")
                  :format(name(_1))
            end,
            indicator = {
               _0 = "Mơ màng",
               _1 = "Choáng váng",
               _2 = "Bất tỉnh"
            },
         },
         drunk = {
            apply = function(_1)
               return ("%s bị say rượu.")
                  :format(name(_1))
            end,
            heal = function(_1)
               return ("%s đã tỉnh rượu.")
                  :format(name(_1))
            end,
            indicator = "Say rượu",
         },
         fear = {
            apply = function(_1)
               return ("%s trở nên hoảng sợ.")
                  :format(name(_1))
            end,
            heal = function(_1)
               return ("%s đã hết sợ hãi.")
                  :format(name(_1))
            end,
            indicator = "Hoảng sợ",
         },
         insanity = {
            apply = function(_1)
               return ("%s trở nên điên loạn.")
                  :format(name(_1))
            end,
            heal = function(_1)
               return ("%s lấy lại tinh thần.")
                  :format(name(_1))
            end,
            indicator = {
               _0 = "Bất ổn",
               _1 = "Điên loạn",
               _2 = "Hoang tưởng"
            },
         },
         paralysis = {
            apply = function(_1)
               return ("%s bị tê liệt.")
                  :format(name(_1))
            end,
            heal = function(_1)
               return ("%s hết tê liệt.")
                  :format(name(_1))
            end,
            indicator = "Tê liệt",
         },
         poison = {
            apply = function(_1)
               return ("%s bị trúng độc.")
                  :format(name(_1))
            end,
            heal = function(_1)
               return ("%s đã giải độc.")
                  :format(name(_1))
            end,
            indicator = {
               _0 = "Trúng độc",
               _1 = "Độc nặng!"
            },
         },
         sick = {
            apply = function(_1)
               return ("%s ngã bệnh.")
                  :format(name(_1))
            end,
            heal = function(_1)
               return ("%s đã khỏi bệnh.")
                  :format(name(_1))
            end,
            indicator = {
               _0 = "Bị bệnh",
               _1 = "Bệnh nặng"
            },
         },
         sleep = {
            apply = function(_1)
               return ("%s chìm vào giấc ngủ.")
                  :format(name(_1))
            end,
            heal = function(_1)
               return ("%s tỉnh giấc.")
                  :format(name(_1))
            end,
            indicator = {
               _0 = "Ngủ",
               _1 = "Ngủ say"
            },
         },
         choking = {
            indicator = "Nghẹt thở",
         },
         fury = {
            indicator = {
               _0 = "Cuồng nộ",
               _1 = "Điên cuồng"
            }
         },
         gravity = {
            indicator = "Trọng lực",
         },
         wet = {
            indicator = "Bị ướt"
         }
      },
      indicator = {
         burden = {
            _0 = "",
            _1 = "Mang nặng",
            _2 = "Rất nặng!",
            _3 = "Quá tải",
            _4 = "Quá tải!"
         },
         hunger = {
            _0 = "Chết đói!",
            _1 = "Đói lả",
            _2 = "Rất đói!",
            _3 = "Đói",
            _4 = "Đói",
            _5 = "",
            _6 = "",
            _7 = "",
            _8 = "",
            _9 = "",
            _10 = "No bụng",
            _11 = "No căng!",
            _12 = "Bội thực",
         },
         sleepy = {
            _0 = "Buồn ngủ",
            _1 = "Cần ngủ",
            _2 = "Rất cần ngủ!"
         },
         tired = {
            _0 = "Mệt",
            _1 = "Rất mệt",
            _2 = "KIỆT SỨC"
         },
      }
   }
}
