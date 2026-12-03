return {
  talk = {
    visitor = {
      adventurer = {
        conversation = {
          dialog = function(_1)
  return ("Này %s, chuyến phiêu lưu sao rồi? Tôi chán đến chết nên quyết định ghé thăm bạn đây!")
  :format(basename(_1))
end,
          hold = function(_1)
  return ("Bạn có một cuộc trò chuyện thú vị cùng %s!")
  :format(name(_1))
end
        },
        drink = {
          cheers = "Cạn ly!",
          dialog = "Làm một ly cho tình bạn thêm thắm thiết nào!"
        },
        favorite_skill = {
          dialog = function(_1)
  return ("%s là một trong những kỹ năng tâm đắc của tôi đấy.")
  :format(_1)
end
        },
        favorite_stat = {
          dialog = function(_1)
  return ("Tôi rất tự hào về chỉ số %s của mình.")
  :format(_1)
end
        },
        friendship = {
          dialog = "Để chứng tỏ tình bằng hữu, tôi có món này tặng bạn!",
          no_empty_spot = "Nhà bạn chẳng còn chỗ trống nào cả..."
        },
        hate = {
          dialog = "Đồ cặn bã! Lần này ngươi hết đường chạy rồi!",
          text = "\"Nếm thử cái này đi!\"",
          throws = function(_1)
  return ("%s ném bom xăng.")
  :format(name(_1))
end
        },
        like = {
          dialog = "Này, cầm lấy đi!",
          wonder_if = "Không biết tụi mình có kết giao nổi 100 người bạn không nhỉ? ♪"
        },
        materials = {
          dialog = "Tôi nhặt được đống này dọc đường phiêu lưu. Nghĩ chắc bạn sẽ dùng tới.",
          receive = function(_1)
  return ("%s tặng bạn một túi đầy nguyên liệu.")
  :format(name(_1))
end
        },
        new_year = {
          gift = "Hôm nay tôi mang quà tới cho bạn nè, cầm lấy đi.",
          happy_new_year = "Chúc mừng năm mới!",
          throws = function(_1, _2)
  return ("%s ném cho bạn %s.")
  :format(name(_1), _2)
end
        },
        souvenir = {
          dialog = "Tôi chỉ tạt qua thăm bạn thôi. À, tình cờ cũng có món quà mang cho bạn đây.",
          inventory_is_full = "Túi đồ của bạn đầy mất rồi...",
          receive = function(_1)
  return ("Bạn nhận được %s.")
  :format(_1)
end
        },
        train = {
          choices = {
            learn = "Dạy tôi kỹ năng đó.",
            pass = "Chắc tôi xin kiếu.",
            train = "Huấn luyện tôi."
          },
          learn = {
            after = "Tuyệt vời! Bạn học xong kỹ năng chỉ trong nháy mắt. Rất vui vì giúp được bạn.",
            dialog = function(_1, _2)
  return ("Tôi có thể truyền dạy tuyệt kỹ %s với giá hữu nghị là %s bạch kim. Bạn có muốn tôi huấn luyện không?")
  :format(_1, _2)
end
          },
          pass = "Tôi hiểu rồi. Vậy để dịp khác tôi hỏi lại sau nhé.",
          train = {
            after = "Xuất sắc! Buổi tập đã hoàn tất. Tôi thấy bạn đã khai phá thêm được chút tiềm năng rồi đấy.",
            dialog = function(_1, _2)
  return ("Tôi có thể rèn luyện kỹ năng %s cho bạn với giá hữu nghị là %s bạch kim. Bạn có muốn tôi huấn luyện không?")
  :format(_1, _2)
end
          }
        }
      },
      beggar = {
        after = "Cảm ơn! Tôi sẽ không bao giờ quên ơn này.",
        cheap = "Đồ keo kiệt!",
        dialog = "Tôi chẳng còn xu nào mua cơm ăn cả. Bạn rủ lòng thương cho tôi xin vài đồng được không?",
        spare = function(_1, _2)
  return ("Bạn bố thí cho %s %s vàng.")
  :format(him(_2), _1)
end
      },
      choices = {
        no = "Không.",
        yes = "Có."
      },
      merchant = {
        choices = {
          not_now = "Không phải lúc này.",
        },
        dialog = "Hôm nay là ngày may mắn của bạn đấy. Bình thường tôi chẳng cho dân thường xem hàng giảm giá đâu, nhưng hôm nay tâm trạng tôi đang phơi phới...",
        regret = "Mong là lát nữa bạn đừng hối hận đấy nhé."
      },
      mysterious_producer = {
        no_turning_back = "Được rồi, không quay đầu được nữa đâu!",
        want_to_be_star = "Bạn muốn trở thành ngôi sao không?"
      },
      punk = {
        dialog = "Nào, sẵn sàng chưa đấy?",
        hump = "Hự!"
      },
      receive = function(_1, _2)
  return ("Bạn nhận được %s từ %s!")
  :format(_1, name(_2))
end,
      trainer = {
        after = "Tốt lắm. Bạn cho thấy rất nhiều tiềm năng đấy.",
        choices = {
          improve = function(_1)
  return ("Tôi muốn cải thiện %s.")
  :format(_1)
end,
          not_today = "Hôm nay thì không."
        },
        dialog = {
          member = function(_1, _2)
  return ("Là thành viên của %s, bạn phải trui rèn tài năng để xứng với danh tiếng của chúng ta. Chỉ với %s bạch kim, tôi sẽ nâng cao tiềm năng thiên phú cho bạn.")
  :format(_1, _2)
end,
          nonmember = function(_1)
  return ("Tập luyện! Tập luyện! Cuối cùng, thứ duy nhất cứu mạng bạn chính là tập luyện! Chỉ với %s bạch kim, tôi sẽ nâng cao tiềm năng thiên phú cho bạn.")
  :format(_1)
end
        },
        no_more_this_month = "Tháng này hết lượt huấn luyện rồi.",
        potential_expands = function(_1, _2)
  return ("Tiềm năng %s của %s tăng vọt.")
  :format(_2, name(_1))
end,
        regret = "Bạn sẽ phải hối hận đấy!"
      },
      just_visiting = "Tôi chỉ ghé qua chào một tiếng thôi."
    }
  }
}
