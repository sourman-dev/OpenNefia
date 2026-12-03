return {
  casino = {
    blackjack = {
      choices = {
        bet = function(_1)
  return ("Cược %s phỉnh.")
  :format(_1)
end,
        quit = "Ta nghỉ."
      },
      desc = {
        _0 = "Trong Xì dách (Blackjack), tay bài có tổng điểm cao nhất sẽ thắng miễn là",
        _1 = "không vượt quá 21. J, Q, K tính là 10 điểm và A tính là 1 hoặc 11.",
        _2 = "Cược càng nhiều, phần thưởng càng hậu hĩnh.",
        _3 = "Bạn muốn đặt cược bao nhiêu phỉnh?"
      },
      game = {
        bad_feeling = "Tôi có linh cảm chẳng lành về lá bài này...",
        bets = function(_1)
  return ("Cược: %s")
  :format(_1)
end,
        cheat = {
          dialog = "Kẻ gian lận!",
          response = "Tôi không làm gì cả!",
          text = "Bạn bị bắt quả tang đang gian lận..."
        },
        choices = {
          cheat = function(_1)
  return ("Gian lận. (Khéo léo:%s)")
  :format(_1)
end,
          hit = "Rút thêm. (Vận may)",
          stay = "Dừng."
        },
        dealer = "Nhà cái",
        dealers_hand = function(_1)
  return ("Bài của nhà cái là %s.")
  :format(_1)
end,
        leave = "Tuyệt vời.",
        loot = function(_1)
  return ("%s đã được thêm vào danh sách chiến lợi phẩm!")
  :format(itemname(_1))
end,
        result = {
          choices = {
            leave = "Hừ...!",
            next_round = "Sang ván tiếp theo."
          },
          draw = "Trận đấu hòa.",
          lose = "Bạn thua rồi.",
          win = "Chúc mừng, bạn đã thắng."
        },
        total_wins = function(_1)
  return ("Chúc mừng! Bạn đã thắng %s ván liên tiếp.")
  :format(_1)
end,
        wins = function(_1)
  return ("Thắng: %s")
  :format(_1)
end,
        you = "   Bạn",
        your_hand = function(_1)
  return ("Bài của bạn là %s.")
  :format(_1)
end
      },
      no_chips = "Xin lỗi quý khách, có vẻ bạn không có phỉnh sòng bạc nào."
    },
    can_acquire = "Có vài món đồ bạn có thể nhận.",
    chips_left = function(_1)
  return ("Số phỉnh còn lại: %s")
  :format(_1)
end,
    talk_to_dealer = "Bạn nói chuyện với người chia bài.",
    window = {
      choices = {
        blackjack = "Tôi muốn chơi Xì dách.",
        leave = "Để sau."
      },
      desc = {
        _0 = "Chào mừng đến với sòng bạc <<Bánh Quy May Mắn>>!",
        _1 = "Bạn có thể cược số phỉnh đang có để thử vận may với các trò chơi.",
        _2 = "Chúc quý khách chơi vui vẻ."
      },
      first = {
        _0 = "Có vẻ đây là lần đầu quý khách ghé chơi.",
        _1 = "Chúng tôi xin tặng 10 phỉnh miễn phí để bạn chơi thử."
      },
      title = "Sòng bạc <<Bánh Quy May Mắn>>"
    },
    you_get = function(_1, _2, _3)
  return ("Bạn nhận được %s %s! (Tổng:%s)")
  :format(_1, _2, _3)
end,
    you_lose = function(_1, _2, _3)
  return ("Bạn mất %s %s. (Tổng:%s)")
  :format(_1, _2, _3)
end
  }
}
