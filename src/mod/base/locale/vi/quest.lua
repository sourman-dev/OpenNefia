return {
  quest = {
    arena = {
      stairs_appear = "Cầu thang xuất hiện.",
      you_are_victorious = "Bạn đã chiến thắng!",
      your_team_is_defeated = "Đội của bạn đã thất bại.",
      your_team_is_victorious = "Đội của bạn đã chiến thắng!"
    },
    harvest = {
      complete = "Bạn hoàn thành công việc!",
      fail = "Bạn không hoàn thành được công việc..."
    },
    completed = "Bạn đã hoàn thành nhiệm vụ!",
    completed_taken_from = function(_1)
  return ("Bạn đã hoàn thành nhiệm vụ nhận từ %s.")
  :format(_1)
end,
    conquer = {
      complete = "Bạn đã tiêu diệt mục tiêu thành công.",
      fail = "Bạn đã thất bại trong việc tiêu diệt mục tiêu..."
    },
    deliver = {
      you_commit_a_serious_crime = "Bạn vừa phạm phải tội nghiêm trọng!"
    },
    escort = {
      complete = "Bạn đã hoàn thành việc hộ tống.",
      failed = {
        protect = "Này, lũ sát thủ đang giết ta kìa.",
        deadline = function(_1)
  return ("\"Ta đã trễ hạn rồi. Ta không còn quyền sống nữa.\" %s tự đổ một chai bom xăng lên người.")
  :format(name(_1))
end,
        poison = "Độc! C-C-Chất độc đang ngấm vào máu ta!!"
      },
      you_failed_to_protect = "Bạn đã thất bại trong việc bảo vệ thân chủ.",
      you_left_your_client = "Bạn đã bỏ rơi thân chủ."
    },
    failed_taken_from = function(_1)
  return ("Bạn đã thất bại nhiệm vụ nhận từ %s.")
  :format(_1)
end,
    gain_fame = function(_1)
  return ("Bạn nhận được %s danh vọng.")
  :format(_1)
end,
    giver = {
      complete = {
        done_well = "Làm tốt lắm. Cảm ơn. Phần thưởng của bạn đây.",
        extra_coins = "Vì bạn làm việc rất chăm chỉ nên ta thưởng thêm chút tiền.",
        music_tickets = "Bữa tiệc thật tuyệt vời! Ta tặng thêm bạn mấy tấm vé này nhé.",
        take_reward = ""
      },
      days_to_perform = function(_1)
  return ("Bạn có %s ngày để hoàn thành nhiệm vụ.")
  :format(_1)
end,
      have_something_to_ask = "",
      how_about_it = "Bạn thấy thế nào?"
    },
    hunt = {
      complete = "Khu vực đã được dọn sạch!",
      remaining = function(_1)
  return ("Còn %s tên nữa.")
  :format(_1)
end
    },
    info = {
      ["and"] = " và ",
      days = function(_1)
  return ("%s ngày")
  :format(_1)
end,
      gold_pieces = function(_1)
  return ("%s vàng")
  :format(_1)
end,
      heavy = "(Nặng!)",
      no_deadline = "-",
      now = function(_1)
  return (" (Hiện %s)")
  :format(_1)
end,
    },
    journal_updated = "Nhật ký của bạn đã được cập nhật.",
    lose_fame = function(_1)
  return ("Bạn bị mất %s danh vọng.")
  :format(_1)
end,
    minutes_left = function(_1)
  return ("Còn %s phút cho nhiệm vụ.")
  :format(_1)
end,
    party = {
      complete = "Mọi người đã có một khoảng thời gian cực kỳ vui vẻ!",
      fail = "Bữa tiệc hóa ra là một thất bại thảm hại...",
      final_score = function(_1)
  return ("Tổng điểm của bạn là %s điểm!")
  :format(_1)
end,
      is_over = "Bữa tiệc đã kết thúc.",
      is_satisfied = function(_1)
  return ("%s cảm thấy hài lòng.")
  :format(basename(_1))
end,
      total_bonus = function(_1)
  return ("(Tổng thưởng:%s%%)")
  :format(_1)
      end,
      points = "điểm"
    },
    you_were_defeated = "Bạn đã bị đánh bại."
  }
}
