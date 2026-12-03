return {
  tcg = {
    action = {
      block = "LÊN: Chặn đòn.",
      declare_attack = "LÊN: Tuyên bố tấn công.",
      no_action_available = "Không có hành động nào khả dụng.",
      put = "LÊN: Đặt lá bài.",
      sacrifice = "XUỐNG: Hiến tế lá bài.",
      surrender = "Đầu hàng",
      use_skill = "ENTER: Dùng kỹ năng."
    },
    card = {
      creature = "Sinh vật",
      domain = "Lãnh địa",
      land = "Vùng đất",
      race = "Chủng tộc",
      rare = "Hiếm",
      skill = "Kỹ năng",
      spell = "Phép thuật"
    },
    card_not_available = "Lá bài này không khả dụng trong phiên bản hiện tại.",
    deck = {
      choices = {
        edit = "Sửa bộ bài",
        set_as_main = "Đặt làm Bộ bài chính"
      },
      color = {
        black = "Đen",
        blue = "Xanh dương",
        red = "Đỏ",
        silver = "Bạc",
        white = "Trắng"
      },
      name = function(_1)
  return ("Bộ bài %s")
  :format(_1)
end,
      new = "Mới"
    },
    domain = {
      jure = "Jure",
      kumiromi = "Kumiromi",
      lulwy = "Lulwy",
      mani = "khác",
      yacatect = "Yacatect"
    },
    end_main_phase = "Kết thúc lượt chính.",
    menu = {
      deck = "Bộ bài",
      just_exit = "Thoát không lưu",
      list = "Danh sách",
      save_and_exit = "Lưu & Thoát"
    },
    no_blocker = "Không có bài chắn.",
    put = {
      field_full = "Sân đấu của bạn đã đầy.",
      not_enough_mana = "Bạn không đủ mana."
    },
    ref = {
      choose_one_card = "Người chơi chọn và nhận 1 lá bài từ bộ bài của mình.",
      draws_two_cards = "Người chơi rút 2 lá bài.",
      return_creature = "Đưa sinh vật mục tiêu trở về tay chủ sở hữu."
    },
    sacrifice = {
      opponent = "Đối thủ hiến tế lá bài.",
      you = "Bạn hiến tế lá bài."
    },
    select = {
      hint = " [Đổi bộ lọc]  Enter [Chọn]  Hủy [Thoát]"
    }
  }
}
