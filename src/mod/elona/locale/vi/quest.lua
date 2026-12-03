local quest = {
   cook = {
      detail = function(params)
         return ("Giao %s cho khách hàng.")
            :format(params.objective)
      end,

      food_type = {
         elona = {
            meat = {
               _0 = {
                  title = "Tiệc chiêu đãi.",
                  desc = function(player, speaker, params)
                     return ("Tối nay chúng tôi tổ chức tiệc chiêu đãi rất quan trọng. Khách khứa phải được hài lòng và cảm thấy sang trọng. Hãy chuẩn bị %s và %s sẽ thuộc về bạn.")
                        :format(params.objective, params.reward)
                  end,
               },
            },
            vegetable = {
               _0 = {
                  title = "Đang ăn kiêng",
                  desc = function(player, speaker, params)
                     return ("Rau củ là phần thiết yếu của chế độ ăn lành mạnh. Nấu %s giúp tôi nhé. Thù lao của bạn là %s.")
                        :format(params.objective, params.reward)
                  end,
               },
            },
            fruit = {
               _0 = {
                  title = "Tiệc cocktail!",
                  desc = function(player, speaker, params)
                     return ("Chạy việc vặt giúp chúng tôi và kiếm %s nào. Chúng tôi cần một món ăn kèm hấp dẫn cho tiệc cocktail. %s nghe cũng ổn đấy.")
                        :format(params.reward, params.objective)
                  end,
               },
            },
            sweet = {
               _0 = {
                  title = "Ngọt ngào quá.",
                  desc = function(player, speaker, params)
                     return ("Tôi thích bánh kẹo hơn đồ uống có cồn. Muốn nhận %s ư? Đưa %s đây!")
                        :format(params.reward, params.objective)
                  end,
               },
            },
            pasta = {
               _0 = {
                  title = "Tôi mê mì!",
                  desc = function(player, speaker, params)
                     return ("Tôi mê mì lắm! Có ai lại ghét mì chứ? Tôi muốn ăn %s ngay bây giờ! Thù lao à? Tất nhiên có. %s được chứ? ")
                        :format(params.objective, params.reward)
                  end,
               }
            },
            fish = {
               _0 = {
                  title = "Khẩu vị kén chọn.",
                  desc = function(player, speaker, params)
                     return ("Lũ trẻ nhà tôi chẳng chịu ăn cá. Khổ tâm quá đi. Tôi sẽ thưởng %s cho ai làm món %s ngon đến mức dẹp tan thói kén ăn của chúng!")
                        :format(params.reward, params.objective)
                  end,
               },
            },
            bread = {
               _0 = {
                  title = "Đi dã ngoại.",
                  desc = function(player, speaker, params)
                     return ("Nói trước là thù lao tối đa %s thôi nhé? Con tôi cần %s cho buổi dã ngoại ngày mai. Làm ơn nhanh lên.")
                        :format(params.reward, params.objective)
                  end,
               },
            },
            egg = {
               _0 = {
                  title = "Công thức mới!",
                  desc = function(player, speaker, params)
                     return ("Là một bậc thầy nấu nướng, tôi luôn háo hức học công thức mới. Mang cho tôi %s và tôi sẽ trả bạn %s.")
                        :format(params.objective, params.reward)
                  end,
               },
            }
         },
      },
      general = {
         _0 = {
            title = "Cái bụng của tôi!",
            desc = function(player, speaker, params)
               return ("Bụng tôi réo như sắp chết đói đến nơi rồi. Bạn mang thứ gì lấp đầy con thú này được không? Chắc %s là đủ đấy. Tôi sẽ trả %s làm thù lao.")
                  :format(params.objective, params.reward)
            end,
         },
      }
   },
   collect = {
      target_in = function(_0)
         return ("mục tiêu ở %s")
            :format(_0)
      end,
      detail = function(params)
         return ("Lấy %s từ %s cho khách hàng.")
            :format(params.item_name, params.target_name)
      end,

      _0 = {
         title = "Tôi muốn thứ đó!",
         desc = function(player, speaker, params)
            return ("Bạn có thấy %s sở hữu %s không? Tôi muốn nó! Tôi muốn nó! Bằng mọi cách hãy lấy nó về cho tôi! Tôi sẽ trả bạn %s.")
               :format(params.target_name, params.item_name, params.reward)
         end,
      },
   },
   conquer = {
      unknown_monster = "quái vật lạ",
      detail = function(params)
         return ("Tiêu diệt %s.")
            :format(params.objective)
      end,

      _0 = {
         title = "Thử thách",
         desc = function(player, speaker, params)
            return ("Chỉ những nhà thám hiểm dày dạn mới nên nhận việc này. Một biến thể đặc biệt của %s đã xuất hiện gần thị trấn. Hãy tiêu diệt con quái vật này và chúng tôi sẽ thưởng %s. Đây không phải nhiệm vụ tầm thường đâu. Cấp độ của nó ước chừng khoảng %s.")
               :format(params.objective, params.reward, params.enemy_level)
         end,
      },
   },
   escort = {
      detail = function(params)
         return ("Hộ tống khách hàng tới %s.")
            :format(params.map)
      end,

      type = {
         protect = {
            _0 = {
               title = "Người đẹp và quái vật",
               desc = function(player, speaker, params)
                  return ("Nhan sắc tuyệt trần đúng là cái tội... Bạn gái tôi đang bị người yêu cũ bám đuôi và cần người hộ tống. Nếu bạn đưa cô ấy tới %s an toàn, tôi sẽ trả %s. Làm ơn, hãy bảo vệ cô ấy khỏi tên quái thú đó.")
                     :format(params.map, params.reward)
               end,
            },
         },
         poison = {
            _0 = {
               title = "Trước khi quá muộn.",
               desc = function(player, speaker, params)
                  return ("Chuyện kinh khủng xảy ra rồi! Bố tôi trúng phải kịch độc. Nhanh lên! Xin hãy đưa ông ấy tới chỗ bác sĩ ở %s. Tôi sẽ gửi bạn %s nếu thành công!")
                     :format(params.map, params.reward)
               end,
            },
         },
         deadline = {
            _0 = {
               title = "Cần hộ tống.",
               desc = function(player, speaker, params)
                  return ("Chúng tôi có vị khách cần bí mật tới %s vì vài lý do riêng. Chúng tôi đề nghị mức thưởng %s nếu bạn hộ tống người này thành công.")
                     :format(params.map, params.reward)
               end,
            },
         }
      }
   },
   harvest = {
      detail = function(params)
         return ("Thu hoạch nặng %s.")
            :format(params.required_weight)
      end,

      _0 = {
         title = "Mùa thu hoạch.",
         desc = function(player, speaker, params)
            return ("Cuối cùng mùa thu hoạch cũng đã tới. Một mình tôi không tài nào xoay xở hết được. Bạn sẽ nhận %s nếu thu hoạch đủ lượng nông sản nặng %s.")
               :format(params.reward, params.required_weight)
         end,
      },
   },
   hunt = {
      detail = "Tiêu diệt quái vật.",

      _0 = {
         title = "Săn quái.",
         desc = function(player, speaker, params)
            return ("Lũ sinh vật bẩn thỉu đang sinh sôi trong khu rừng gần thành phố. Tôi sẽ trả %s nếu bạn dọn sạch chúng.")
               :format(params.reward)
         end,
      },
   },
   huntex = {
      detail = "Tiêu diệt quái vật",

      _0 = {
         title = "Hoảng loạn.",
         desc = function(player, speaker, params)
            return ("Cứu với! Thị trấn chúng tôi đang bị bao vây bởi vài phân loài %s ước chừng quanh cấp %s. Hãy tiêu diệt toàn bộ và tôi sẽ thay mặt toàn thể cư dân thưởng cho bạn %s.")
               :format(params.objective, params.enemy_level, params.reward)
         end,
      },
   },
   party = {
      points = function(_0)
         return ("%s điểm")
            :format(_0)
      end,
      detail = function(params)
         return ("Đạt %s.")
            :format(params.required_points)
      end,

      _0 = {
         title = "Giờ tiệc tùng!",
         desc = function(player, speaker, params)
            return ("Hôm nay tôi mở tiệc lớn. Rất nhiều nhân vật nổi tiếng sẽ tham dự nên tôi cần người mua vui cho họ. Nếu bạn đạt được %s, tôi sẽ thưởng một đồng bạch kim. Chắc chắn bạn cũng sẽ kiếm bộn tiền boa trong lúc làm việc đấy.")
               :format(params.required_points)
         end,
      },
   },
   supply = {
      detail = function(params)
         return ("Giao %s cho khách hàng.")
            :format(params.objective)
      end,

      _0 = {
         title = "Sinh nhật.",
         desc = function(player, speaker, params)
            return ("Tôi muốn tặng con mình %s làm quà sinh nhật. Nếu bạn gửi được món này cho tôi, tôi sẽ trả %s.")
               :format(params.objective, params.reward)
         end,
      },
   },
   deliver = {
      detail = function(params)
         return ("Giao %s cho %s sống tại %s.")
            :format(params.item_name, params.target_name, params.map)
      end,

      elona = {
         spellbook = {
            _0 = {
               title = "Giao sách.",
               desc = function(player, speaker, params)
                  return ("Bạn có thể chuyển %s cho người tên %s sống tại %s không? Tôi sẽ trả bạn %s.")
                     :format(params.item_name, params.target_name, params.map, params.reward)
               end,
            },
         },
         furniture = {
            _0 = {
               title = "Món quà.",
               desc = function(player, speaker, params)
                  return ("Chú %s của tôi vừa xây nhà ở %s và tôi định gửi tặng %s. Thù lao là %s.")
                     :format(params.target_name, params.map, params.item_name, params.reward)
               end,
            },
         },
         junk = {
            _0 = {
               title = "Nhà sinh thái học.",
               desc = function(player, speaker, params)
                  return ("Bạn tôi ở %s đang thu thập phế liệu. Tên anh ấy là %s. Nếu bạn có dịp ghé %s, nhờ bạn đưa giúp anh ấy %s nhé? Tôi sẽ trả bạn %s.")
                     :format(params.map, params.target_name, params.map, params.item_name, params.reward)
               end,
            },
         },
         ore = {
            _0 = {
               title = "Món quà nhỏ.",
               desc = function(player, speaker, params)
                  return ("Để minh chứng cho tình bạn lâu bền, tôi quyết định tặng %s cho %s sống tại %s. Tôi sẽ chuẩn bị %s làm thù lao cho bạn.")
                     :format(params.item_name, params.target_name, params.map, params.reward)
               end,
            },
         },
      },
   }
}

return {
   quest = {
      types = {
         elona = quest
      },
      reward = {
         elona = {
            wear = "trang bị",
            magic = "đồ ma thuật",
            armor = "giáp",
            weapon = "vũ khí",
            supply = "quặng",
            furniture = "đồ nội thất" -- TODO unused?
         }
      }
   }
}
