return {
  map = {
    loading_failed = "Tải bản đồ thất bại.",
    location_changed = function(_1, _2, _3, _4, _5)
  return ("Vị trí của %s đã đổi từ x%s:y%s sang x%s:y%s.")
  :format(_1, _2, _3, _4, _5)
end,
    misc_location = {
      _1 = "Hầm mỏ",
      _2 = "Ruộng vườn",
      _3 = "Xưởng nghệ thuật",
      _4 = "Đền thờ",
      _5 = "Hang ổ buôn lậu",
      _6 = "Ngọn hải đăng"
    },
    prompt_initialize = "Khởi tạo lại bản đồ này? (Cảnh báo: chỉ làm vậy nếu xảy ra lỗi khi tải bản đồ. Hãy sao lưu thư mục save hiện tại trước khi thực hiện.)",
    quest = {
      field = "Cánh đồng gần thị trấn",
      on_enter = {
        conquer = function(_1, _2)
  return ("Bạn phải tiêu diệt %s trong vòng %s phút.")
  :format(_1, _2)
end,
        harvest = function(_1, _2)
  return ("Để hoàn thành nhiệm vụ, bạn phải thu hoạch nông sản trị giá %s và bỏ vào rương giao nhận trong vòng %s phút.")
  :format(_1, _2)
end,
        party = function(_1, _2)
  return ("Bạn phải khuấy động bữa tiệc trong vòng %s phút. Điểm mục tiêu là %s điểm.")
  :format(_1, _2)
end
      },
      outskirts = "Vùng ngoại ô",
      party_room = "Phòng Tiệc",
      urban_area = "Khu đô thị",
      harvest = "Cánh đồng ngoại ô",
    },
    since_leaving = {
      time_passed = function(_1, _2, _3)
  return ("%s ngày và %s giờ đã trôi qua kể từ khi bạn rời %s.")
  :format(_1, _2, _3)
end,
      walked = {
        you = function(_1)
  return ("Bạn đã đi bộ khoảng %s dặm và thu được kinh nghiệm.")
  :format(_1)
end,
        you_and_allies = function(_1)
  return ("Bạn và đồng hành đã đi bộ khoảng %s dặm và thu được kinh nghiệm.")
  :format(_1)
end
      }
    },
    you_see = function(_1)
  return ("Bạn nhìn thấy %s.")
  :format(_1)
end,
    you_see_an_entrance = function(_1, _2)
  return ("Bạn thấy lối vào dẫn tới %s. (Cấp nguy hiểm ước tính: %s) ")
  :format(_1, _2)
end,
    default_name = "Bản đồ Mới"
  }
}
