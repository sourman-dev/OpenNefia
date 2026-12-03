return {
  talk = {
    ignores_you = function(_1)
  return ("(%s phớt lờ bạn...)")
  :format(he(_1))
end,
    is_busy = function(_1)
  return ("(%s đang bận việc gì đó.)")
  :format(name(_1))
end,
    is_sleeping = function(_1)
  return ("(%s đang ngủ.)")
  :format(name(_1))
end,
    npc = {
      adventurer = {
        choices = {
          hire = "Tôi muốn thuê bạn.",
          join = "Gia nhập cùng tôi!"
        },
        hire = {
          choices = {
            go_back = "Để lần khác vậy.",
            pay = "Nghe cũng hợp lý đấy."
          },
          cost = function(_1)
  return ("Tôi nhận việc này với giá %s vàng, trong bảy ngày.")
  :format(_1)
end,
          you_hired = function(_1)
  return ("Bạn đã thuê %s.")
  :format(name(_1))
end
        },
        join = {
          accept = "Được thôi, tôi và bạn hẳn sẽ là một đội ăn ý đấy.",
          not_known = "Hả? Sao bạn lại nghĩ tôi muốn đi cùng? Tôi còn chưa biết rõ về bạn nữa là.",
          party_full = "Có vẻ nhóm của bạn đầy rồi. Khi nào sẵn sàng hãy quay lại tìm tôi.",
          too_weak = "Hả? Bạn chẳng xứng tầm đi cùng tôi đâu."
        }
      },
      ally = {
        abandon = {
          choices = {
            no = "Không.",
            yes = "Có."
          },
          prompt = function(_1)
  return ("(%s nhìn bạn buồn bã. Thật sự bỏ rơi %s?)")
  :format(name(_1), him(_1))
end,
          you_abandoned = function(_1)
  return ("Bạn đã bỏ rơi %s...")
  :format(name(_1))
end
        },
        choices = {
          abandon = "Tôi đành bỏ rơi bạn.",
          ask_for_marriage = "Tôi có thể cầu hôn bạn không?",
          make_gene = "Chúng ta tạo gen di truyền nhé.",
          silence = {
            start = "Im lặng nào.",
            stop = "Giờ bạn có thể nói rồi."
          },
          wait_at_town = "Đợi ở thị trấn nhé."
        },
        make_gene = {
          accepts = "*đỏ mặt*",
          refuses = "Không phải ở đây!"
        },
        marriage = {
          accepts = "Tôi rất sẵn lòng.",
          refuses = function(_1)
  return ("(%s nhẹ nhàng từ chối lời cầu hôn của bạn.)")
  :format(name(_1))
end
        },
        silence = {
          start = function(_1)
  return ("(%s ngừng nói...)")
  :format(name(_1))
end,
          stop = function(_1)
  return ("(%s ôm chầm lấy bạn.)")
  :format(name(_1))
end
        },
        wait_at_town = function(_1)
  return ("(Bạn ra lệnh cho %s đợi ở thị trấn.)")
  :format(name(_1))
end
      },
      arena_master = {
        choices = {
          enter_duel = "Tôi muốn vào đấu trường. [Đấu đơn]",
          enter_rumble = "Tôi muốn vào đấu trường. [Hỗn chiến]",
          score = "Cho tôi xem thành tích."
        },
        enter = {
          cancel = "Được thôi. Nếu đổi ý thì gọi ta.",
          choices = {
            enter = "Được rồi.",
            leave = "Thôi tôi xin kiếu."
          },
          game_is_over = "Hôm nay hết trận rồi. Ngày mai quay lại nhé.",
          target = function(_1)
  return ("Hôm nay đối thủ của ngươi là %s. Thấy thế nào?")
  :format(_1)
end,
          target_group = function(_1)
  return ("Đối thủ của ngươi là một bầy quái vật tầm cấp %s. Nghe dễ ăn nhỉ?")
  :format(_1)
end
        },
        streak = function(_1)
  return ("Chuỗi thắng của ngươi đã đạt %s trận liên tiếp rồi đấy. Cứ tiếp tục khuấy động khán đài đi. Mỗi mốc 5 và 20 trận thắng liên tiếp đều có thưởng hậu hĩnh.")
  :format(_1)
end
      },
      bartender = {
        call_ally = {
          brings_back = function(_1, _2)
  return ("(%s dắt %s từ chuồng ra.) Của bạn đây.")
  :format(name(_1), name(_2))
end,
          choices = {
            go_back = "Thôi bỏ đi.",
            pay = "Tôi trả."
          },
          cost = function(_1)
  return ("Được rồi. Chúng tôi đã chăm sóc đồng hành của bạn rất chu đáo. Chi phí là %s vàng.")
  :format(_1)
end,
          no_need = "Hả? Bạn đâu cần làm thế."
        },
        choices = {
          call_ally = "Gọi đồng hành của tôi về."
        }
      },
      caravan_master = {
        choices = {
          hire = "Thuê đoàn lữ hành."
        },
        hire = {
          choices = {
            go_back = "Thôi bỏ đi!"
          },
          tset = "thử nghiệm"
        }
      },
      common = {
        choices = {
          sex = "Tối nay làm tý vui vẻ không?",
          talk = "Trò chuyện.",
          trade = "Bạn có muốn trao đổi đồ không?"
        },
        hand_over = function(_1)
  return ("Bạn đưa ra %s.")
  :format(itemname(_1, 1))
end,
        sex = {
          choices = {
            accept = "Làm tới luôn.",
            go_back = "K-Khoan đã..."
          },
          prompt = "Ngươi... trông quyến rũ đấy. Ta mua ngươi.",
          response = "Tới đây nào!",
          start = "Được rồi, không quay đầu được nữa đâu!"
        },
        thanks = "Cảm ơn!",
        you_kidding = "Đùa tôi đấy à? "
      },
      guard = {
        choices = {
          lost_suitcase = "Đây là chiếc vali thất lạc tôi nhặt được.",
          lost_wallet = "Đây là chiếc ví đánh rơi tôi nhặt được.",
          where_is = function(_1)
  return ("%s đang ở đâu?")
  :format(basename(_1))
end
        },
        lost = {
          dialog = "Bạn thật tốt bụng khi cất công mang tới đây. Đúng là công dân gương mẫu!",
          empty = {
            dialog = "Hừm! Bên trong trống rỗng!",
            response = "Úi...!"
          },
          found_often = {
            dialog = {
              _0 = "Ồ, lại là bạn à? Sao bạn nhặt được ví hoài vậy?",
              _1 = "(...đáng ngờ thật)"
            },
            response = "Tôi nhặt được ngoài đường thật mà!"
          },
          response = "Không có gì đâu."
        },
        where_is = {
          direction = {
            east = "phía đông",
            north = "phía bắc",
            south = "phía nam",
            west = "phía tây"
          },
          dead = "À quên đi, người đó chết rồi.",
          very_close = function(_1, _2, _3)
  return ("Nhìn kỹ trước khi hỏi chứ, cứ quay sang %s là thấy.")
  :format(_3)
end,
          close = function(_1, _2, _3)
  return ("Tôi mới thấy %s cách đây một phút. Thử tìm về %s xem.")
  :format(basename(_2), _3)
end,
          moderate = function(_1, _2, _3)
  return ("Đi về %s một lát là bạn sẽ thấy %s.")
  :format(_3, basename(_2))
end,
          far = function(_1, _2, _3)
  return ("Nếu muốn gặp %s, bạn phải đi bộ về %s một quãng khá xa đấy.")
  :format(basename(_2), _3)
end,
          very_far = function(_1, _2, _3)
  return ("Bạn phải đi một quãng đường dài về %s mới gặp được %s.")
  :format(_3, basename(_2))
end
        }
      },
      healer = {
        choices = {
          restore_attributes = "Khôi phục thuộc tính cho tôi."
        },
        restore_attributes = "Đã trị liệu xong. Bảo trọng nhé!"
      },
      horse_master = {
        choices = {
          buy = "Tôi muốn mua một con ngựa."
        }
      },
      informer = {
        choices = {
          investigate_ally = "Tôi muốn nhờ bạn điều tra một đồng hành của tôi.",
          show_adventurers = "Cho tôi xem danh sách nhà thám hiểm."
        },
        investigate_ally = {
          choices = {
            go_back = "Không đời nào!",
            pay = "Đắt quá, nhưng thôi được."
          },
          cost = "10000 vàng."
        },
        show_adventurers = "Xong chưa?"
      },
      innkeeper = {
        choices = {
          eat = "Mang cho tôi chút gì đó để ăn.",
          go_to_shelter = "Đưa tôi vào hầm trú ẩn."
        },
        eat = {
          here_you_are = "Của bạn đây.",
          not_hungry = "Trông bạn đâu có đói lắm.",
          results = { "Ngon tuyệt.", "Cũng không tệ chút nào.", "Bạn chép miệng tấm tắc." }
        },
        go_to_shelter = "Hầm trú ẩn miễn phí cho tất cả mọi người. Nào, mời vào."
      },
      maid = {
        choices = {
          do_not_meet = "Tôi không muốn gặp ai cả.",
          meet_guest = "Vâng, giờ tôi sẽ ra tiếp khách.",
          think_of_house_name = "Nghĩ giúp tôi một cái tên hay cho ngôi nhà."
        },
        do_not_meet = "Vâng, thưa chủ nhân.",
        think_of_house_name = {
          come_up_with = function(_1)
  return ("Này, tôi vừa nghĩ ra một cái tên hay lắm! \"%s\", nghe thật duyên dáng phải không?")
  :format(_1)
end,
          suffixes = { function(_1)
  return ("Nhà %s")
  :format(_1)
end, function(_1)
  return ("Biệt thự %s")
  :format(_1)
end, function(_1)
  return ("Nhà chòi %s")
  :format(_1)
end, function(_1)
  return ("Tổ ấm %s")
  :format(_1)
end, function(_1)
  return ("Căn cứ %s")
  :format(_1)
end, function(_1)
  return ("Nơi ẩn náu %s")
  :format(_1)
end, function(_1)
  return ("Mái vòm %s")
  :format(_1)
end, function(_1)
  return ("Túp lều %s")
  :format(_1)
end, function(_1)
  return ("Nhà gỗ %s")
  :format(_1)
end, function(_1)
  return ("Ổ chuột %s")
  :format(_1)
end, function(_1)
  return ("Nhà kho %s")
  :format(_1)
end }
        }
      },
      moyer = {
        choices = {
          sell_paels_mom = "Tôi muốn bán mẹ của Pael."
        },
        sell_paels_mom = {
          choices = {
            go_back = "Đồ khốn máu lạnh.",
            sell = "Được thôi, lấy bà ấy đi."
          },
          prompt = "Xem ta có gì này! Một mụ đàn bà mặt quái vật. Đem ra làm trò tiêu khiển chắc hốt bạc. Bán cho ta với giá 50000 vàng không?",
          you_sell = "Bạn bán mẹ của Pael..."
        }
      },
      pet_arena_master = {
        choices = {
          register_duel = "Tôi muốn đăng ký đồng hành. [Đấu đơn]",
          register_team = "Tôi muốn đăng ký cả đội. [Đấu đội]"
        },
        register = {
          choices = {
            enter = "Tôi sẽ cử đồng hành ra đấu.",
            leave = "Thôi tôi xin kiếu."
          },
          target = function(_1)
  return ("Đối thủ tầm cấp %s. Muốn thử sức không? ")
  :format(_1)
end,
          target_group = function(_1, _2)
  return ("Đây là trận %s đấu %s. Đội đối thủ gồm toàn đồng hành dưới cấp %s. Thấy sao?")
  :format(_1, _1, _2)
end
        }
      },
      prostitute = {
        buy = function(_1)
  return ("Được thôi cưng, đưa trước cho em %s vàng nào.")
  :format(_1)
end,
        choices = {
          buy = "Tôi mua cô."
        }
      },
      quest_giver = {
        about = {
          backpack_full = "Hình như ba lô của bạn đầy rồi. Dọn bớt rồi hãy quay lại gặp tôi.",
          choices = {
            leave = "Để sau nhé.",
            take = "Tôi nhận việc này."
          },
          during = "Việc ủy thác thế nào rồi? Mọi thứ ổn cả chứ? ",
          here_is_package = "Bưu kiện đây. Nhớ chú ý hạn chót đấy. Tôi không muốn phải báo lính canh đâu.",
          party_full = "Hình như nhóm của bạn đầy rồi. Khi nào sẵn sàng hãy quay lại gặp tôi.",
          thanks = "Cảm ơn. Tôi trông cậy vào bạn đấy.",
          too_many_unfinished = "Này, bạn còn khá nhiều hợp đồng chưa làm xong đấy. Hoàn thành hết rồi quay lại gặp tôi."
        },
        accept = {
          harvest = "Tốt. Tôi sẽ dẫn bạn tới nông trại của tôi.",
          hunt = "Tuyệt! Tôi sẽ dẫn bạn tới chỗ đó, tiêu diệt sạch bọn chúng đi!",
          party = "Được rồi, giờ tôi sẽ đưa bạn tới bữa tiệc."
        },
        choices = {
          about_the_work = "Về công việc.",
          here_is_delivery = "Hàng giao cho bạn đây.",
          here_is_item = function(_1)
  return ("Đây là %s bạn cần.")
  :format(_1)
end
        },
        finish = {
          escort = "Chúng ta tới nơi rồi! Cảm ơn bạn!"
        }
      },
      servant = {
        choices = {
          fire = "Bạn bị sa thải."
        },
        fire = {
          choices = {
            no = "Không.",
            yes = "Có."
          },
          prompt = function(_1)
  return ("(%s nhìn bạn buồn bã. Thật sự sa thải %s?)")
  :format(name(_1), him(_1))
end,
          you_dismiss = function(_1)
  return ("Bạn đã sa thải %s.")
  :format(name(_1))
end
        }
      },
      shop = {
        ammo = {
          choices = {
            go_back = "Để lần khác.",
            pay = "Được thôi."
          },
          cost = function(_1)
  return ("Được chứ, để tôi xem bạn cần loại đạn nào... Rồi, nạp đầy toàn bộ đạn của bạn sẽ tốn %s vàng.")
  :format(_1)
end,
          no_ammo = "Nạp gì cơ? Trong túi bạn có viên đạn nào đâu."
        },
        attack = {
          choices = {
            attack = "Cầu nguyện với Thần của ngươi đi.",
            go_back = "K-Khoan! Tôi chỉ đùa thôi."
          },
          dialog = "Chết tiệt. Lại thêm một tên cướp tới phá đám việc làm ăn! Lính đánh thuê đâu, dàn đội hình!"
        },
        choices = {
          ammo = "Tôi cần nạp đạn cho vũ khí.",
          attack = "Chuẩn bị chết đi!",
          buy = "Tôi muốn mua đồ.",
          invest = "Cần người đầu tư vào cửa tiệm không?",
          sell = "Tôi muốn bán đồ."
        },
        criminal = {
          buy = "Tôi không làm ăn với tội phạm.",
          sell = "Tôi không làm ăn với tội phạm."
        },
        invest = {
          ask = function(_1)
  return ("Ồ, bạn muốn đầu tư vào tiệm của tôi à? Sẽ tốn %s vàng đấy. Mong là bạn mang đủ tiền.")
  :format(_1)
end,
          choices = {
            invest = "Đầu tư",
            reject = "Từ chối"
          }
        }
      },
      sister = {
        buy_indulgence = {
          choices = {
            buy = "Thành giao.",
            go_back = "Giá cắt cổ quá."
          },
          cost = function(_1)
  return ("Nhân danh toàn thể các vị thánh, ta sẽ ban cho con giấy xá tội, tất nhiên là phải có tiền rồi. Giá là %s vàng.")
  :format(_1)
end,
          karma_is_not_low = "Nghiệp lực của con chưa tệ đến mức đó. Phạm thêm vài tội nữa rồi quay lại nhé!"
        },
        choices = {
          buy_indulgence = "Tôi muốn mua giấy xá tội."
        }
      },
      slave_trader = {
        buy = {
          choices = {
            go_back = "Thôi bỏ đi.",
            pay = "Tôi trả tiền."
          },
          cost = function(_1, _2)
  return ("Được rồi. Để ta kiểm tra chuồng... Thế %s giá %s vàng thì sao? Ta nói thật là quá hời đấy!")
  :format(_1, _2)
end,
          you_buy = function(_1)
  return ("Bạn đã mua %s.")
  :format(_1)
end
        },
        choices = {
          buy = "Tôi muốn mua nô lệ.",
          sell = "Tôi muốn bán nô lệ."
        },
        sell = {
          choices = {
            deal = "Thành giao.",
            go_back = "Không đời nào."
          },
          price = function(_1)
  return ("Để xem nào... Hừm, đứa này dáng dấp được đấy. Ta trả ngươi %s vàng.")
  :format(_1)
end,
          you_sell_off = function(_1)
  return ("Bạn bán tống bán tháo %s.")
  :format(_1)
end
        }
      },
      spell_writer = {
        choices = {
          reserve = "Tôi muốn đặt trước vài cuốn sách."
        }
      },
      trainer = {
        choices = {
          go_back = "Thôi bỏ đi.",
          learn = {
            accept = "Dạy tôi kỹ năng này.",
            ask = "Bạn có thể dạy tôi những kỹ năng nào?"
          },
          train = {
            accept = "Huấn luyện tôi.",
            ask = "Huấn luyện tôi."
          }
        },
        cost = {
          learning = function(_1, _2)
  return ("Học %s sẽ tốn %s bạch kim.")
  :format(_1, _2)
end,
          training = function(_1, _2)
  return ("Huấn luyện %s sẽ tốn %s bạch kim.")
  :format(_1, _2)
end
        },
        finish = {
          learning = "Ta đã truyền dạy hết những gì mình biết về kỹ năng này. Giờ hãy tự rèn luyện đi.",
          training = "Làm tốt lắm. Ngươi còn nhiều tiềm năng phát triển hơn bất kỳ ai ta từng rèn giũa. Cứ tập tiếp đi."
        },
        leave = "Khi nào cần huấn luyện thêm thì quay lại tìm ta."
      },
      wizard = {
        choices = {
          identify = "Tôi cần bạn giám định một món đồ.",
          identify_all = "Giám định toàn bộ đồ của tôi.",
          investigate = "Thẩm định sâu một món đồ.",
          ["return"] = "Tôi muốn dùng phép Trở Về."
        },
        identify = {
          already = "Đồ của bạn đều đã được giám định hết rồi.",
          count = function(_1, _2)
  return ("Đã giám định hoàn toàn %s trên %s món đồ chưa rõ.")
  :format(_1, _2)
end,
          finished = "Đây, tôi đã giám định xong đồ cho bạn rồi.",
          need_investigate = "Bạn cần thẩm định sâu hơn để biết rõ về món này."
        },
        ["return"] = "Tôi đang luyện phép Trở Về. Bạn có muốn dùng thử dịch vụ không?"
      }
    },
    will_not_listen = function(_1)
  return ("%s không chịu nghe.")
  :format(name(_1))
end,
    window = {
      attract = "Hấp dẫn",
      fame = function(_1)
  return ("Danh vọng: %s")
  :format(_1)
end,
      impress = "Thiện cảm",
      of = function(_1, _2)
  return ("%s - %s")
  :format(_1, _2)
end,
      shop_rank = function(_1)
  return ("Hạng tiệm: %s")
  :format(_1)
end
    }
  }
}
