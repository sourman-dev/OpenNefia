return {
  magic = {
    absorb_magic = function(_1)
  return ("%s hấp thụ ma lực từ không khí.")
  :format(name(_1))
end,
    acid = {
      apply = function(_1)
  return ("Axit sunfuric làm tan chảy %s.")
  :format(name(_1))
end,
      self = "Áááá!"
    },
    alchemy = function(_1)
  return ("Nó biến đổi thành %s.")
  :format(itemname(_1, 1))
end,
    alcohol = {
      cursed = { "*Ợ*", "Chậc, rượu dở tệ.", "Ọe...", "Phì, mùi như sữa thiu vậy." },
      normal = { "*Ợ*", "Chà, rượu ngon đấy.", "Là lá la.", "Ta sắp lên thiên đường rồi.", "Phù!", "Ta hồi sinh rồi!", "Tuyệt vời." }
    },
    arrow = {
      ally = function(_1)
  return ("Mũi tên bắn trúng %s.")
  :format(name(_1))
end,
      other = function(_1)
  return ("Mũi tên bắn trúng %s và")
  :format(name(_1))
end
    },
    ball = {
      ally = function(_1)
  return ("Quả cầu đánh trúng %s.")
  :format(name(_1))
end,
      other = function(_1)
  return ("Quả cầu đánh trúng %s và")
  :format(name(_1))
end
    },
    bolt = {
      ally = function(_1)
  return ("Tia phép đánh trúng %s.")
  :format(name(_1))
end,
      other = function(_1)
  return ("Tia phép đánh trúng %s và")
  :format(name(_1))
end
    },
    breath = {
      ally = function(_1)
  return ("Hơi thở đánh trúng %s.")
  :format(name(_1))
end,
      bellows = function(_1, _2)
  return ("%s phả %s từ miệng.")
  :format(name(_1), _2)
end,
      named = function(_1)
  return ("hơi thở %s")
  :format(_1)
end,
      no_element = "bình thường",
      other = function(_1)
  return ("Hơi thở đánh trúng %s và")
  :format(name(_1))
end
    },
    buff = {
      ends = function(_1)
  return ("Hiệu ứng của %s kết thúc.")
  :format(_1)
end,
      holy_veil_repels = "Màn chắn thánh đẩy lùi lời nguyền.",
      no_effect = "Nhưng nó không có tác dụng gì.",
      resists = function(_1)
  return ("%s kháng lại lời nguyền.")
  :format(name(_1))
end
    },
    change = {
      apply = function(_1)
  return ("%s biến đổi.")
  :format(name(_1))
end,
      cannot_be_changed = function(_1)
  return ("Không thể biến đổi %s.")
  :format(name(_1))
end
    },
    change_material = {
      apply = function(_1, _2, _3)
  return ("%s của %s biến đổi thành %s.")
  :format(_2, name(_1), itemname(_3, 1))
end,
      artifact_reconstructed = function(_1, _2)
  return ("%s của %s được tái cấu trúc.")
  :format(itemname(_2, 1, false), name(_1))
end,
      more_power_needed = "Cần thêm sức mạnh ma thuật để tái cấu trúc cổ vật."
    },
    cheer = {
      apply = function(_1)
  return ("%s reo hò cổ vũ.")
  :format(name(_1))
end,
      is_excited = function(_1)
  return ("%s trở nên phấn khích!")
  :format(name(_1))
end
    },
    common = {
      cursed = function(_1)
  return ("%s nghe thấy tiếng ác quỷ cười vang.")
  :format(name(_1))
end,
      it_is_cursed = "Nó bị nguyền rủa!",
      melts_alien_children = function(_1)
  return ("Đám ấu trùng ngoài hành tinh của %s tan chảy trong bụng %s.")
  :format(name(_1), his(_1))
end,
      resists = function(_1)
  return ("%s kháng cự.")
  :format(name(_1))
end,
      too_exhausted = "Ngươi quá kiệt sức rồi!"
    },
    confusion = function(_1)
  return ("Một mùi hôi thối nồng nặc xộc thẳng vào mũi %s!")
  :format(name(_1))
end,
    cook = {
      do_not_know = "Ngươi không biết nấu ăn."
    },
    create = {
      door = {
        apply = "Một cánh cửa xuất hiện.",
        resist = "Những bức tường này dường như kháng lại phép thuật của ngươi."
      },
      wall = "Một bức tường xuất hiện."
    },
    create_material = {
      apply = function(_1)
  return ("Một ít %s rơi từ trên xuống!")
  :format(_1)
end,
      junks = "đồ phế liệu",
      materials = "nguyên liệu"
    },
    cure_corruption = {
      apply = "Bệnh Ether của ngươi thuyên giảm đáng kể.",
      cursed = "Bệnh Ether lan khắp cơ thể ngươi."
    },
    cure_mutation = "Ngươi tiến gần thêm một bước về lại chính mình.",
    curse = {
      apply = function(_1, _2)
  return ("%s của %s lóe lên ánh sáng đen.")
     :format(_2, name(_1))
end,
      no_effect = "Lời cầu nguyện của ngươi hóa giải lời nguyền.",
      spell = function(_1, _2)
  return ("%s chỉ vào %s và lẩm bẩm lời nguyền.")
  :format(name(_1), name(_2))
end
    },
    deed_of_inheritance = {
      can_now_inherit = function(_1)
  return ("Giờ ngươi có thể thừa kế %s vật phẩm.")
  :format(_1)
end,
      claim = function(_1)
  return ("Ngươi tuyên bố quyền thừa kế. (+%s)")
  :format(_1)
end
    },
    descent = function(_1)
  return ("%s bị tụt một cấp...")
  :format(name(_1))
end,
    diary = {
      cat_sister = "Sao cơ...! Tự nhiên ngươi có một cô em gái mèo!",
      young_lady = "Một thiếu nữ từ trên trời rơi xuống.",
      younger_sister = "Sao cơ...! Tự nhiên ngươi có một cô em gái!"
    },
    dirty_water = {
      other = "*ừng ực*",
      self = "*ừng ực* Kinh quá!"
    },
    disassembly = "Xóa bỏ.",
    domination = {
      cannot_be_charmed = function(_1)
  return ("Không thể mê hoặc %s.")
  :format(name(_1))
end,
      does_not_work_in_area = "Hiệu ứng không có tác dụng ở khu vực này."
    },
    draw_charge = function(_1, _2, _3)
  return ("Ngươi phá hủy %s và rút ra %s năng lượng nạp. (Tổng:%s)")
  :format(_1, _2, _3)
end,
    drop_mine = function(_1)
  return ("%s đánh rơi thứ gì đó xuống đất.")
  :format(name(_1))
end,
    enchant = {
      apply = function(_1)
  return ("%s được bao phủ bởi vầng hào quang vàng.")
  :format(_1)
end,
      resist = function(_1)
  return ("%s kháng cự.")
  :format(_1)
end
    },
    escape = {
      begin = "Không khí xung quanh ngươi trở nên tích điện.",
      cancel = "Không khí xung quanh ngươi dần mất đi năng lượng.",
      during_quest = "Không được phép trở về khi đang làm nhiệm vụ. Ngươi có chắc muốn trở về không?",
      lord_may_disappear = "Chúa tể của hầm ngục có thể biến mất nếu ngươi thoát ra ngay lúc này."
    },
    explosion = {
      ally = function(_1)
  return ("Vụ nổ đánh trúng %s.")
  :format(name(_1))
end,
      begins = function(_1)
  return ("%s phát nổ.")
  :format(name(_1))
end,
      chain = function(_1)
  return ("%s nổ dây chuyền.")
  :format(name(_1))
end,
      other = function(_1)
  return ("Vụ nổ đánh trúng %s và")
  :format(name(_1))
end
    },
    eye_of_ether = function(_1)
  return ("%s nhìn chằm chằm vào ngươi. Bệnh Ether của ngươi trở nặng.")
  :format(name(_1))
end,
    faith = {
      apply = function(_1)
  return ("Ngươi cảm thấy như %s đang dõi theo mình.")
  :format(_1)
end,
      blessed = "Một lá cỏ ba lá từ trên trời rơi xuống.",
      doubt = "Vị thần của ngươi nghi ngờ đức tin của ngươi."
    },
    fill_charge = {
       prompt = function(_1)
          return ("Ngươi sẽ nạp năng lượng cho %s bằng cách nào?")
             :format(_1)
       end,
      apply = function(_1, _2)
  return ("%s được nạp thêm %s lần.")
  :format(_1, _2)
end,
      cannot_recharge = "Ngươi không thể nạp năng lượng cho vật phẩm này.",
      cannot_recharge_anymore = function(_1)
  return ("%s không thể nạp thêm được nữa.")
  :format(_1)
end,
      explodes = function(_1)
  return ("%s phát nổ.")
  :format(_1)
end,
      fail = function(_1)
  return ("Ngươi nạp năng lượng cho %s thất bại.")
  :format(_1)
end,
      more_power_needed = "Ngươi cần ít nhất 10 năng lượng nạp để nạp cho vật phẩm.",
      spend = function(_1)
  return ("Ngươi tiêu tốn 10 năng lượng nạp. (Tổng:%s)")
  :format(_1)
end
    },
    fish = {
      cannot_during_swim = "Ngươi không thể câu cá khi đang bơi.",
      do_not_know = "Ngươi không biết câu cá.",
      need_bait = "Ngươi cần mồi để câu cá.",
      not_good_place = "Đây không phải nơi thích hợp để câu cá."
    },
    flying = {
      apply = function(_1)
  return ("%s trở nên nhẹ tựa lông hồng.")
  :format(itemname(_1, 1))
end,
      cursed = function(_1)
  return ("%s trở nên nặng trịch.")
  :format(itemname(_1, 1))
end
    },
    four_dimensional_pocket = "Ngươi triệu hồi túi 4 chiều.",
    gain_knowledge = {
      furthermore = "Hơn nữa, ",
      gain = function(_1)
  return ("ngươi lĩnh ngộ được phép thuật %s.")
  :format(_1)
end,
      lose = function(_1)
  return ("Đột nhiên, ngươi quên mất phép thuật %s.")
  :format(_1)
end,
      suddenly = "Đột nhiên, "
    },
    gain_potential = {
      blessed = function(_1)
  return ("Tiềm năng mọi thuộc tính của %s được mở rộng.")
  :format(name(_1))
end,
      decreases = function(_1, _2)
  return ("Tiềm năng %s của %s bị suy giảm.")
  :format(_2, name(_1))
end,
      increases = function(_1, _2)
  return ("Tiềm năng %s của %s được mở rộng.")
  :format(_2, name(_1))
end
    },
    gain_skill = function(_1, _2)
  return ("%s lĩnh hội được kỹ năng %s!")
  :format(name(_1), _2)
end,
    gain_skill_potential = {
      decreases = function(_1, _2)
  return ("Tiềm năng kỹ năng %s của %s giảm xuống.")
  :format(_2, name(_1))
end,
      furthermore_the = "Hơn nữa, tiềm năng ",
      increases = function(_1, _2)
  return ("kỹ năng %s của %s tăng lên.")
  :format(_2, name(_1))
end,
      the = "Tiềm năng "
    },
    garoks_hammer = {
      apply = function(_1)
  return ("Nó trở thành %s.")
  :format(itemname(_1, 1))
end,
      no_effect = "Vật phẩm này không thể cải thiện thêm nữa."
    },
    gaze = function(_1, _2)
  return ("%s nhìn chằm chằm vào %s.")
  :format(name(_2), name(_1))
end,
    gravity = function(_1)
  return ("%s cảm thấy sức nặng của trọng lực.")
  :format(name(_1))
end,
    harvest_mana = function(_1)
  return ("Ma lực của %s được hồi phục.")
  :format(name(_1))
end,
    healed = {
      completely = function(_1)
  return ("%s được hồi phục hoàn toàn.")
  :format(name(_1))
end,
      greatly = function(_1)
  return ("%s được hồi phục rất nhiều.")
  :format(name(_1))
end,
      normal = function(_1)
  return ("%s được hồi phục.")
  :format(name(_1))
end,
      slightly = function(_1)
  return ("%s được hồi phục chút ít.")
  :format(name(_1))
end
    },
    hunger = function(_1)
  return ("Đột nhiên %s cảm thấy đói cồn cào.")
  :format(name(_1))
end,
    ink_attack = function(_1)
  return ("Mực đen bắn thẳng vào mặt %s!")
  :format(name(_1))
end,
    insanity = { function(_1, _2)
  return ("%s thấy giòi bọ lúc nhúc trong cái bụng bị xé toạc của %s.")
  :format(name(_2), name(_1))
end, function(_1, _2)
  return ("%s thấy %s ngấu nghiến xác chết.")
  :format(name(_2), name(_1))
end, function(_1, _2)
  return ("%s rùng mình trước đôi mắt kinh hoàng của %s.")
  :format(name(_2), name(_1))
end, function(_1, _2)
  return ("%s buồn nôn khi thấy nội tạng vướng trên xúc tu của %s.")
  :format(name(_2), name(_1))
end },
    insult = {
      apply = function(_1, _2)
  return ("%s lăng mạ %s.")
  :format(name(_1), name(_2))
end,
      list = {
         neutral = {
            "Đồ tệ hại!",
            "Ngươi sẽ chết trong cô độc.",
            "Quỳ xuống trước mặt ta đi.",
            "Đi nhảy cầu đi.",
            "Đập đầu vào tường đi!",
            "Sao ngươi cứ hửi dưới đuôi chó của mình thế?",
            "Cả thế giới chống lại ngươi vì ngươi là thứ vi rút thối rữa gớm ghiếc.",
            "Ngươi chẳng khá hơn một tên quan liêu tham lam đồi bại.",
            "Ngươi thật hèn mọn.",
            "Cút khỏi mặt ta."
         }
      }
    },
    love_potion = {
      cursed = function(_1)
  return ("Thuốc tình yêu này bị nguyền. %s nhìn %s bằng ánh mắt khinh bỉ.")
  :format(name(_1), you())
end,
      other = function(_1)
  return ("%s liếc mắt đưa tình với %s.")
  :format(name(_1), you())
end,
      self = "Ngươi thấy rạo rực!",
      spill = function(_1)
  return ("%s cảm nhận thấy dấu hiệu của tình yêu,")
  :format(name(_1))
end
    },
    map = {
      apply = "Có một dấu vết trên bản đồ...",
      cursed = "Tấm bản đồ bị nguyền vụn vỡ ngay khi ngươi chạm vào.",
      mark = "O",
      need_global_map = "Ngươi cần đọc nó khi đang ở trên bản đồ thế giới."
    },
    map_effect = {
      acid = "Những vũng axit xuất hiện.",
      ether_mist = "Sương mù Ether lan tỏa.",
      fire = "Những bức tường lửa bùng lên từ mặt đất.",
      fog = "Không khí bị bao phủ trong làn sương dày đặc.",
      web = "Mặt đất phủ đầy mạng nhện dày đặc."
    },
    meteor = "Vô số thiên thạch trút xuống khắp khu vực!",
    mewmewmew = "Meomeomeo!",
    milk = {
      cursed = {
        other = "Á, sữa bị nguyền rồi!",
        self = "Trời ơi, nó bị nguyền rồi! Hương vị này cực kỳ nguy hiểm."
      },
      other = "Ngon tuyệt!",
      self = "Vị rất đậm đà, gần như gây nghiện."
    },
    mirror = "Ngươi tự ngắm nhìn bản thân.",
    molotov = function(_1)
  return ("%s bị ngọn lửa bao trùm.")
  :format(name(_1))
end,
    mount = {
      currently_riding = function(_1, _2)
  return ("%s hiện đang cưỡi %s.")
  :format(name(_1), name(_2))
end,
      dismount = function(_1)
  return ("Ngươi xuống khỏi lưng %s.")
  :format(name(_1))
end,
      dismount_dialog = { "Phù.", "Ta chạy ổn chứ?", "Mệt... mệt quá...", "Chuyến đi tuyệt đấy." },
      mount = {
        dialog = { "Áaaa.", "Ngươi nên ăn kiêng đi.", "Lên đường thôi!", "Nhẹ tay thôi nhé." },
        execute = function(_1, _2)
  return ("Ngươi cưỡi %s. (Tốc độ của %s: %s->")
  :format(name(_1), name(_1), _2)
end,
        suitable = "Ngươi cảm thấy thật thoải mái.",
        unsuitable = "Sinh vật này quá yếu để chở ngươi."
      },
      no_place_to_get_off = "Không có chỗ để xuống.",
      not_client = "Ngươi không thể cưỡi thân chủ.",
      only_ally = "Ngươi chỉ có thể cưỡi đồng hành.",
      ride_self = "Ngươi thử tự cưỡi chính mình.",
      stays_in_area = "Đồng hành này hiện đang ở lại khu vực này."
    },
    mutation = {
      apply = "Ngươi bị đột biến.",
      resist = "Ngươi kháng lại nguy cơ đột biến.",
      spell = function(_1, _2)
  return ("%s liếc cái nhìn điên dại lên %s.")
  :format(name(_1), name(_2))
end
    },
    name = {
      apply = function(_1)
  return ("Giờ nó được gọi là %s.")
  :format(_1)
end,
      prompt = "Ngươi muốn đặt tên gì cho cổ vật này?"
    },
    oracle = {
      cursed = "Ngươi nghe thấy tiếng thì thầm âm u nhưng giọng quá nhỏ không thể phân biệt chữ nào.",
      no_artifacts = "Chưa có cổ vật nào được tạo ra.",
      was_created_at = function(_1, _2, _3, _4, _5)
  return ("%s được tạo ra tại %s vào ngày %s/%s năm %s. ")
  :format(_1, _2, _3, _4, _5)
end,
      was_held_by = function(_1, _2, _3, _4, _5, _6)
  return ("%s từng được %s nắm giữ tại %s vào ngày %s/%s năm %s. ")
  :format(_1, basename(_2), _3, _4, _5, _6)
end
    },
    paralysis = function(_1)
  return ("%s bị tê cứng!")
  :format(name(_1))
end,
    perform = {
      do_not_know = function(_1)
  return ("%s không biết chơi nhạc cụ.")
  :format(name(_1))
end
    },
    poison_attack = function(_1)
  return ("%s bị trúng độc!")
  :format(name(_1))
end,
    prayer = function(_1)
  return ("Vầng hào quang vàng bao bọc %s!")
  :format(name(_1))
end,
    pregnant = function(_1, _2)
  return ("%s nhét thứ gì đó vào cơ thể của %s!")
  :format(name(_2), name(_1))
end,
    rain_of_sanity = function(_1)
  return ("%s hoàn toàn tỉnh táo trở lại.")
  :format(name(_1))
end,
    restore = {
      body = {
        apply = function(_1)
  return ("Cơ thể của %s được hồi phục.")
  :format(name(_1))
end,
        blessed = function(_1)
  return ("Ngoài ra, cơ thể %s còn được cường hóa.")
  :format(his(_1))
end,
        cursed = function(_1)
  return ("Cơ thể của %s bị tổn thương.")
  :format(name(_1))
end
      },
      mind = {
        apply = function(_1)
  return ("Tinh thần của %s được hồi phục.")
  :format(name(_1))
end,
        blessed = function(_1)
  return ("Ngoài ra, tinh thần %s còn được cường hóa.")
  :format(his(_1))
end,
        cursed = function(_1)
  return ("Tinh thần của %s bị tổn thương.")
  :format(name(_1))
end
      }
    },
    restore_stamina = {
      apply = function(_1)
  return ("%s hồi phục một ít thể lực.")
  :format(name(_1))
end,
      dialog = "*ừng ực* Ngon ngọt quá!"
    },
    restore_stamina_greater = {
      apply = function(_1)
  return ("%s hồi phục rất nhiều thể lực.")
  :format(name(_1))
end,
      dialog = "*ừng ực*"
    },
    resurrection = {
      apply = function(_1)
  return ("%s đã được hồi sinh!")
  :format(name(_1))
end,
      cursed = "Lũ xác sống trỗi dậy từ địa ngục!",
      dialog = "Cảm ơn!",
      fail = function(_1)
  return ("Lời cầu nguyện của %s không thấu tới âm phủ.")
  :format(name(_1))
end
    },
    ["return"] = {
      cancel = "Không khí xung quanh ngươi dần mất đi năng lượng.",
      destination_changed = "Kẻ nắm giữ thời gian thất thường đã đổi điểm đến của ngươi!",
      door_opens = "Một cánh cổng không gian mở ra trước mặt ngươi.",
      prevented = {
        ally = "Một đồng hành ngăn cản ngươi trở về.",
        normal = "Một sức mạnh kỳ lạ ngăn cản ngươi trở về.",
        overweight = "Có tiếng hét vang lên: Xin lỗi, quá tải trọng rồi."
      },
      you_commit_a_crime = "Ngươi phạm tội rồi."
    },
    salt = {
      apply = "Mặn chát!",
      snail = function(_1)
  return ("Là muối! %s bắt đầu tan chảy.")
  :format(name(_1))
end
    },
    scavenge = {
      apply = function(_1, _2)
  return ("%s lục lọi ba lô của %s.")
  :format(name(_2), name(_1))
end,
      eats = function(_1, _2, _3)
  return ("%s ăn ngấu nghiến %s!")
  :format(name(_2), itemname(_3, 1))
end,
      rotten = function(_1, _2, _3)
  return ("%s ngửi thấy mùi lạ từ %s và lùi lại.")
  :format(name(_2), itemname(_3, 2))
end
    },
    sense = {
      cursed = "Hửm? Ngươi bị suy giảm trí nhớ nhẹ.",
      magic_mapping = function(_1)
  return ("%s cảm nhận được địa hình xung quanh.")
  :format(name(_1))
end,
      sense_object = function(_1)
  return ("%s cảm nhận được vật thể xung quanh.")
  :format(name(_1))
end
    },
    sleep = function(_1)
  return ("Thứ chất lỏng ngọt ngào kỳ lạ bắn lên người %s!")
  :format(name(_1))
end,
    slow = function(_1)
  return ("Quá trình lão hóa của %s chậm lại.")
  :format(name(_1))
end,
    special_attack = {
      other = function(_1, _2)
  return ("%s%s")
  :format(name(_1), _2)
end,
      self = function(_1, _2)
  return ("%s niệm %s.")
  :format(name(_1), _2)
end
    },
    speed = function(_1)
  return ("Quá trình lão hóa của %s tăng nhanh.")
  :format(name(_1))
end,
    steal = {
      in_quest = "Ngươi không có thời gian cho chuyện đó!"
    },
    sucks_blood = {
      ally = function(_1, _2)
  return ("%s hút máu của %s.")
  :format(name(_1), name(_2))
end,
      other = function(_1, _2)
  return ("%s hút máu của %s và")
  :format(name(_1), name(_2))
end
    },
    summon = "Nhiều quái vật chui ra từ cánh cổng không gian.",
    swarm = "Bầy đàn!",
    teleport = {
      disappears = function(_1)
  return ("Đột nhiên, %s biến mất.")
  :format(name(_1))
end,
      draw_shadow = function(_1)
  return ("%s bị kéo lại.")
  :format(name(_1))
end,
      prevented = "Trường ma thuật ngăn cản việc dịch chuyển.",
      shadow_step = function(_1, _2)
  return ("%s dịch chuyển về phía %s.")
  :format(name(_1), basename(_2))
end,
      suspicious_hand = {
        after = "Tên trộm cười khoái trá bỏ chạy.",
        prevented = function(_1)
  return ("%s bảo vệ ví tiền %s khỏi tên trộm.")
  :format(name(_1), his(_1))
end,
        succeeded = function(_1, _2, _3)
  return ("%s trộm %s đồng vàng từ %s.")
  :format(name(_1), _3, name(_2))
end
      }
    },
    touch = {
      ally = function(_1, _2, _3, _4)
  return ("%s chạm vào %s bằng %s %s %s.")
  :format(name(_1), name(_2), _4, _3, his(_1))
end,
      other = function(_1, _2, _3, _4)
  return ("%s chạm vào %s bằng %s %s %s và")
  :format(name(_1), name(_2), _4, _3, his(_1))
end
    },
    troll_blood = {
      apply = function(_1)
  return ("Máu của %s sôi sục và nguồn sức mạnh mới tràn ngập cơ thể %s!")
  :format(name(_1), his(_1))
end,
      blessed = "Nó nóng rực lên thật sự!"
    },
    uncurse = {
      apply = function(_1)
  return ("Trang bị của %s được bao phủ bởi quầng sáng trắng.")
  :format(name(_1))
end,
      blessed = function(_1)
  return ("%s được bao phủ bởi quầng sáng thiêng.")
  :format(name(_1))
end,
      equipment = function(_1)
  return ("Quầng sáng giải nguyền cho một số trang bị %s.")
  :format(his(_1))
end,
      item = function(_1)
  return ("Quầng sáng giải nguyền cho một số đồ đạc %s.")
  :format(his(_1))
end,
      resist = "Nhiều vật phẩm kháng lại quầng sáng và vẫn bị nguyền."
    },
    vanish = function(_1)
  return ("%s biến mất.")
  :format(name(_1))
end,
    vorpal = {
      ally = function(_1, _2)
  return ("%s chém đứt đầu của %s.")
  :format(name(_1), name(_2))
end,
      other = function(_1, _2)
  return ("%s chém đứt đầu của %s và")
  :format(name(_1), name(_2))
end,
      sound = "*Phập*"
    },
    water = {
      other = "*ừng ực*",
      self = "*ừng ực* Nước thật mát lành."
    },
    weaken = function(_1)
  return ("%s bị suy yếu.")
  :format(name(_1))
end,
    weaken_resistance = {
      nothing_happens = "Chẳng có gì xảy ra."
    },
    wizards_harvest = function(_1)
  return ("%s rơi xuống!")
  :format(itemname(_1))
end
  }
}
