return {
   activity = {
      default_verb = "hành động hiện tại",
      _ = {
         elona = {
            eating = {
               verb = "đang ăn",
            },
            reading_spellbook = {
               verb = "đang đọc",
            },
            reading_ancient_book = {
               verb = "đang đọc",
            },
            traveling = {
               verb = "đang di chuyển",
            },
            resting = {
               verb = "đang nghỉ ngơi",
            },
            mining = {
               verb = "đang đào mỏ",
            },
            performing = {
               verb = "đang biểu diễn",
            },
            fishing = {
               verb = "đang câu cá",
            },
            digging_spot = {
               verb = "đang thu thập nguyên liệu",
            },
            searching = {
               verb = "đang tìm kiếm",
            },
            general = {
               verb = "hành động hiện tại",
            },
            sex = {
               verb = "hành động hiện tại",
            },
            blending = {
               verb = "hành động hiện tại",
            },
         },
      },

    cancel = {
      item = function(_1)
  return ("%s hủy bỏ hành động %s.")
  :format(name(_1), his(_1))
end,
      normal = function(_1, _2)
  return ("%s ngừng %s.")
  :format(name(_1), _2)
end,
      prompt = function(_1)
  return ("Ngươi có muốn hủy %s không? ")
  :format(_1)
end
    },
    construct = {
      finish = function(_1)
  return ("Ngươi xây dựng xong %s.")
  :format(_1)
end,
      start = function(_1)
  return ("Ngươi bắt đầu xây dựng %s.")
  :format(_1)
end
    },
    dig_mining = {
      fail = "Đau lưng quá... Ngươi bỏ cuộc không đào nữa.",
      finish = {
        find = "Ngươi tìm thấy thứ gì đó trong đống đá vụn.",
        wall = "Ngươi đã đào xong bức tường."
      },
      start = {
        hard = "Mấy bức tường này trông cứng đấy!",
        spot = "Ngươi bắt đầu khai thác mỏ khoáng.",
        wall = "Ngươi bắt đầu đào tường."
      }
    },
    dig_spot = {
      finish = "Ngươi đã đào xong.",
      something_is_there = "*cạch* ...có thứ gì đó ở đây!",
      sound = { "*cạch*", "*chát*", "*bịch*", "*keng*", "*phù*" },
      start = {
        global = "Ngươi bắt đầu đào đất.",
        other = "Ngươi bắt đầu đào chỗ này."
      }
    },
    eat = {
      finish = function(_1, _2)
  return ("%s đã ăn xong %s.")
  :format(name(_1), _2)
end,
      start = {
        in_secret = function(_1, _2)
  return ("%s lén lút bắt đầu ăn %s.")
  :format(name(_1), _2)
end,
        mammoth = "Cùng đánh chén voi ma mút nào.",
        normal = function(_1, _2)
  return ("%s bắt đầu ăn %s.")
  :format(name(_1), _2)
end
      }
    },
    fishing = {
      fail = "Thật tốn thời gian...",
      get = function(_1)
  return ("Ngươi câu được %s!")
  :format(_1)
end,
      start = "Ngươi bắt đầu câu cá."
    },
    guillotine = "Bất ngờ, máy chém được kích hoạt.",
    harvest = {
       start = function(_1)
  return ("Ngươi bắt đầu hái %s.")
  :format(_1)
end,
      finish = function(_1, _2)
  return ("Ngươi thu hoạch %s. (%s)")
  :format(_1, _2)
end,
      sound = { "*xào xạc*", "*kéo*", "*bịch*", "*rầm*", "*hổn hển*" }
    },
    iron_maiden = "Bất ngờ, trinh nữ sắt đổ ập về phía trước.",
    material = {
      digging = {
        fails = "Ngươi khai thác thất bại.",
        no_more = "Quanh đây không còn quặng nữa."
      },
      fishing = {
        fails = "Ngươi câu thất bại.",
        no_more = "Con suối đã cạn."
      },
      get = function(_1, _2, _3)
  return ("Ngươi %s %s %s.")
  :format(_1, _2, _3)
end,
      get_verb = {
        dig_up = "đào được",
        find = "tìm thấy",
        fish_up = "câu được",
        get = "nhận được",
        harvest = "thu hoạch được"
      },
      harvesting = {
        no_more = "Quanh đây không còn cây nữa."
      },
      lose = function(_1, _2)
  return ("Ngươi làm mất %s %s.")
  :format(_1, _2)
end,
      lose_total = function(_1)
  return ("(Còn lại %s mảnh) ")
  :format(_1)
end,
      searching = {
        fails = "Ngươi tìm kiếm thất bại.",
        no_more = "Không thể tìm thấy gì nữa."
      },
      start = "Ngươi bắt đầu lục tìm chỗ này."
    },
    perform = {
      dialog = {
        angry = { "La ó đi!", "Câm ngay!", "Ngươi đang làm cái quái gì vậy!", "Đánh như hạch." },
        disinterest = { "Chán phèo.", "Bài này nghe rồi.", "Lại bài này nữa à?" },
        interest = { function(_1)
  return ("%s vỗ tay.")
  :format(name(_1))
end, function(_1, _2)
  return ("%s thích thú thưởng thức tiếng đàn của %s.")
  :format(name(_1), name(_2))
end, "Tuyệt vời!", "Bài hát hay đấy.", "Ngầu quá!", function(_1)
  return ("%s phấn khích ra mặt!")
  :format(name(_1))
end }
      },
      gets_angry = function(_1)
  return ("%s nổi giận.")
  :format(name(_1))
end,
      quality = {
        _0 = "Thật phí thời gian.",
        _1 = "Hầu như chẳng ai thèm để ý đến ngươi.",
        _2 = "Ngươi cần luyện tập thêm nhiều.",
        _3 = "Ngươi kết thúc màn biểu diễn.",
        _4 = "Không ổn rồi.",
        _5 = "Mọi người có vẻ thích màn biểu diễn của ngươi.",
        _6 = "Màn biểu diễn của ngươi thành công tốt đẹp.",
        _7 = "Tuyệt vời!",
        _8 = "Biểu diễn xuất sắc. Mọi người reo hò cổ vũ ngươi.",
        _9 = "Một sân khấu huyền thoại!"
      },
      sound = {
        cha = "*Tưng*",
        random = { "*Tích*", "*Tùng*", "*La la*" }
      },
      start = function(_1, _2)
  return ("%s bắt đầu chơi %s.")
  :format(name(_1), _2)
end,
      throws_rock = function(_1)
  return ("%s ném một hòn đá.")
  :format(name(_1))
end,
      tip = function(_1, _2)
  return ("Khán giả thưởng cho %s tổng cộng %s đồng vàng.")
  :format(name(_1), _2)
end
    },
    pull_hatch = {
      finish = function(_1)
  return ("Ngươi kéo xong nắp hầm của %s.")
  :format(_1)
end,
      start = "Ngươi bắt đầu kéo nắp hầm."
    },
    read = {
      finish = function(_1)
  return ("%s đã đọc xong cuốn sách.")
  :format(name(_1))
end,
      start = function(_1, _2)
  return ("%s bắt đầu đọc %s.")
  :format(name(_1), _2)
end
    },
    rest = {
      drop_off_to_sleep = "Chẳng bao lâu sau, ngươi thiếp đi.",
      finish = "Ngươi đã nghỉ ngơi xong.",
      start = "Ngươi nằm xuống nghỉ ngơi."
    },
    sex = {
      after_dialog = { "Ngươi tuyệt thật đấy!", "Ôi trời ơi....", "Được rồi, được rồi, ngươi thắng!", "Trời đất...!" },
      dialog = { "Tuyệt!", "Ôiii", "*hổn hển*", "*rên rỉ*", "tiếp đi!" },
      format = function(_1, _2)
  return ("\"%s %s\"")
  :format(_1, _2)
end,
      gets_furious = function(_1)
  return ("%s nổi trận lôi đình: \"Ngươi nghĩ mình chạy thoát được sao?\"")
  :format(name(_1))
end,
      spare_life = function(_1, _2)
  return ("\"T-Tôi thực sự không biết %s đó đâu. Xin tha mạng!\"")
  :format(_2)
end,
      take = "Đây, cầm lấy đi.",
      take_all_i_have = "Cầm lấy số tiền này đi, đó là tất cả những gì ta có!",
      take_clothes_off = function(_1)
  return ("%s bắt đầu cởi quần áo.")
  :format(name(_1))
end
    },
    sleep = {
      but_you_cannot = "Nhưng lúc này ngươi không thể ngủ được.",
      finish = "Ngươi chìm vào giấc ngủ.",
      new_gene = {
        choices = {
          _0 = "Tuyệt."
        },
        text = function(_1)
  return ("Ngươi trải qua một đêm cùng %s. Một gen mới được tạo thành.")
  :format(name(_1))
end,
        title = "Gen"
      },
      slept_for = function(_1)
  return ("Ngươi đã ngủ được %s giờ. Tinh thần thật sảng khoái.")
  :format(_1)
end,
      start = {
        global = "Ngươi bắt đầu cắm trại.",
        other = "Ngươi nằm xuống."
      },
      wake_up = {
        good = function(_1)
  return ("Ngươi thức dậy với cảm giác thật tuyệt. Tiềm năng của ngươi tăng lên. (Tổng:%s%%)")
  :format(_1)
end,
        so_so = "Ngươi thức dậy với cảm giác bình thường."
      }
    },
    steal = {
      abort = "Ngươi hủy bỏ việc ăn trộm.",
      cannot_be_stolen = "Thứ này không thể trộm.",
      guilt = "Ngươi cảm thấy lương tâm cắn rứt.",
      it_is_too_heavy = "Nó nặng quá.",
      notice = {
        dialog = {
          guard = "Tên kia, đứng lại!",
          other = "Lính canh! Lính canh!"
        },
        in_fov = function(_1)
  return ("%s phát hiện ra ngươi,")
  :format(name(_1))
end,
        out_of_fov = function(_1)
  return ("%s nghe thấy tiếng động lớn,")
  :format(name(_1))
end,
        you_are_found = "Ngươi bị bắt gặp đang ăn trộm."
      },
      start = function(_1)
  return ("Ngươi nhắm vào %s.")
  :format(_1)
end,
      succeed = function(_1)
  return ("Ngươi đã trộm thành công %s.")
  :format(_1)
end,
      target_is_dead = "Mục tiêu đã chết.",
      you_lose_the_target = "Ngươi để mất dấu mục tiêu."
    },
    study = {
      finish = {
        studying = function(_1)
  return ("Ngươi đã học xong %s.")
  :format(_1)
end,
        training = "Ngươi đã hoàn thành tập luyện."
      },
      start = {
        bored = "Ngươi thấy chán ngấy.",
        studying = function(_1)
  return ("Ngươi bắt đầu nghiên cứu %s.")
  :format(_1)
end,
        training = "Ngươi bắt đầu tập luyện.",
        weather_is_bad = "Ngoài trời thời tiết xấu, ngươi có thừa thời gian để giết."
      }
    }
  }
}
