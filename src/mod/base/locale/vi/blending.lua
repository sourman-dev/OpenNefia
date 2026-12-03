return {
  blending = {
    failed = "Pha chế thất bại!",
    ingredient = {
      _1 = "gia vị phù hợp",
      _2 = "quặng bất kỳ",
      _3 = "đồ làm bằng gỗ",
      _4 = "cá",
      _5 = "vật phẩm bất kỳ",
      corpse = function(_1)
  return ("xác %s")
  :format(_1)
end
    },
    prompt = {
      from_the_start = "Từ đầu",
      go_back = "Quay lại",
      how_many = "Bạn muốn tạo bao nhiêu món?",
      start = "Bắt đầu pha chế"
    },
    rate_panel = {
      and_hours = function(_1)
  return ("và %s giờ")
  :format(_1)
end,
      required_time = function(_1)
  return ("Thời gian: %s")
  :format(_1)
end,
      success_rate = function(_1)
  return ("Tỉ lệ thành công: %s")
  :format(_1)
end,
      turns = function(_1)
  return ("%s lượt")
  :format(_1)
end
    },
    recipe = {
      _200 = "món ăn tình yêu",
      _201 = "nhuộm màu",
      _202 = "đồ ăn tẩm độc",
      _203 = "phủ chống cháy",
      _204 = "phủ chống axit",
      _205 = "gắn mồi câu",
      _206 = "ban phước vật phẩm",
      _207 = "làm đầy giếng",
      _208 = "thuốc tự nhiên",
      _209 = "dung hợp 2 cổ vật",
      _210 = "dung hợp 3 cổ vật",
      counter = function(_1)
  return ("%s công thức")
  :format(_1)
end,
      hint = "[Trang]  ",
      name = "Tên",
      of = function(_1)
  return ("Công thức %s")
  :format(_1)
end,
      title = "Chọn công thức",
      warning = "(*) Tính năng này chưa được cài đặt.",
      which = "Bạn muốn dùng công thức nào?"
    },
    required_material_not_found = "Không tìm thấy nguyên liệu cần thiết.",
    sounds = { "*phụt*", "*keng*" },
    started = function(_1, _2)
  return ("%s bắt đầu pha chế %s.")
  :format(name(_1), _2)
end,
    steps = {
      add_ingredient = function(_1)
  return ("Thêm \"%s\".")
  :format(_1)
end,
      add_ingredient_prompt = function(_1)
  return ("Thêm %s")
  :format(_1)
end,
      ground = " (Trên đất)",
      item_counter = function(_1)
  return ("%s món")
  :format(_1)
end,
      item_name = "Tên",
      you_add = function(_1)
  return ("Bạn thêm %s.")
  :format(itemname(_1))
end
    },
    succeeded = function(_1)
  return ("Bạn chế tạo thành công %s!")
  :format(itemname(_1, 1))
end,
    success_rate = {
      almost_impossible = "Gần như không thể",
      bad = "Tệ",
      goes_down = "Tỉ lệ thành công giảm xuống.",
      goes_up = "Tỉ lệ thành công tăng lên.",
      impossible = "Bất khả thi!",
      maybe = "Có thể",
      no_problem = "Không thành vấn đề",
      perfect = "Hoàn hảo!",
      piece_of_cake = "Dễ như ăn bánh!",
      probably_ok = "Chắc là ổn",
      very_bad = "Rất tệ",
      very_likely = "Rất khả quan"
    },
    window = {
      add = function(_1, _2)
  return ("Thêm %s (Có:%s)")
  :format(_1, _2)
end,
      choose_a_recipe = "Chọn công thức",
      chose_the_recipe_of = function(_1)
  return ("Đã chọn công thức %s")
  :format(_1)
end,
      havent_identified = "Bạn chưa giám định món này.",
      no_inherited_effects = "Không có hiệu ứng kế thừa",
      procedure = "Quy trình Pha chế",
      required_equipment = "Dụng cụ cần thiết:",
      required_skills = "Kỹ năng cần thiết:",
      selected = function(_1)
  return ("Đã chọn %s")
  :format(itemname(_1))
end,
      start = "Bắt đầu pha chế!",
      the_recipe_of = function(_1)
  return ("Công thức %s")
  :format(_1)
end
    },
    you_lose = function(_1)
  return ("Bạn mất %s.")
  :format(itemname(_1, 1))
end
  }
}
