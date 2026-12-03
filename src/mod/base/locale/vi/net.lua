return {
  net = {
    alias = {
      cannot_vote_until = function(_1)
  return ("Bạn chưa thể bình chọn cho đến %s.")
  :format(_1)
end,
      choice = "Lựa chọn",
      hint = "Enter [Bình chọn] ",
      i_like = function(_1)
  return ("\"Tôi thích %s!\"")
  :format(_1)
end,
      message = "Danh hiệu yêu thích của bạn",
      need_to_wait = "Bạn cần đợi một chút trước khi gửi lượt bình chọn mới.",
      ok = "Đồng ý",
      prompt = "Bạn muốn bình chọn cho mục nào?",
      rank = function(_1)
  return ("%s")
  :format(ordinal(_1))
end,
      selected = "",
      submit = "Gửi danh hiệu của bạn.",
      title = "Hòm Phiếu",
      vote = "Bình chọn",
      you_vote = "Bạn đã bình chọn."
    },
    chat = {
      message = function(_1)
  return ("\"%s\"")
  :format(_1)
end,
      sent_message = function(_1, _2, _3)
  return ("%s %s nói, %s")
  :format(_1, _2, _3)
end,
      wait_more = "Bạn nghĩ mình nên đợi thêm chút nữa."
    },
    death = {
      sent_message = function(_1, _2, _3, _4)
  return ("%s %s %s tại %s %s")
  :format(_1, _2, _3, _4, 5)
end
    },
    failed_to_receive = "Nhận tin nhắn thất bại.",
    failed_to_send = "Gửi tin nhắn thất bại.",
    news = {
      bomb = function(_1, _2, _3, _4)
  return ("[Thời báo Palmia %s] Nổ bom nguyên tử tại %s")
  :format(_1, _4)
end,
      ehekatl = function(_1, _2, _3)
  return ("[Thời báo Palmia %s] %s %s nhận được Tượng Ehekatl")
  :format(_1, _2, _3)
end,
      fire = function(_1)
  return ("[Thời báo Palmia %s] Đại hỏa hoạn ở Noyel, có kẻ đã thả Người Khổng Lồ")
  :format(_1)
end,
      void = function(_1, _2, _3, _4)
  return ("[Thời báo Palmia %s] %s %s tiến tới Hư Không %s")
  :format(_1, _2, _3, _4)
end
    },
    wish = {
      sent_message = function(_1, _2, _3, _4)
  return ("%s %s mừng phát điên, %s %s")
  :format(_1, _2, _3, _4)
end
    }
  }
}
