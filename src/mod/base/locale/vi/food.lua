return {
  food = {
    anorexia = {
      develops = function(_1)
        return ("%s mắc chứng biếng ăn.")
          :format(name(_1))
      end,
      recovers_from = function(_1)
        return ("%s đã khỏi chứng biếng ăn.")
          :format(name(_1))
      end
    },
    cook = function(_1, _2, _3)
      return ("Ngươi chế biến %s với %s và làm ra %s.")
        :format(_1, _2, _3)
    end,
    eat_status = {
      bad = function(_1)
        return ("%s thấy khó chịu.")
          :format(name(_1))
      end,
      cursed_drink = function(_1)
        return ("%s thấy bực bội.")
          :format(name(_1))
      end,
      good = function(_1)
        return ("%s thấy dễ chịu.")
          :format(name(_1))
      end
    },
    eating_message = {
      bloated = {
        "Phù! Ngươi no căng bụng rồi.",
        "Ngươi chưa bao giờ ăn nhiều đến thế!",
        "Bụng ngươi no đến không tưởng!"
      },
      hungry = {
        "Ngươi vẫn hơi đói.",
        "Chưa đủ...",
        "Ngươi muốn ăn thêm.",
        "Bụng ngươi vẫn còn lưng lửng."
      },
      normal = {
        "Ngươi vẫn ăn thêm được.",
        "Ngươi vỗ nhẹ lên bụng.",
        "Ngươi đã đỡ đói một chút."
      },
      satisfied = {
        "Ngươi thấy thỏa mãn!",
        "Bữa ăn thịnh soạn này làm ngươi no nê.",
        "Ngươi đã ăn một bữa ra trò!",
        "Ngươi hài lòng xoa bụng."
      },
      starving = {
        "Chẳng thấm vào đâu so với cơn đói!",
        "Chỉ kéo dài sự sống thêm vài giây.",
        "Trống rỗng! Bụng ngươi vẫn trống rỗng!"
      },
      very_hungry = {
        "Không, hoàn toàn chẳng đủ chút nào.",
        "Ngươi vẫn thấy đói cồn cào.",
        "Ngươi chưa thấy no chút nào."
      }
    },
    effect = {
      ability = {
        deteriorates = function(_1, _2)
          return ("%s của %s bị suy giảm.")
            :format(_2, name(_1))
        end,
        develops = function(_1, _2)
          return ("%s của %s phát triển.")
            :format(_2, name(_1))
        end
      },
      sustains_growth = function(_1, _2)
        return ("%s của %s bước vào giai đoạn phát triển nhanh.")
          :format(_2, name(_1))
      end,
      fairy_seed = function(_1, _2)
        return ("\"Ọe-ọc!\" %s nôn ra %s.")
          :format(name(_1), _2)
      end,
      uncooked_message = { "Vị cũng không đến nỗi tệ nhưng...", "Món ăn nhạt nhẽo quá." },
      corpse = {
        alien = function(_1)
          return ("Có thứ gì đó chui vào cơ thể của %s.")
            :format(name(_1))
        end,
        at = "Ngươi cả gan ăn @...",
        beetle = "Hương vị đầy uy lực!",
        calm = function(_1)
          return ("Ăn món này mang lại cho %s sự bình yên trong tâm hồn.")
            :format(name(_1))
        end,
        cat = "Sao ngươi nỡ ăn thịt mèo chứ!!",
        chaos_cloud = function(_1)
          return ("%s bị rung chuyển bởi sức mạnh hỗn mang.")
            :format(name(_1))
        end,
        cupid_of_love = function(_1)
          return ("%s cảm thấy tình yêu dâng trào!")
            :format(name(_1))
        end,
        deformed_eye = "Vị của nó thật sự rất kỳ quái.",
        ether = function(_1)
          return ("Ether làm tha hóa cơ thể của %s.")
            :format(name(_1))
        end,
        ghost = "Món này tốt cho ý chí của ngươi.",
        giant = "Món này tốt cho sức chịu đựng của ngươi.",
        grudge = function(_1)
          return ("Bụng của %s có gì đó không ổn...")
            :format(name(_1))
        end,
        guard = "Lính canh căm ghét ngươi.",
        holy_one = function(_1)
          return ("%s cảm thấy như mình đã bị vấy bẩn.")
            :format(name(_1))
        end,
        horse = "Thịt ngựa! Thật bổ dưỡng.",
        imp = "Món này tốt cho ma thuật của ngươi.",
        insanity = "Điên loạn tột độ!",
        iron = function(_1)
          return ("Cứng quá! Dạ dày của %s gào thét.")
            :format(name(_1))
        end,
        lightning = function(_1)
          return ("Thần kinh của %s bị tổn thương.")
            :format(name(_1))
        end,
        mandrake = function(_1)
          return ("%s được kích thích bởi ma lực.")
            :format(name(_1))
        end,
        poisonous = "Á! Có độc!",
        putit = function(_1)
          return ("Da của %s trở nên mịn màng.")
            :format(name(_1))
        end,
        quickling = function(_1)
          return ("Ồ, %s trở nên nhanh hơn hẳn!")
            :format(name(_1))
        end,
        rotten_one = "Tất nhiên rồi, nó thối rữa mất rồi! Ọe...",
        strength = "Món này tốt cho sức mạnh của ngươi.",
        troll = "Thịt troll. Chắc hẳn rất bổ cho cơ thể ngươi.",
        vesda = function(_1)
          return ("Cơ thể của %s bùng cháy trong giây lát.")
            :format(name(_1))
        end
      },
      fortune_cookie = function(_1)
        return ("%s đọc tờ giấy tiên tri.")
          :format(name(_1))
      end,
      herb = {
        alraunia = "Nội tiết tố của ngươi được kích hoạt.",
        curaria = "Thảo dược này tiếp thêm sinh lực cho ngươi.",
        mareilon = "Ngươi cảm thấy ma lực tuôn trào bên trong cơ thể.",
        morgia = "Ngươi cảm thấy sức mạnh dâng trào khắp cơ thể.",
        spenseweed = "Ngươi cảm thấy giác quan của mình sắc bén hơn."
      },
      kagami_mochi = "Món ăn mang lại điềm lành!",
      human = {
        delicious = "Ngon tuyệt!",
        dislike = "Áaa! Đây là thịt người!",
        like = "Đúng món thịt người khoái khẩu của ngươi!",
        would_have_rather_eaten = "Giá mà được ăn thịt người thì hơn."
      },
      little_sister = function(_1)
        return ("%s tiến hóa.")
          :format(name(_1))
      end,
      poisoned = {
        dialog = { "Áaaaa...!", "Hự!" },
        text = function(_1)
          return ("Có độc! %s quằn quại đau đớn!")
            :format(name(_1))
        end
      },
      quality = {
        bad = { "Chà, món này hại bụng lắm đây!", "Ọe! Ghê quá!", "Vị kinh khủng khiếp!!" },
        delicious = { "Tuyệt! Món ăn xuất sắc!", "Ngon! Ngon tuyệt cú mèo!", "Ngon như trên thiên đường!" },
        good = { "Ăn cũng ngon.", "Bữa ăn khá ổn." },
        great = { "Ngon tuyệt!", "Chà, hương vị thật tuyệt!", "Ăn rất ngon!" },
        so_so = { "Ừm, vị cũng bình thường.", "Vị không đến nỗi tệ." }
      },
      raw_glum = function(_1)
        return ("%s trông ủ rũ.")
          :format(name(_1))
      end,
      rotten = "Ọe! Thức ăn thối rồi!",
      sisters_love_fueled_lunch = function(_1)
        return ("Trái tim của %s ấm áp hẳn lên.")
          :format(name(_1))
      end,
      spiked = {
        other = {
          function(_1)
            return ("%s thở hổn hển: \"T-Tôi thấy... lạ quá...\"")
              :format(name(_1))
          end,
          function(_1)
            return ("%s thở dốc: \"Ư... ư... Cảm giác này là sao...\"")
              :format(name(_1))
          end
        },
        self = "Ngươi thấy rạo rực!"
      }
    },
    hunger_status = {
      hungry = { "Ngươi bắt đầu thấy đói.", "Ngươi thấy đói.", "Giờ ăn gì đây nhỉ?" },
      starving = { "Ngươi đang chết đói!", "Ngươi sắp chết vì đói rồi." },
      very_hungry = { "Cơn đói làm ngươi hoa mắt.", "Ngươi PHẢI ăn gì đó ngay bây giờ." }
    },
    mochi = {
      chokes = function(_1)
        return ("%s bị nghẹn bánh mochi!")
          :format(name(_1))
      end,
      dialog = "Ưm-hm"
    },
    names = {
      elona = {
        meat = {
          _1 = function(_1)
            return ("thịt %s kinh dị")
              :format(_1)
          end,
          _2 = function(_1)
            return ("thịt %s cháy đen")
              :format(_1)
          end,
          _3 = function(_1)
            return ("thịt %s quay")
              :format(_1)
          end,
          _4 = function(_1)
            return ("thịt %s chiên giòn")
              :format(_1)
          end,
          _5 = function(_1)
            return ("thịt %s xiên nướng")
              :format(_1)
          end,
          _6 = function(_1)
            return ("bánh khoai thịt %s")
              :format(_1)
          end,
          _7 = function(_1)
            return ("bánh mì kẹp thịt %s")
              :format(_1)
          end,
          _8 = function(_1)
            return ("thịt %s tẩm bột chiên")
              :format(_1)
          end,
          _9 = function(_1)
            return ("bít tết %s")
              :format(_1)
          end,
          default_origin = "quái thú",
          uncooked_message = "Ọe... Thịt sống...",
        },
        vegetable = {
          _1 = function(_1)
            return ("đồ thừa %s")
              :format(_1)
          end,
          _2 = function(_1)
            return ("%s bốc mùi")
              :format(_1)
          end,
          _3 = function(_1)
            return ("xà lách %s")
              :format(_1)
          end,
          _4 = function(_1)
            return ("%s xào")
              :format(_1)
          end,
          _5 = function(_1)
            return ("%s cuộn")
              :format(_1)
          end,
          _6 = function(_1)
            return ("%s chiên tempura")
              :format(_1)
          end,
          _7 = function(_1)
            return ("%s đút lò phô mai")
              :format(_1)
          end,
          _8 = function(_1)
            return ("thịt hầm %s")
              :format(_1)
          end,
          _9 = function(_1)
            return ("cà ri %s")
              :format(_1)
          end,
          default_origin = "rau củ"
        },
        fruit = {
          _1 = function(_1)
            return ("%s nguy hiểm")
              :format(_1)
          end,
          _2 = function(_1)
            return ("%s đáng ngờ")
              :format(_1)
          end,
          _3 = function(_1)
            return ("xà lách thạch %s")
              :format(_1)
          end,
          _4 = function(_1)
            return ("bánh pudding %s")
              :format(_1)
          end,
          _5 = function(_1)
            return ("kem tuyết %s")
              :format(_1)
          end,
          _6 = function(_1)
            return ("kem %s")
              :format(_1)
          end,
          _7 = function(_1)
            return ("bánh kếp %s")
              :format(_1)
          end,
          _8 = function(_1)
            return ("bánh hoa quả %s")
              :format(_1)
          end,
          _9 = function(_1)
            return ("parfait thượng hạng %s")
              :format(_1)
          end,
          default_origin = "trái cây"
        },
        sweet = {
          _1 = function(_1)
            return ("%s nát bét")
              :format(_1)
          end,
          _2 = function(_1)
            return ("%s gớm ghiếc")
              :format(_1)
          end,
          _3 = function(_1)
            return ("bánh quy %s")
              :format(_1)
          end,
          _4 = function(_1)
            return ("thạch %s")
              :format(_1)
          end,
          _5 = function(_1)
            return ("bánh nướng %s")
              :format(_1)
          end,
          _6 = function(_1)
            return ("bánh bao ngọt %s")
              :format(_1)
          end,
          _7 = function(_1)
            return ("bánh su kem %s")
              :format(_1)
          end,
          _8 = function(_1)
            return ("bánh ngọt %s")
              :format(_1)
          end,
          _9 = function(_1)
            return ("bánh sô-cô-la Sachertorte %s")
              :format(_1)
          end,
          default_origin = "kẹo"
        },
        pasta = {
          _1 = function(_1)
            return ("%s đầy rủi ro")
              :format(_1)
          end,
          _2 = function(_1)
            return ("%s nhão nhoét")
              :format(_1)
          end,
          _3 = "mì trộn xà lách",
          _4 = "mì udon",
          _5 = "mì soba",
          _6 = "mì Ý peperoncino",
          _7 = "mì Ý sốt kem carbonara",
          _8 = "mì ramen",
          _9 = "mì Ý thịt bằm",
          default_origin = "mì",
          uncooked_message = "Ừm... Món này cần phải nấu chín.",
        },
        fish = {
          _1 = function(_1)
            return ("%s ăn thừa")
              :format(_1)
          end,
          _2 = function(_1)
            return ("%s toàn xương")
              :format(_1)
          end,
          _3 = function(_1)
            return ("%s chiên")
              :format(_1)
          end,
          _4 = function(_1)
            return ("%s kho")
              :format(_1)
          end,
          _5 = function(_1)
            return ("súp %s")
              :format(_1)
          end,
          _6 = function(_1)
            return ("%s chiên tempura")
              :format(_1)
          end,
          _7 = function(_1)
            return ("xúc xích %s")
              :format(_1)
          end,
          _8 = function(_1)
            return ("sashimi %s")
              :format(_1)
          end,
          _9 = function(_1)
            return ("sushi %s")
              :format(_1)
          end,
          default_origin = "cá"
        },
        bread = {
          _1 = function(_1)
            return ("%s đáng sợ")
              :format(_1)
          end,
          _2 = function(_1)
            return ("%s cứng như đá")
              :format(_1)
          end,
          _3 = "bánh mì óc chó",
          _4 = "bánh táo",
          _5 = "bánh mì kẹp",
          _6 = "bánh sừng bò",
          _7 = "bánh mì kẹp khoai chiên",
          _8 = "bánh mì sô-cô-la babka",
          _9 = "bánh mì dưa lưới",
          default_origin = "bánh mì",
          uncooked_message = "Vị như... bột khô...",
        },
        egg = {
          _1 = function(_1)
            return ("trứng %s kinh dị")
              :format(_1)
          end,
          _2 = function(_1)
            return ("trứng %s chín quá")
              :format(_1)
          end,
          _3 = function(_1)
            return ("trứng %s chiên")
              :format(_1)
          end,
          _4 = function(_1)
            return ("bánh mì nướng trứng %s")
              :format(_1)
          end,
          _5 = function(_1)
            return ("trứng %s lòng đào")
              :format(_1)
          end,
          _6 = function(_1)
            return ("súp trứng %s")
              :format(_1)
          end,
          _7 = function(_1)
            return ("phô mai %s ủ lâu năm")
              :format(_1)
          end,
          _8 = function(_1)
            return ("bánh phô mai %s")
              :format(_1)
          end,
          _9 = function(_1)
            return ("trứng cuộn %s")
              :format(_1)
          end,
          default_origin = "động vật"
        }
      }
    },
    not_affected_by_rotten = function(_1)
      return ("Nhưng bụng của %s chẳng hề hấn gì.")
        :format(name(_1))
    end,
    passed_rotten = { "Ọe!!", "....!!", "C-Cái gì...", "Ngươi trêu ta đấy à?", "Đồ ngốc!" },
    spits_alien_children = function(_1)
      return ("%s nôn ra lũ nhóc ngoài hành tinh từ cơ thể!")
        :format(name(_1))
    end,
    vomits = function(_1)
      return ("%s nôn mửa.")
        :format(name(_1))
    end
  }
}
