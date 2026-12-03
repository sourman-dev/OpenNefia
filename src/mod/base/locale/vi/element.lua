return {
   element = {
      death = {
         elona = {
            fire = {
               active = function(_1, _2)
                  return ("thiêu %s thành tro.")
                     :format(him(_1))
               end,
               passive = function(_1)
                  return ("%s bị thiêu rụi thành tro.")
                     :format(name(_1))
               end
            },
            cold = {
               active = function(_1, _2)
                  return ("đóng băng %s thành tượng đá.")
                     :format(him(_1))
               end,
               passive = function(_1)
                  return ("%s bị đóng băng và hóa thành tượng đá.")
                     :format(name(_1))
               end
            },
            lightning = {
               active = function(_1, _2)
                  return ("giật điện chết %s.")
                     :format(him(_1))
               end,
               passive = function(_1)
                  return ("%s bị sét đánh trúng và bỏ mạng.")
                     :format(name(_1))
               end
            },
            darkness = {
               active = function(_1, _2)
                  return ("để vực thẳm nuốt chửng %s.")
                     :format(him(_1))
               end,
               passive = function(_1)
                  return ("%s bị bóng tối nuốt chửng.")
                     :format(name(_1))
               end
            },
            mind = {
               active = function(_1, _2)
                  return ("đánh sập hoàn toàn tâm trí %s.")
                     :format(him(_1))
               end,
               passive = function(_1)
                  return ("%s phát điên và tự sát.")
                     :format(name(_1))
               end
            },
            poison = {
               active = function(_1, _2)
                  return ("đầu độc chết %s.")
                     :format(him(_1))
               end,
               passive = function(_1)
                  return ("%s trúng độc mà chết.")
                     :format(name(_1))
               end
            },
            nether = {
               active = function(_1, _2)
                  return ("giam cầm %s vào địa ngục.")
                     :format(him(_1))
               end,
               passive = function(_1)
                  return ("%s rơi xuống địa ngục.")
                     :format(name(_1))
               end
            },
            sound = {
               active = function(_1, _2)
                  return ("nghiền nát %s thành từng nguyên tử.")
                     :format(him(_1))
               end,
               passive = function(_1)
                  return ("%s cộng hưởng rồi vỡ tan tành.")
                     :format(name(_1))
               end
            },
            nerve = {
               active = function(_1, _2)
                  return ("phá hủy dây thần kinh %s.")
                     :format(his(_1))
               end,
               passive = function(_1)
                  return ("%s chết vì u xơ thần kinh.")
                     :format(name(_1))
               end
            },
            chaos = {
               active = function(_1, _2)
                  return ("để hỗn mang nuốt chửng %s.")
                     :format(him(_1))
               end,
               passive = function(_1)
                  return ("%s bị cuốn vào xoáy hỗn mang.")
                     :format(name(_1))
               end
            },
            acid = {
               active = function(_1, _2)
                  return ("cắt %s thành từng dải mỏng.")
                     :format(him(_1))
               end,
               passive = function(_1)
                  return ("%s bị cắt thành từng dải mỏng.")
                     :format(name(_1))
               end
            },
            acid = {
               active = function(_1, _2)
                  return ("làm %s tan chảy.")
                     :format(him(_1))
               end,
               passive = function(_1)
                  return ("%s tan chảy.")
                     :format(name(_1))
               end
            },
            default = {
               active = function(_1, _2)
                  return ("kết liễu %s.")
                     :format(him(_1))
               end,
               passive = function(_1)
                  return ("%s bị giết.")
                     :format(name(_1))
               end
            }
         }
      },
      damage = {
         elona = {
            fire = function(_1)
               return ("%s bị bỏng.")
                  :format(name(_1))
            end,
            cold = function(_1)
               return ("%s bị cóng lạnh.")
                  :format(name(_1))
            end,
            lightning = function(_1)
               return ("%s bị điện giật.")
                  :format(name(_1))
            end,
            darkness = function(_1)
               return ("%s bị thế lực hắc ám đánh trúng.")
                  :format(name(_1))
            end,
            mind = function(_1)
               return ("%s bị đau đầu dữ dội.")
                  :format(name(_1))
            end,
            poison = function(_1)
               return ("%s bị trúng độc.")
                  :format(name(_1))
            end,
            nether = function(_1)
               return ("%s bị luồng khí lạnh địa ngục xuyên thấu.")
                  :format(name(_1))
            end,
            sound = function(_1)
               return ("%s bị choáng váng bởi âm thanh chói tai.")
                  :format(name(_1))
            end,
            nerve = function(_1)
               return ("Thần kinh của %s bị tổn thương.")
                  :format(name(_1))
            end,
            chaos = function(_1)
               return ("%s bị sức mạnh hỗn mang làm bị thương.")
                  :format(name(_1))
            end,
            cut = function(_1)
               return ("%s bị chém đứt da.")
                  :format(name(_1))
            end,
            acid = function(_1)
               return ("%s bị axit ăn mòn.")
                  :format(name(_1))
            end,
            default = function(_1)
               return ("%s bị thương.")
                  :format(name(_1))
            end
         },
         name = {
            elona = {
               fire = "thiêu đốt",
               cold = "băng giá",
               lightning = "lôi điện",
               darkness = "hắc ám",
               mind = "tâm linh",
               poison = "kịch độc",
               nether = "địa ngục",
               sound = "âm vang",
               nerve = "tê liệt",
               chaos = "hỗn mang",
               cut = "sắc bén",
               ether = "Ether",

               fearful = "kinh hãi",
               rotten = "thối rữa",
               silky = "mượt mà",
               starving = "đói khát"
            },
         },
      },
      resist = {
         gain = {
            elona = {
               fire = function(_1)
                  return ("Đột nhiên, %s cảm thấy rất nóng.")
                     :format(name(_1))
               end,
               cold = function(_1)
                  return ("Đột nhiên, %s cảm thấy rất mát mẻ.")
                     :format(name(_1))
               end,
               lightning = function(_1)
                  return ("%s bị giật một luồng điện nhẹ.")
                     :format(name(_1))
               end,
               darkness = function(_1)
                  return ("%s không còn sợ bóng tối nữa.")
                     :format(name(_1))
               end,
               mind = function(_1)
                  return ("Đột nhiên, tâm trí của %s trở nên sáng suốt lạ thường.")
                     :format(name(_1))
               end,
               poison = function(_1)
                  return ("%s giờ đã có kháng thể chống độc.")
                     :format(name(_1))
               end,
               nether = function(_1)
                  return ("%s không còn sợ địa ngục nữa.")
                     :format(name(_1))
               end,
               sound = function(_1)
                  return ("Màng nhĩ của %s trở nên dày hơn.")
                     :format(name(_1))
               end,
               nerve = function(_1)
                  return ("Thần kinh của %s trở nên sắc bén hơn.")
                     :format(name(_1))
               end,
               chaos = function(_1)
                  return ("Đột nhiên, %s thấu hiểu hỗn mang.")
                     :format(name(_1))
               end,
               magic = function(_1)
                  return ("Cơ thể của %s được bao phủ bởi hào quang ma thuật.")
                     :format(name(_1))
               end
            }
         },
         lose = {
            elona = {
               fire = function(_1)
                  return ("%s toát mồ hôi.")
                     :format(name(_1))
               end,
               cold = function(_1)
                  return ("%s run rẩy.")
                     :format(name(_1))
               end,
               lightning = function(_1)
                  return ("%s bị giật mình.")
                     :format(name(_1))
               end,
               darkness = function(_1)
                  return ("Đột nhiên, %s sợ hãi bóng tối.")
                     :format(name(_1))
               end,
               mind = function(_1)
                  return ("Tâm trí của %s trở nên bất ổn.")
                     :format(name(_1))
               end,
               poison = function(_1)
                  return ("%s mất đi kháng thể chống độc.")
                     :format(name(_1))
               end,
               nether = function(_1)
                  return ("%s thấy sợ hãi địa ngục.")
                     :format(name(_1))
               end,
               sound = function(_1)
                  return ("%s trở nên rất nhạy cảm với tiếng ồn.")
                     :format(name(_1))
               end,
               nerve = function(_1)
                  return ("%s trở nên đờ đẫn.")
                     :format(name(_1))
               end,
               chaos = function(_1)
                  return ("%s không còn thấu hiểu hỗn mang nữa.")
                     :format(name(_1))
               end,
               magic = function(_1)
                  return ("Hào quang ma thuật tan biến khỏi cơ thể của %s.")
                     :format(name(_1))
               end
            }
         }
      }
   }
}
