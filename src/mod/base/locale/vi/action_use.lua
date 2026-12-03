return {
  action = {
    use = {
      chair = {
        choices = {
          free_chair = "Ai ngồi cũng được.",
          guest_chair = "Dành cho khách.",
          my_chair = "Ghế của ta.",
          ally_chair = "Dành cho đồng hành.",
          relax = "Thư giãn."
        },
        free_chair = function(_1)
  return ("Ai cũng có thể dùng %s.")
  :format(_1)
end,
        guest_chair = function(_1)
  return ("%s giờ dành cho khách của ngươi.")
  :format(_1)
end,
        my_chair = function(_1)
  return ("%s giờ là chỗ ngồi của ngươi.")
  :format(_1)
end,
        ally_chair = function(_1)
  return ("%s giờ dành cho đồng hành của ngươi.")
  :format(_1)
end,
        needs_place_on_ground = "Ngươi cần đặt nó xuống đất.",
        relax = "Ngươi thư giãn thỏa thích.",
        you_sit_on = function(_1)
  return ("Ngươi ngồi lên %s.")
  :format(_1)
end
      },
      deck = {
        add_card = function(_1)
  return ("Ngươi thêm %s vào bộ bài.")
  :format(_1)
end,
        no_deck = "Ngươi không có bộ bài nào.",
        put_away = "Ngươi cất bộ bài đi."
      },
      dresser = {
        prompt = "Trang điểm cho ai?"
      },
      gem_stone = {
        kumiromi = {
          already_grown = "Cây đã mọc trưởng thành hoàn toàn.",
          grows = "Cây lớn lên.",
          no_plant = "Ngươi không thấy cây nào trên mặt đất.",
          revives = "Cây hồi sinh."
        }
      },
      gene_machine = {
        choose_original = "Chọn cơ thể gốc.",
        choose_subject = "Chọn một nguồn gen. Một khi trích xuất gen, đối tượng sẽ biến mất vĩnh viễn.",
        gains = {
          ability = function(_1, _2)
  return ("%s học được kỹ năng %s!")
  :format(basename(_1), _2)
end,
          body_part = function(_1, _2)
  return ("%s mọc thêm %s mới!")
  :format(basename(_1), _2)
end,
          level = function(_1, _2)
  return ("%s đã lên cấp %s!")
  :format(basename(_1), _2)
end
        },
        has_inherited = function(_1, _2)
  return ("%s đã kế thừa gen của %s!")
  :format(basename(_1), basename(_2))
end,
        precious_ally = function(_1)
  return ("%s là đồng hành quý giá của ngươi. Cần ngừng theo dõi sức khỏe %s mới có thể trích xuất gen.")
  :format(name(_1), his(_1))
end,
        prompt = function(_1, _2)
  return ("Thực sự cấy gen của %s vào %s?")
  :format(basename(_2), basename(_1))
end
      },
      guillotine = {
        someone_activates = "Bất ngờ, có ai đó kích hoạt máy chém.",
        use = "Ngươi đặt đầu lên máy chém."
      },
      hammer = {
        use = function(_1)
  return ("Ngươi vung %s.")
  :format(_1)
end
      },
      house_board = {
        cannot_use_it_here = "Không thể dùng nó ở đây."
      },
      iron_maiden = {
        grin = "*Cười nham hiểm*",
        interesting = "Thú vị đấy!",
        someone_activates = "Bất ngờ, có ai đó đóng sập cửa lại.",
        use = "Ngươi chui vào trinh nữ sắt."
      },
      leash = {
        other = {
          start = {
            dialog = function(_1)
  return ("%s hốt hoảng: \"Đồ biến thái!\"")
  :format(name(_1))
end,
            resists = function(_1)
  return ("Dây xích bị đứt khi %s vùng vẫy.")
  :format(name(_1))
end,
            text = function(_1)
  return ("Ngươi trói dây xích vào %s.")
  :format(name(_1))
end
          },
          stop = {
            dialog = function(_1)
  return ("%s thở hổn hển: \"Đ-Đừng dừng.... K-Không có gì!\"")
  :format(name(_1))
end,
            text = function(_1)
  return ("Ngươi tháo dây xích cho %s.")
  :format(name(_1))
end
          }
        },
        prompt = "Xích ai?",
        self = "Ngươi tự trói dây xích vào mình..."
      },
      living = {
        becoming_a_threat = "Sức mạnh của nó đang trở thành mối đe dọa.",
        bonus = "Thưởng+1",
        displeased = function(_1)
  return ("%s rung lên như thể nàng đang phật ý.")
  :format(_1)
end,
        it = "Nó...",
        needs_more_blood = "Vũ khí này cần thêm máu.",
        pleased = function(_1)
  return ("%s rung lên như thể nàng đang hài lòng.")
  :format(_1)
end,
        ready_to_grow = function(_1)
  return ("%s đã hút đủ máu và sẵn sàng trưởng thành!")
  :format(_1)
end,
        removes_enchantment = function(_1)
  return ("%s gỡ bỏ một bùa chú.")
  :format(_1)
end,
        weird = "Nhưng ngươi cảm thấy có gì đó kỳ lạ."
      },
      mine = {
        cannot_place_here = "Không thể đặt ở đây.",
        cannot_use_here = "Không thể đặt ở đây.",
        you_set_up = "Ngươi đã đặt mìn."
      },
      money_box = {
        full = "Hộp tiền đã đầy.",
        not_enough_gold = "Ngươi đếm số xu mình có rồi thở dài..."
      },
      monster_ball = {
        empty = "Quả cầu này trống rỗng.",
        party_is_full = "Đội của ngươi đã đầy.",
        use = function(_1)
  return ("Ngươi kích hoạt %s.")
  :format(_1)
end
      },
      music_disc = {
        play = function(_1)
  return ("Ngươi phát %s.")
  :format(_1)
end
      },
      not_sleepy = "Ngươi chưa thấy buồn ngủ.",
      nuke = {
        cannot_place_here = "Không thể đặt ở đây.",
        not_quest_goal = "Đây không phải mục tiêu nhiệm vụ. Thực sự đặt ở đây?",
        set_up = "Ngươi đã đặt bom hạt nhân... giờ thì chạy ngay!!",
        countdown = function(_1) return ("*%s*"):format(_1) end
      },
      out_of_charge = "Nó đã hết năng lượng.",
      rope = {
        prompt = "Thực sự treo cổ tự sát?"
      },
      rune = {
        only_in_town = "Chỉ có thể dùng nó trong thị trấn.",
        use = "Bất ngờ, một cánh cổng kỳ lạ mở ra."
      },
      sandbag = {
        ally = "Treo đồng hành lên là ý tưởng quá tàn nhẫn!",
        already = "Nó đã bị treo lên rồi.",
        cannot_use_here = "Không thể dùng ở khu vực này.",
        not_weak_enough = "Mục tiêu cần phải bị làm suy yếu trước.",
        prompt = "Treo ai?",
        self = "Ngươi định tự treo mình lên nhưng nghĩ lại...",
        start = function(_1)
  return ("Ngươi treo %s lên.")
  :format(name(_1))
end
      },
      secret_experience = {
        kumiromi = {
          not_enough_exp = "Kumiromi nói với ngươi: Không... ngươi chưa... đủ kinh nghiệm... cho việc này...",
          use = {
            dialog = "...Ngươi đã tích lũy đủ... kinh nghiệm... Ta sẽ ban thưởng cho ngươi...",
            text = "Kumiromi ban phước cho ngươi. Giờ ngươi có thể nhận thêm một đặc tính!"
          }
        },
        lomias = "Ngươi có linh cảm chẳng lành về chuyện này..."
      },
      secret_treasure = {
        use = "Ngươi nhận được một đặc tính mới."
      },
      shelter = {
        cannot_build_it_here = "Không thể xây dựng ở đây.",
        during_quest = "Thực sự từ bỏ nhiệm vụ và vào hầm trú ẩn?",
        only_in_world_map = "Chỉ có thể xây trên bản đồ thế giới."
      },
      snow = {
        make_snowman = function(_1)
  return ("%s nặn một người tuyết!")
  :format(name(_1))
end,
        need_more = "Ngươi cần thêm tuyết."
      },
      statue = {
        activate = function(_1)
  return ("Ngươi kích hoạt %s.")
  :format(_1)
end,
        creator = {
          in_usermap = "Nhìn bức tượng kỳ quặc này khiến ngươi muốn ném thứ gì đó vào nó!",
          normal = "Trông nó thật ngớ ngẩn ở đây."
        },
        ehekatl = "Một giọng nói vang vọng: Ngươi gọi ta à? Gọi ta à?",
        jure = "Một giọng nói vang vọng: T-Ta không làm vì ngươi đâu! Đồ ngốc!",
        lulwy = {
          during_etherwind = "Một giọng nói giận dữ vang vọng: Nghe đây tên nô lệ bé nhỏ của ta. Ngươi thực sự nghĩ ta sẽ ra tay giữa cơn gió bẩn thỉu này vì ngươi sao?",
          normal = "Một giọng nói tinh quái vang vọng: À, phàm nhân ngươi đòi hỏi hơi nhiều đấy. Cơ mà khó lòng từ chối lời gọi từ một nô lệ xinh xắn như ngươi."
        },
        opatos = "Một giọng nói vang vọng: Muahaha! Ta sẽ rung chuyển mặt đất vì ngươi!"
      },
      stethoscope = {
        other = {
          start = {
            female = {
              dialog = "Đồ biến thái!",
              text = function(_1)
  return ("%s đỏ mặt.")
  :format(name(_1))
end
            },
            text = function(_1)
  return ("Ngươi ngừng theo dõi sức khỏe %s.")
  :format(his(_1))
end
          },
          stop = function(_1)
  return ("Ngươi bắt đầu để mắt tới sức khỏe %s.")
  :format(his(_1))
end
        },
        prompt = "Nghe tim phổi ai?",
        self = "Ngươi đỏ mặt."
      },
      summoning_crystal = {
        use = "Nó phát sáng lờ mờ."
      },
      torch = {
        light = "Ngươi thắp đuốc lên.",
        put_out = "Ngươi dập lửa."
      },
      unicorn_horn = {
        use = function(_1)
  return ("Ngươi giơ cao %s.")
  :format(_1)
end
      },
      useable_again_at = function(_1)
  return ("Món đồ này có thể dùng lại lúc %s.")
  :format(_1)
end,
      whistle = {
        use = "*Tuýyyyyyyt* "
      }
    }
  }
}
