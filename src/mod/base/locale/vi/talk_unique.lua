return {
  talk = {
    unique = {
      abyss = {
        member = {
          dialog = function(_1, _2)
  return ("Chào mừng đến Hội Đạo Tặc, %s %s... Xin mời vào.")
  :format(_1, _2)
end,
          new_quota = function(_1)
  return ("Được rồi. Hội Đạo Tặc muốn ngươi đưa đồ ăn trộm vào lưu thông. Hãy trộm đồ rồi bán cho bất kỳ thương nhân nào. Khi tổng số tiền kiếm được đạt %s đồng vàng (gp), chúng ta sẽ xét thăng cấp cho ngươi.")
  :format(_1)
end
        },
        nonmember = {
          choices = {
            tell_me_about = "Kể cho tôi nghe về Hội Đạo Tặc.",
            want_to_join = "Tôi muốn gia nhập Hội Đạo Tặc."
          },
          dialog = "Dừng lại... cầu thang này dẫn xuống trụ sở Hội Đạo Tặc. Chỉ thành viên của Hội mới được phép vào.",
          ["end"] = {
            _0 = "Khá ấn tượng đấy... ngươi đã hoàn thành nhiệm vụ.",
            _1 = "Chúc mừng. Giờ ngươi đã là thành viên chính thức của Hội Đạo Tặc. Từ nay ngươi có thể dùng cầu thang này để vào trụ sở. Hãy luôn tuân thủ quy tắc của Hội và làm tròn nhiệm vụ."
          },
          joined = "Ngươi đã gia nhập Hội Đạo Tặc!",
          quota = "Ta đã nói những gì ngươi phải làm rồi. Đừng đóng thuế trong 4 tháng.",
          tell_me_about = "Hội Đạo Tặc gồm những chuyên gia dày dạn kinh nghiệm trong lĩnh vực bóng tối. Chúng ta cung cấp nhiều dịch vụ như thu mua đồ ăn trộm, giảm giá tại chợ đen và huấn luyện các kỹ năng liên quan. Nhưng để gia nhập Hội, ngươi phải vượt qua một bài kiểm tra khó nhằn mà phần lớn kẻ trộm tầm thường đều thất bại.",
          want_to_join = {
            _0 = "Vậy... ngươi muốn gia nhập Hội của chúng ta sao? Chúng ta ẩn mình trong bóng tối của xã hội. Ngươi phải giành được sự tin tưởng của chúng ta mới có thể bước chân vào Hội.",
            _1 = "Nhiệm vụ rất đơn giản. Ngươi không được đóng thuế trong suốt 4 tháng. Cứ xác định trước là lính gác sẽ truy lùng ngươi đấy. Nếu chưa sẵn sàng đối mặt thì cứ quên chuyện này đi."
          }
        }
      },
      ainc = {
        complete = "Yeeeeck! Yeee-eeeck! Ồ, lại là ngươi à.",
        quest = {
          bye = "Yeeeeck!",
          choices = {
            do_it = "Tôi sẽ làm giúp anh."
          },
          dialog = "Yeeeck! Không!! Tránh ra!! Tránh xa ta ra!! Yeeeee-eeeck! Khụ, ồ... xin lỗi. Ngươi... trông ngươi có vẻ là một nhà thám hiểm lão luyện. Ngươi có thể giúp ta một tay không? Ta cần chém đầu thủ lĩnh tộc Yeek để được thăng lên tước hiệp sĩ. Nhiệm vụ này quá sức với ta... yeeee-eeck! Không...! Khụ... Ta không muốn nhớ lại bất cứ thứ gì nữa. Làm ơn thực hiện nhiệm vụ này thay ta đi.",
          do_it = "Tuyệt vời! Nhiệm vụ này... ta không tài nào làm nổi. Lũ Yeek sống trong một hầm ngục ở phía tây nơi này. Ta trông cậy cả vào ngươi đấy.",
          ["end"] = "Ồ, ngươi mang cái đầu về rồi sao! Giờ ta có thể qua bài kiểm tra rồi. Cảm ơn ngươi rất nhiều.",
          waiting = "Yeeeeck! Không...! Đừng..! Mũi ta đấy..! Yeee-eeeck! Khụ, ồ, là ngươi à..."
        }
      },
      arnord = {
        complete = function(_1)
  return ("Mong rằng có dịp nào đó chúng ta lại được trò chuyện cùng nhau, %s!")
  :format(_1)
end,
        quest = {
          begin = {
            choices = {
              no = "Tôi chưa sẵn sàng.",
              yes = "Được rồi, lên đường thôi."
            },
            dialog = "Ngươi đã sẵn sàng lên đường chưa? Chúng ta cần ngươi chặn đứng đợt tấn công của đội quân cảm tử để câu giờ cho quân đội Palmia rút lui.",
            no = "Nhanh lên đấy!",
            yes = "Vậy ta sẽ dẫn ngươi ra chiến trường. Dù làm gì thì cũng đừng để chúng áp sát! Ta sẽ ra lệnh cho quân đội Palmia bắt đầu rút lui có trật tự."
          },
          choices = {
            no = "Nghe có vẻ... nguy hiểm đấy. Thôi cảm ơn.",
            yes = "Tôi nhận lời."
          },
          dialog = "Ngay lúc này, trung đoàn số 10 của quân đội Palmia đang bị kìm chân trong trận chiến với đội quân cảm tử! Địch đã xuyên thủng hỏa lực áp chế của chúng ta và giờ đang lao vào tấn công bằng bom cảm tử. Bọn chúng biết chắc mình sẽ chết và đang cố kéo cả chúng ta chết cùng. Làm sao ta có thể chiến đấu với kẻ thù chẳng màng đến mạng sống bản thân cơ chứ! Cứ đà này quân ta sẽ bị tiêu diệt hoàn toàn mất! Chúng ta cần ngươi góp sức và dẫn đầu đội quân tiếp viện.",
          ["end"] = "Làm tốt lắm. Ta không thể tin nổi ngươi vẫn còn sống trở về! Ta nghe tin các đồng đội đều bình an cả rồi. Không lời nào diễn tả hết lòng biết ơn của ta. Xin hãy nhận phần thưởng này.",
          no = "Ta rất tiếc khi nghe vậy.",
          yes = "Tạ ơn thần linh. Khi nào chuẩn bị xong hãy gọi ta. Nhớ mang theo vũ khí tầm xa đấy!"
        }
      },
      balzak = {
        complete = "Sạch sẽ! Đường phố Lumiest hôm nay thật sạch sẽ!",
        quest = {
          choices = {
            no = "Tôi không hứng thú.",
            yes = "Được thôi."
          },
          dialog = {
            _0 = "Khoan đã! Khoan!",
            _1 = "Ta là Balzak, công nhân vệ sinh chuyên nghiệp nổi tiếng đã quét dọn đường phố Lumiest suốt 10 năm qua. Ta chưa từng bỏ sót dù chỉ một mẩu rác làm bẩn thị trấn Lumiest xinh đẹp. Nhưng thời của ta hết rồi. Lũ quái vật gớm ghiếc giờ đang làm tổ dưới cống ngầm và mùi hôi thối lan khắp nơi. Nhà thám hiểm, ngươi là hy vọng duy nhất của ta. Hãy tiêu diệt chúng, tiêu diệt chúng vì ta đi!"
          },
          ["end"] = "Cái gì cơ! Ngươi làm được thật rồi sao? Quá đỉnh! Này, cầm lấy đi, ngươi xứng đáng nhận phần thưởng này.",
          no = "Được thôi. Ngươi thật tàn nhẫn.",
          waiting = "Ồ, là ngươi à. Chuyện ta nhờ ngươi sao rồi?",
          yes = "Đúng là câu ta muốn nghe! Lối vào cống ngầm nằm gần quán trọ đấy. Cẩn thận nhé, lũ đó khá dai sức đấy."
        }
      },
      conery = {
        complete = "À, là ngươi à. Ta mang ơn ngươi vì những gì ngươi đã làm. Ngươi thấy sao? Sao không gia nhập đơn vị của ta nhỉ?",
        quest = {
          bye = "Ta biết ngay ngươi sẽ từ chối mà... suy cho cùng, ai lại đi nhận cơ chứ?",
          choices = {
            bye = "Còn lâu.",
            do_it = "Cứ để tôi lo!"
          },
          dialog = "Phải làm sao với chuyện này đây... Này, người đằng kia... Ngươi đến thật đúng lúc quá. Yowyn đang đứng trước nguy cơ bị quân đoàn Nhân Ngưu hủy diệt. Thị trưởng Yowyn là bạn thân của ta, ta không nỡ bỏ mặc ông ấy trong cảnh khốn cùng. Ta muốn phái một phân đội đến tiếp viện nhưng không thể. Tình hình chính trị ở Palmia hiện quá bất ổn nên quân lính phải ở lại giữ thành. Bởi vậy ta mới nhờ đến một nhà thám hiểm như ngươi. Ngươi có sẵn lòng tấn công trại Nhân Ngưu giúp ta không? Ta sẽ hậu tạ ngươi xứng đáng.",
          do_it = "Sao cơ? Ngươi đồng ý ư? Tuyệt lắm... Hãy tiến đến Tổ Nhân Ngưu ở phía nam Yowyn và lấy đầu tên vua Nhân Ngưu về đây. Thượng lộ bình an.",
          ["end"] = "Ngươi đã trở về. Ta vẫn luôn đợi ngươi đấy. Ta đã nghe danh về vị anh hùng nghiền nát vua Nhân Ngưu rồi. Hãy nhận lấy thứ này như dấu ấn lòng biết ơn vĩnh cửu của ta.",
          waiting = "Có chuyện gì vậy? Ngươi phải khẩn trương lên. Yowyn đang lâm vào cảnh ngàn cân treo sợi tóc rồi."
        }
      },
      doria = {
        member = {
          dialog = function(_1, _2)
  return ("Chào mừng đến Hội Chiến Binh, %s %s... Xin mời vào.")
  :format(_1, _2)
end,
          new_quota = function(_1, _2)
  return ("Có nhiệm vụ cho ngươi đây. Hãy đi tìm và tiêu diệt %s %s. Sau đó chúng ta sẽ xét thăng cấp cho ngươi.")
  :format(_1, _2)
end
        },
        nonmember = {
          choices = {
            tell_me_about = "Kể cho tôi nghe về Hội Chiến Binh.",
            want_to_join = "Tôi muốn gia nhập Hội Chiến Binh."
          },
          dialog = "Dừng lại... cầu thang này dẫn xuống trụ sở Hội Chiến Binh. Chỉ thành viên của Hội mới được phép vào.",
          ["end"] = {
            _0 = "Khá ấn tượng đấy... ngươi đã hoàn thành nhiệm vụ.",
            _1 = "Chúc mừng. Giờ ngươi đã là thành viên chính thức của Hội Chiến Binh. Từ nay ngươi có thể dùng cầu thang này để vào trụ sở. Hãy luôn tuân thủ quy tắc của Hội và làm tròn nhiệm vụ."
          },
          joined = "Ngươi đã gia nhập Hội Chiến Binh!",
          quota = function(_1, _2)
  return ("Ngươi vẫn cần tiêu diệt thêm %s %s nữa.")
  :format(_1, _2)
end,
          tell_me_about = "Hội Chiến Binh gồm những bậc thầy dày dạn kinh nghiệm trong lĩnh vực chiến đấu. Chúng ta cung cấp nhiều dịch vụ như giảm giá giám định và phục hồi trang bị, cũng như huấn luyện các kỹ năng liên quan. Nhưng để gia nhập Hội, ngươi phải vượt qua một bài kiểm tra khó nhằn mà phần lớn chiến binh tầm thường đều thất bại.",
          want_to_join = {
            _0 = "Để gia nhập Hội Chiến Binh, trước tiên ngươi phải vượt qua bài thử thách để giành lấy sự tin tưởng của chúng ta. Chúng ta chỉ cần những thợ săn thiện chiến biết tuân thủ luật lệ và không hề nao núng ngay cả trong trận chiến tuyệt vọng.",
            _1 = function(_1, _2)
  return ("Nhiệm vụ giao cho ngươi là thế này. Tìm và tiêu diệt %s %s. Khi hoàn thành, hãy quay lại nói chuyện với ta.")
  :format(_1, _2)
end
          }
        }
      },
      erystia = {
        all_stones = {
          dialog = {
            _0 = function(_1)
  return ("Xem ra cuối cùng ngươi cũng thu thập đủ cả ba viên đá rồi, %s. Theo những thông tin chúng ta tìm hiểu được trong quá trình khai quật, những viên đá này chính là chìa khóa mở ra tầng sâu nhất của Lesimas. Tuy nhiên, hãy cẩn thận vì có những quái vật kinh hoàng ẩn náu dưới vực thẳm của Lesimas, và chúng ta cũng không biết những hang động ấy sâu đến nhường nào.")
  :format(_1)
end,
            _1 = "Đây sẽ là nhiệm vụ cuối cùng của ngươi. Việc này chẳng dễ dàng gì, nhưng thất bại là điều không thể chấp nhận. Việc hoàn tất cuộc khai quật Lesimas và tìm ra căn phòng cất giữ bộ điển tích hoàn toàn phụ thuộc vào ngươi. Nếu không đoạt được <Cội Nguồn Tội Ác>, chúng ta sẽ không bao giờ vạch trần được âm mưu mà Zanan đang giật dây.",
            _2 = "Nếu những gì Karam nói là thật, bộ điển tích sẽ do người anh họ của tiên vương Zashim là Zeome canh giữ. Zeome từng khét tiếng là một thuật sĩ cực kỳ hùng mạnh. Vào thời của hắn, hắn bỏ xa mọi pháp sư còn sống lúc bấy giờ. Ta không khuyên ngươi đối đầu với hắn trừ khi ngươi đã chuẩn bị cực kỳ kỹ lưỡng.",
            _3 = function(_1)
  return ("Chỉ lời nói thôi không đủ để bày tỏ lòng biết ơn của chúng tôi trước tất cả những gì ngươi đã làm. Chiếc nhẫn này là quà tặng từ Nữ hoàng Stersha. Chúng tôi cầu chúc ngươi thành công, %s.")
  :format(_1)
end
          },
          you_receive = "Ngươi nhận được chìa khóa tầng 25 của Lesimas. Nhật ký của ngươi đã được cập nhật."
        },
        introduction = {
          choices = {
            not_interested = "Tôi không hứng thú.",
            pledge_strength = "Tôi sẵn lòng dâng hiến sức mạnh cho Palmia."
          },
          dialog = function(_1)
  return ("Ngươi hẳn là %s. Ta đã nghe vài binh sĩ nhắc đến ngươi rồi. Tên ta là Erystia, ta đến vùng đất Nefia này để nghiên cứu lịch sử đằng sau các mê cung nơi đây. Đức Vua đã giao cho ta phụ trách đoàn thám hiểm điều tra Lesimas. Tiếc thay, do vô số trở ngại cùng lũ quái vật hung hãn ẩn náu trong hang động, cuộc điều tra của chúng ta hầu như chẳng tiến triển được bao nhiêu. Sẽ thật yên tâm biết mấy nếu có sức mạnh của những nhà thám hiểm như ngươi hậu thuẫn.")
  :format(_1)
end,
          not_interested = "Cũng phải thôi... nhưng nếu đổi ý thì cứ quay lại tìm ta bất cứ lúc nào.",
          pledge_strength = {
            dialog = {
              _0 = "Tuyệt vời. Thú thật là ta cũng ghét phải nói ra điều này, nhưng quân lính chính quy trong thành đến giờ gần như chẳng tích sự gì...",
              _1 = "Mục tiêu của chúng ta là tiến vào tầng sâu nhất của Lesimas và thu hồi <bộ điển tích> ẩn giấu tại đó. Một khi biết được bản chất thật sự của <bộ điển tích>, chúng ta có thể hoàn tất nghiên cứu về hầm ngục cổ đại này. Có lẽ nghe một lần ngươi chưa nhớ hết đâu, nên cứ thoải mái hỏi lại ta về chuyện này nhé.",
              _2 = "Giờ thì vào việc đầu tiên nào. Chúng ta cần ngươi điều tra tung tích của một đặc vụ bên ta. Anh ấy tên là <Karam>. Cũng như ngươi, anh ấy là một trong những nhà thám hiểm hàng đầu vùng đất này. Anh ấy đã đồng ý hỗ trợ cuộc thám hiểm vào Lesimas và đóng góp nhiều thông tin cho nguồn tin ít ỏi của chúng ta về các hang động. Tuy nhiên... đã nhiều tuần nay chúng ta bặt vô âm tín về anh ấy.",
              _3 = function(_1)
  return ("Nhiệm vụ của ngươi là tiến vào Lesimas và liên lạc với <Karam>. Trong báo cáo cuối cùng gửi về, anh ấy nói mình đang ở tầng 16. Nếu ngươi tìm thấy anh ấy, có lẽ cuộc khai quật này sẽ đi đúng quỹ đạo trở lại. Chúc may mắn, %s, hãy tìm ra chuyện gì đã xảy ra với <Karam>.")
  :format(_1)
end
            },
            you_receive = "Ngươi nhận được chìa khóa tầng 4 của Lesimas. Nhật ký của ngươi đã được cập nhật."
          }
        },
        investigation = {
          castle = {
            _0 = "<Đá Ma Thuật của Đức Vua>, cùng vô số châu báu khác, đang ngủ yên sâu trong hầm kho của Lâu Đài Cổ, nơi được xây dựng bởi một thế hệ hoàng tộc đã bị lãng quên từ lâu. Thế nhưng, hoàng tộc sau đó đã dời đô về Palmia và ngai vàng cũ của vương quốc dần rơi vào cảnh hoang phế đổ nát. Đã bao đời nay chẳng còn ai đặt chân vào tòa lâu đài cũ ấy nữa...",
            _1 = "Sau khi <Lãnh chúa Wynan> chiếm giữ lâu đài vào thế kỷ thứ nhất, ngay cả lũ côn đồ ở Derphy cũng khiếp sợ không dám bén mảng tới gần. Mức độ nguy hiểm trong lâu đài tương đương khoảng tầng 17 của Lesimas.",
            _2 = "Lời đồn kể rằng <Wynan> vẫn ngự trên ngai vàng cùng đội quân do chính tay hắn huấn luyện. Truyền thuyết nói cây kích chết chóc hắn mang theo, <Rankis>, có thể dễ dàng hút cạn sinh lực của kẻ địch. Ngươi nên tăng cường khả năng kháng âm ty (nether)... à, và hãy nhớ rằng nếu không căn thời gian hành động khôn ngoan thì hắn sẽ xé xác ngươi như xé mồi đấy."
          },
          choices = {
            lesimas = "Kể cho tôi nghe về Lesimas.",
            mission = "Nhắc lại nhiệm vụ cho tôi nghe.",
            stones = {
              castle = "Kể cho tôi nghe về Lâu Đài Cổ.",
              crypt = "Kể cho tôi nghe về Hầm Mộ Kẻ Bị Nguyền.",
              inferno = "Kể cho tôi nghe về Tháp Lửa."
            }
          },
          crypt = {
            _0 = "<Hầm Mộ Kẻ Bị Nguyền> là một hang động cổ xưa nơi lũ xác sống tụ tập thành từng bầy đông đúc. Đây là nơi nguy hiểm nhất trong ba cứ điểm. Vô số nhà thám hiểm lừng danh đã bỏ mạng trong hầm mộ này, chịu kiếp đọa đày lang thang vĩnh viễn như những xác sống.",
            _1 = "Ta tin rằng <Hắc Ác Quỷ Issizzle> đang cai quản khu hầm mộ này. Hắn là một tử linh sư (necromancer) cực kỳ hùng mạnh và cái tên của hắn gieo rắc kinh hoàng khắp đại lục. Issizzle bị bao phủ trong màn sương bí ẩn nên ta e là không thể kể thêm nhiều hơn được.",
            _2 = "Hầm Mộ Kẻ Bị Nguyền nằm dọc theo con đường nối giữa Vernis và Palmia. Mức độ nguy hiểm của hầm mộ tương đương khoảng tầng 25 của Lesimas. Ngươi cần phải chuẩn bị thật kỹ lưỡng trước khi mạo hiểm tiến vào đó."
          },
          dialog = function(_1)
  return ("%s, cuộc điều tra của ngươi tiến triển sao rồi? Cứ hỏi bất cứ điều gì ngươi muốn biết.")
  :format(_1)
end,
          inferno = {
            _0 = "Nếu đi về phía bắc từ Palmia, băng qua vùng đất hoang vu, cuối cùng ngươi sẽ thấy một ngọn tháp rực cháy hào quang lửa. Kẻ canh giữ ngọn tháp, một nữ phù thủy quyền năng tên <Quruiza Kẻ Lừa Dối Mắt Đỏ>, đang canh giữ <Đá Ma Thuật của Hiền Triết>.",
            _1 = "Ma thuật của Quruiza không phải thứ duy nhất ngươi phải dè chừng đâu, chồng của ả là <Thiết Long Corgon> đã thề dốc toàn lực bảo vệ ả. Chắc chắn ngươi cũng sẽ phải đối đầu với con rồng đó đấy.",
            _2 = "Chắc ta không cần nhắc ngươi điều này đâu, nhưng nếu định xông pha vào ngọn tháp, ngươi sẽ cần kháng nhiệt và lửa thật cao. Nếu thấy bên trong quá khắc nghiệt, ta khuyên ngươi nên tìm cách tự bảo vệ mình khỏi sức nóng trước khi quay lại. Mức độ nguy hiểm trong tháp tương đương khoảng tầng 15 của Lesimas."
          },
          lesmias = {
            _0 = "Lesimas là một trong vô số di tích cổ của Nefia. Nó là một phần quan trọng trong lịch sử Palmia. Tộc Eulderna từng muốn mang lại sự phồn vinh cho bản thân nhờ một báu vật của Nefia, thế nên vị vua thứ ba là Zashim cùng người anh họ Zeome đã tổ chức cuộc khai quật Lesimas.",
            _1 = "Cuối cùng, đức vua và người anh họ nhận được tin cuộc khai quật đã hoàn tất, nên họ cùng nhau tiến xuống tầng sâu nhất của Lesimas. Họ bước vào căn phòng tối tăm nơi tương truyền cất giữ bộ điển tích, nhưng nhiều giờ sau, chỉ một mình Vua Zashim bước ra khỏi gian phòng đó. Theo truyền thuyết, Vua Zashim đã nói với các cận thần những lời sau.",
            _2 = "Trong tay kẻ mạnh, nó ảm đạm vô hồn, không chút ma lực... thế nhưng... trong tay kẻ nhu mì, nó lại tỏa ánh sáng vàng rực rỡ không lời nào tả xiết. Nhưng dù ta có cố thế nào, ta cũng không thể cho ai khác thấy thứ ánh sáng ấy. Bộ điển tích sinh ra để nằm lại nơi vực sâu này mãi mãi. Chúng ta phải phong ấn nơi này lại. Anh họ ta sẽ không bao giờ trở ra từ những hang động này nữa.",
            _3 = "Và thế là họ dùng ma thuật hùng mạnh phong ấn hang động, rồi buộc phong ấn đó vào ba viên đá ma thuật. Họ trao mỗi viên đá cho một vệ thần quyền năng và đưa họ đến ba cứ điểm riêng biệt để canh giữ. Ta không nghĩ những kẻ canh giữ ấy biết được giá trị hay mục đích thật sự của những viên đá.",
            _4 = "Kể từ ngày đó, các thế hệ hoàng tộc Palmia nối tiếp nhau giữ gìn sắc lệnh của Vua Zashim và chúng ta luôn đánh lừa các quốc gia khác tin rằng trong Lesimas chẳng có thứ gì đáng giá cả."
          },
          mission = {
            excavation = {
              _0 = "Hãy hoàn tất cuộc khai quật Lesimas và tìm ra căn phòng cất giữ bộ điển tích. Rồi thu hồi <Cội Nguồn Tội Ác>.",
              _1 = "Nếu những gì Karam nói là thật, bộ điển tích sẽ do người anh họ của tiên vương Zashim là Zeome canh giữ. Zeome từng khét tiếng là một thuật sĩ cực kỳ hùng mạnh. Vào thời của hắn, hắn bỏ xa mọi pháp sư còn sống lúc bấy giờ. Ta không khuyên ngươi đối đầu với hắn trừ khi ngươi đã chuẩn bị cực kỳ kỹ lưỡng."
            },
            stones = {
              _0 = "Nhiệm vụ tiếp theo của ngươi là thu hồi ba viên đá ma thuật. Tương truyền rằng những viên đá đó là chìa khóa mở ra bí mật của Lesimas. Chúng ta đã biết vị trí của cả ba viên đá, nhưng cả ba nơi đều cực kỳ nguy hiểm. Trước tiên, ngươi nên do thám các khu vực đó, thu thập thông tin và rèn luyện sức mạnh.",
              _1 = function(_1)
  return ("Nhiệm vụ của ngươi là tiến vào Lesimas và liên lạc với <Karam>. Trong báo cáo cuối cùng gửi về, anh ấy nói mình đang ở tầng 16. Nếu ngươi tìm thấy anh ấy, có lẽ cuộc khai quật này sẽ đi đúng quỹ đạo trở lại. Chúc may mắn, %s, hãy tìm ra chuyện gì đã xảy ra với <Karam>.")
  :format(_1)
end
            }
          }
        },
        late = {
          _0 = "Ngươi làm tốt lắm.",
          _1 = "<Câu này chưa được dịch.>",
          _2 = "<Câu này chưa được dịch.>"
        },
        stones = {
          dialog = {
            _0 = function(_1)
  return ("Ta đã đợi ngươi trở về, %s. Ta mong Karam vẫn... không, chỉ cần nhìn ngươi là ta đoán ra rồi. Vậy là nỗ lực giải cứu của chúng ta đã quá muộn màng.")
  :format(_1)
end,
            _1 = "Vậy hãy khắc ghi lời nhắn của Karam vào lòng... Ta nhớ mình từng đọc về <Cội Nguồn Tội Ác> trong một cuốn sách ở đây. Hình như sách nhắc đến bộ điển tích như một bản ghi chép toàn diện về lịch sử vạn vật tại Irva. Nếu đúng như Karam nghi ngờ, Saimore đang toan chiếm lấy bộ điển tích để che đậy những kẽ hở trong câu chuyện của hắn thì chúng ta tuyệt đối không thể để hắn toại nguyện.",
            _2 = "Chắc ngươi cũng đã nghe tin dữ về Đức Vua. Toàn thể Palmia đều đau đớn trước sự ra đi của ngài, nhưng lúc này chúng ta không được phép chìm trong tang thương. Chúng ta phải tiếp tục tiến lên, vì Karam... và vì Đức Vua.",
            _3 = "Nhiệm vụ tiếp theo của ngươi là thu hồi ba viên đá ma thuật. Nhiều sử sách của chúng ta ghi lại rằng những viên đá đó là chìa khóa mở ra bí mật của Lesimas. Chúng ta đã biết vị trí của chúng, nhưng việc thực sự lấy được chúng chắc chắn nói dễ hơn làm rất nhiều. Trước tiên, ngươi nên do thám các khu vực, thu thập thông tin và rèn luyện sức mạnh.",
            _4 = "Hãy đến gặp ta bất cứ khi nào ngươi có thông tin hữu ích cho đoàn thám hiểm. Ta biết ngươi vừa mới trở về và chúng ta đang đòi hỏi quá nhiều ở ngươi, nhưng ta chẳng còn lựa chọn nào khác."
          },
          you_receive = "Ngươi nhận được chìa khóa tầng 17 của Lesimas. Nhật ký của ngươi đã được cập nhật."
        }
      },
      garokk = {
        dialog = "Không thấy ta đang bận à!"
      },
      gilbert = {
        complete = "À, dũng sĩ gan dạ nhất trong những người gan dạ. Làm một ly không? Muwahaha!",
        fame_too_low = "Cút đi. Ta không có hứng thú với mấy tên lính quèn yếu ớt. Muwahahaha!",
        quest = {
          begin = {
            choices = {
              no = "Vẫn chưa.",
              yes = "Xong rồi."
            },
            dialog = "Vậy ngươi đã chuẩn bị xong hết chưa?",
            no = "Chúng ta đang đợi ngươi đấy.",
            yes = "Hahaha! Cầu cho ân sủng của Opatos đồng hành cùng ngươi!"
          },
          choices = {
            no = "(Đừng dính vào.)",
            yes = "(Nghe ông ta nói.)"
          },
          dialog = {
            _0 = function(_1)
  return ("Nhân danh Opatos! Ngươi chính là %s lừng danh phải không? Ta có một việc muốn nhờ một người tầm cỡ như ngươi.")
  :format(_1)
end,
            _1 = "Ta là đại tá của Quân Giải Phóng Juere, Gilbert. Tuy không phải quân đội chính quy quốc gia, chúng ta vẫn quyết tâm giải phóng Lãnh thổ Juere khỏi ách chiếm đóng của lũ chó Yerles. Thế nhưng, quân ta đang chật vật tìm cách chọc thủng phòng tuyến kiên cố của chúng ở biên giới Palmia. Suy cho cùng, chúng ta chỉ có gươm giáo chống lại vũ khí tối tân của bọn chúng. Nếu tình hình cứ tiếp diễn thế này, quân ta e là sẽ bị xóa sổ hoàn toàn. Vậy nên ta hỏi ngươi, ngươi có bằng lòng cho chúng ta mượn sức mạnh không?"
          },
          ["end"] = "Muwahahahah! Muwahahahahaha! Mu-mu...wa..! *khụ* *khụ* Xin... xin lỗi. Dáng vẻ anh hùng của ngươi tung hoành trên chiến trường kinh ngạc đến mức ngay cả ta cũng phải chấn động. Nhờ vậy, Quân Giải Phóng đã có thể vượt qua biên giới Palmia. Xin hãy nhận phần thưởng này thay lời cảm tạ của ta.",
          no = "Mwahahaha! Đồ hèn nhát chết tiệt!",
          yes = "Mwahahaha! Tốt, tốt lắm. Chúng ta trông cậy vào ngươi đấy. Khi nào chuẩn bị xong, hãy đến nói chuyện lại với ta."
        }
      },
      icolle = {
        complete = "Ta không có thời gian tán gẫu đâu, ta đang bận làm thí nghiệm. Tránh ra!",
        quest = {
          alright = "Tốt tốt! Cầm lấy mấy quả cầu quái vật này đi. Ngươi biết cách dùng chứ? Đúng rồi, ném chúng vào quái vật khi nó sắp chết. Quả cầu sẽ không có tác dụng nếu quái vật có cấp độ quá cao, nên hãy cẩn thận. Hãy mang về cho ta năm con quái vật đã bắt được. À... và... *làm ơn* mang chúng về cho ta Ở BÊN TRONG quả cầu nhé!",
          bye = "Vậy thì tránh đường ra đồ ngốc!",
          choices = {
            alright = "Được rồi, để tôi xem có làm được không."
          },
          dialog = "Ồ ồ ồ! Ngươi đến *đúng* lúc lắm. Ta bận đến mức có khi phải nhờ cả mèo giúp việc mất. Ta đang nghiên cứu một lĩnh vực kỹ thuật di truyền cực kỳ kỳ diệu. Ngươi thấy đấy, ta có thể lấy hai sinh vật sống kết hợp lại để tạo ra một sinh vật mạnh mẽ hơn nữa! Đó chẳng phải là điều tuyệt vời nhất ngươi từng nghe sao? Ta cần năm vật thí nghiệm cho giai đoạn cuối cùng của cuộc thử nghiệm. Ngươi đi bắt giúp ta vài con được không? Ta sẽ thưởng cho ngươi cỗ máy ghép gen mà ta đang chế tạo.",
          ["end"] = "Thành công rồi! Thí nghiệm thành công mỹ mãn! Ngươi làm tốt lắm! Để bày tỏ lòng biết ơn, ta sẽ cho ngươi sử dụng cỗ máy ghép gen của ta. Nhớ giữ gìn nó cẩn thận đấy.",
          give = {
            deliver = function(_1)
  return ("Ngươi giao nộp %s.")
  :format(itemname(_1, 1))
end,
            do_not_have = "Để ta nhắc lại lần cuối... Ta cần năm mẫu vật để tiến hành. NĂM MẪU.",
            have = "Ồ ồ! Mẻ mẫu vật ngươi mang về thật tuyệt hảo. Cuối cùng ta cũng có thể bước vào giai đoạn cuối rồi."
          }
        }
      },
      kaneda_bike = {
        after_drug = {
          choices = {
            no = "Không hẳn.",
            yes = "Có!"
          },
          dialog = "Này, ngươi muốn cưỡi ta phải không?",
          no = "Nếu ngươi nói vậy.",
          yes = {
            dialog = "Phải thế chứ!",
            party_full = "Ối, hình như đội của ngươi đã đầy rồi."
          }
        },
        before_drug = {
          choices = {
            no = "Không đời nào.",
            yes = "Cầm lấy đi."
          },
          dialog = "Kia-kia là thuốc con nhộng! ...này, ngươi định đưa nó cho ta à?",
          yes = {
            dialog = "Tuyệt, ngươi thật tuyệt vời.",
            you_hand_him = "Ngươi đưa cho hắn một viên thuốc con nhộng."
          }
        },
        do_not_have_drug = "Tránh xa ta ra được không?"
      },
      karam = {
        dialog = {
          _0 = "Ai đó? Ra vậy... Erystia phái ngươi đi tìm ta... như ngươi thấy đấy ta bị thương nặng lắm rồi. Coi như đời ta tàn rồi phải không? Nhưng mà... giờ có ngươi ở đây, có lẽ ta sẽ không phải chết một cách vô ích nữa.",
          _1 = "Ta có chuyện muốn nhờ ngươi. Hãy chuyển lời nhắn này tới Erystia giúp ta... Nói với cô ấy rằng cô ấy nhất định phải tin lời ta: kẻ canh giữ bộ điển tích dưới tầng sâu của Lesimas không ai khác chính là em họ của tiên vương Zashim, Zeome. Chính hắn đang kiểm soát ma lực của bộ điển tích... hay... không, không chỉ bộ điển tích, mà là toàn bộ Lesimas. Hắn không còn là con người nữa... hắn là thứ gì đó... vượt ngoài sức tưởng tượng.",
          _2 = "Nhưng chuyện chưa dừng lại ở đó đâu... Ngươi cần phải biết rằng Saimore từ Zanan cũng đang nhắm tới bộ điển tích. Nhưng... tại sao chứ?",
          _3 = "Bộ điển tích mà Zeome nắm giữ... nó được gọi là <Cội Nguồn Tội Ác>. Người ta nói nó ghi chép về bóng tối vốn tồn tại trong thế giới này. Nhưng nếu câu chuyện được truyền tụng rộng rãi của Saimore về sự diệt vong của Rehm-Ido và khởi đầu kỷ nguyên Sierra Terre là thật, thì tại sao hắn lại săn lùng thánh vật đó?",
          _4 = "Saimore vẫn luôn thúc đẩy chiến tranh chống lại tộc Elea. Sự thật là lời bịa đặt của Saimore rằng khu rừng bất kính đã hủy diệt thế giới thời Rehm-Ido chỉ là một lời dối trá được dàn dựng công phu, và <Meshella> là có thật. Nhưng nếu thuyết của Saimore chỉ là màn lừa lọc nhằm châm ngòi chiến tranh, thì mục đích thực sự của hắn là gì? Ta có linh cảm rất xấu về tất cả chuyện này...",
          _5 = "Vai trò của ta trong câu chuyện này đến đây là hết... Với thương tích này ta không tài nào thoát ra nổi đâu... Hãy nhanh chóng mang lời nhắn của ta về kinh đô... và cầu cho các vị thần định mệnh phù hộ cho ngươi..."
        },
        dies = function(_1)
  return ("%s tự sát...")
  :format(basename(_1))
end
      },
      larnneire = {
        choices = {
          fairy_tale = "Cô có nhắc tới một câu chuyện cổ tích.",
          mission = "Sứ mệnh của hai người là gì?",
          north_tyris = "Kể cho tôi nghe về North Tyris."
        },
        dialog = "Tôi mừng là bạn đã khỏe lại. Chỉ vài phút trước thôi tôi còn tưởng bạn không qua khỏi rồi chứ.",
        fairy_tale = {
          _0 = "Có lẽ bạn từng nghe câu chuyện này rồi...",
          _1 = "Ngày xửa ngày xưa, có một vị hoàng tử bị mụ phù thủy biến thành hình hài một con quái vật xấu xí. Tuyệt vọng trước diện mạo gớm ghiếc của mình, chàng trốn vào một khu rừng xa cách vương quốc.",
          _2 = "Một ngày nọ, có cô gái chạy vào túp lều của chàng rồi ngất đi vì bị bầy sói cắn trọng thương. Chàng chữa trị cho nàng trong nỗi thấp thỏm rằng cơ thể xấu xí của mình sẽ làm nàng khiếp sợ. Nỗi sợ ấy chẳng mấy chốc thành sự thật khi nàng hét lên lúc tỉnh dậy.",
          _3 = "Thế nhưng, ngày tháng trôi qua, khi sức khỏe dần bình phục, cô gái đã nhận ra lòng tốt và sự bao dung ẩn sâu trong trái tim con quái vật ấy. Nàng quyết định sống cùng chàng.",
          _4 = "Họ cùng nhau vượt qua biết bao gian khó trong cuộc đời, và câu chuyện khép lại khi lời nguyền trên người hoàng tử cuối cùng cũng tan biến, con quái vật trở lại hình dáng cũ, một vị hoàng tử khôi ngô tuấn tú hoàn hảo. Hai người từ đó sống bên nhau rất hạnh phúc. Một cái kết có hậu... dẫu chỉ là một câu chuyện bình thường, bạn có thấy vậy không?",
          _5 = "Các trưởng lão ở Vindale thường kể cho tôi nghe những câu chuyện như thế. Nhưng tôi chưa bao giờ thích câu chuyện này. Có lẽ bởi tôi thấy đồng cảm với con quái vật ấy - người được nàng yêu thương bất chấp việc sự xấu xí của chàng đã bị bỏ lại ở một nơi nào đó."
        },
        mission = "Chúng tôi là sứ giả từ Vindale. Hành trình của chúng tôi kết thúc tại đây, trên vùng đất North Tyris, tại đại đô thị Palmia - nơi chúng tôi sẽ hội đàm với Đức Vua Xabi, một vị quân vương công minh và nhân hậu.",
        north_tyris = {
          _0 = "North Tyris là một lục địa nằm ở bán cầu tây của Irva. Rất nhiều thương nhân và lữ khách đặt chân lên mảnh đất North Tyris với giấc mộng đổi đời từ những phế tích cổ xưa của Nefia.",
          _1 = "Nếu bạn chưa chọn được điểm đến, có lẽ bạn nên ghé qua Vernis. Đó là một thị trấn khai mỏ nằm ở phía nam nơi này."
        }
      },
      lexus = {
        member = {
          dialog = function(_1, _2)
  return ("Chào mừng đến Hội Pháp Sư, %s %s... Xin mời vào.")
  :format(_1, _2)
end,
          new_quota = function(_1)
  return ("Chắc chắn rồi, có rất nhiều việc cho ngươi đây. Hiện tại, hãy thu thập các cuốn sách cổ và giải mã chúng. Khi ngươi tích lũy đủ %s điểm hội, chúng ta sẽ xét thăng cấp cho ngươi.")
  :format(_1)
end,
        },
        nonmember = {
          choices = {
            tell_me_about = "Kể cho tôi nghe về Hội Pháp Sư.",
            want_to_join = "Tôi muốn gia nhập Hội Pháp Sư."
          },
          dialog = "Dừng lại... cầu thang này dẫn xuống trụ sở Hội Pháp Sư. Chỉ thành viên của Hội mới được phép vào.",
          ["end"] = {
            _0 = "Khá ấn tượng đấy... ngươi đã hoàn thành nhiệm vụ.",
            _1 = "Chúc mừng. Giờ ngươi đã là thành viên chính thức của Hội Pháp Sư. Từ nay ngươi có thể dùng cầu thang này để vào trụ sở. Hãy luôn tuân thủ quy tắc của Hội và làm tròn nhiệm vụ."
          },
          joined = "Ngươi đã gia nhập Hội Pháp Sư!",
          quota = "Để vượt qua bài kiểm tra, ngươi cần tích lũy 30 điểm hội.",
          tell_me_about = "Hội Pháp Sư gồm những chuyên gia dày dạn kinh nghiệm trong lĩnh vực ma thuật. Chúng ta cung cấp nhiều dịch vụ như giảm giá sách phép, đặt trước sách phép và huấn luyện các kỹ năng liên quan. Nhưng để gia nhập Hội, ngươi phải vượt qua một bài kiểm tra khó nhằn mà phần lớn pháp sư tầm thường đều thất bại.",
          want_to_join = {
            _0 = "Vậy ngươi muốn gia nhập Hội của chúng ta sao? Chúng ta chỉ cần những pháp sư tinh anh. Hãy xem ngươi có xứng đáng trở thành một trong số chúng ta không nhé.",
            _1 = "Tại North Tyris có nhiều cuốn sách cổ được mã hóa bằng một thứ cổ tự đặc biệt. Nếu muốn vào Hội, hãy bỏ chúng vào hòm giao nộp sau khi ngươi đã giải mã xong, và chúng ta sẽ thưởng cho ngươi điểm hội.",
            _2 = "Ngươi cần tích lũy đủ 30 điểm hội để bước chân vào Hội Pháp Sư. Cho đến lúc đó, chúng ta không còn gì để nói nữa."
          }
        }
      },
      lily = {
        after_sold = "Ngươi thật tàn nhẫn.",
        progress = {
          early = "Ồ... xin lỗi vì để anh phải nhìn thấy tôi trong bộ dạng này. Cha của Pael mất khi con bé lên năm... ông ấy bị một bầy putit ăn thịt. Kể từ đó, con bé cứ quanh quẩn trong nhà mãi. Nó luôn đứng bên cửa sổ nhìn đám trẻ khác chơi đùa, ánh mắt thèm thuồng như muốn chạy ra nhập bọn. Tôi biết con bé đang giằng xé giữa việc trông chừng tôi và hòa nhập với thế giới bên ngoài. Trái tim nhỏ bé trong lồng ngực nó nhân hậu lắm. Nó hơi được nuông chiều một chút, nhưng là một đứa trẻ ngoan, hì hì.",
          end_life = {
            choices = {
              ["end"] = "(Kết liễu đời cô ấy.)",
              give = "(Đưa cô ấy thuốc chữa tha hóa.)",
              leave = "Vẫn còn hy vọng mà."
            },
            dialog = {
              _0 = function(_1)
  return ("%s, tôi có... tôi có một thỉnh cầu cuối cùng. Hãy cầm lấy con dao này và... *khóc nức nở*. Nếu bạn bè của Pael nhìn thấy tôi thế này, chúng sẽ hoảng sợ bỏ chạy rồi đối xử với con bé bằng sự sợ hãi và nghi kỵ. Chỉ cần con bé được hạnh phúc, tôi...")
  :format(_1)
end,
              _1 = "Làm ơn, tôi van anh đấy. Làm ơn giải thoát cho tôi khỏi nỗi thống khổ này..."
            },
            ["end"] = "C-cảm ơn... cảm ơn...",
            give = {
              dialog = "Dù có uống bao nhiêu đi nữa, cơ thể tôi cũng không trở lại bình thường được đâu... dù sao cũng cảm ơn anh...",
              you_hand_her = "Ngươi đưa cho cô ấy một lọ thuốc."
            },
            leave = "Anh... anh định ép tôi phải tiếp tục sống như thế này sao? Anh sẽ thấy trên đời này có biết bao nỗi đau đớn và khổ ải chẳng thể nào chữa lành bằng những lời lạc quan như thế đâu. Xin lỗi... hẳn anh hiểu rõ điều đó mà, nhưng... tôi sẽ đợi anh đổi ý."
          },
          festival = {
            choices = {
              give = "(Đưa cô ấy thuốc chữa tha hóa.)",
              take_care = "Bảo trọng nhé."
            },
            dialog = "Ồ, đã đến thời điểm này trong năm rồi sao. Tội nghiệp Pael, đáng lẽ con bé nên ngừng lo cho tôi mà đi chơi lễ hội. Trước đây chúng tôi vẫn thường đến tượng Thánh Jure cầu nguyện cùng nhau vào dịp này.",
            give = {
              dialog = "Ồ, cảm ơn anh. Anh thật có tấm lòng nhân hậu. Lọ thuốc này... tôi cảm giác thuốc có tác dụng tốt hơn trong dịp lễ hội đấy. Phải chăng đó là phước lành của Thánh Jure?",
              you_hand_her = "Ngươi đưa cho cô ấy một lọ thuốc."
            },
            take_care = "Cảm ơn vì đã ghé thăm tôi. Xin hãy tận hưởng lễ hội thật vui vẻ trong thời gian anh ở lại đây nhé."
          },
          last = {
            _0 = function(_1)
  return ("%s, xin lỗi vì để anh phải thấy tôi thế này... làm ơn đừng quay mặt đi... đừng bỏ chạy. Có lẽ bệnh tình của tôi đã tiến triển quá nặng rồi... thân hình méo mó gớm ghiếc này... tôi không bao giờ trở lại bình thường được nữa... căn bệnh đã ăn quá sâu rồi.")
  :format(_1)
end,
            _1 = "Dù anh không thể chữa khỏi cho tôi, tôi vẫn vô cùng cảm ơn tất cả những gì anh đã làm. Những nỗ lực của anh... không hề uổng phí đâu. Anh đã giúp Pael kết giao được rất nhiều bạn bè... thế chẳng phải đã quá đáng quý rồi sao.",
            _2 = "Thứ này chẳng đáng là bao, tôi biết, nhưng đây là chút tấm lòng mọn của tôi. Xin hãy nhận lấy những món quà này."
          },
          late = function(_1)
  return ("Rất vui được gặp anh, %s. Hửm? Anh bảo trông tôi vui lắm à? Hì hì, ngay trước khi anh tới, Pael vừa nặn một người tuyết ngoài sân đấy. Con bé bảo nó làm cùng các bạn. Từ khi cha nó mất đến giờ, tôi chưa từng thấy nó cười tươi như thế. Nhìn người tuyết ấy qua khung cửa sổ, lòng tôi ngập tràn niềm vui không sao tả xiết.")
  :format(_1)
end,
          mid = "Cảm ơn anh vì tất cả những gì đã làm cho mẹ con tôi. Thuốc đã giúp tôi gần như hết đau rồi. Nếu tôi khỏe lại được, tôi hứa sẽ chơi đùa cùng con gái cho thỏa thích... thật may là mấy ngày qua bọn trẻ hàng xóm cũng đã sang chơi. Pael có vẻ hơi nhút nhát, nhưng con bé cũng đã bắt đầu trò chuyện với chúng từng chút một. Tôi mong Pael có thể kết thêm thật nhiều bạn.",
          very_late = "*khụ* *khụ* Tôi... xin lỗi... tôi thấy... không khỏe... *hộc* *hộc*"
        }
      },
      lomias = {
        after = {
          choices = {
            get_out = "Cút khỏi nhà ta ngay!",
            nothing = "Không có gì."
          },
          dialog = "Gì thế?",
          get_out = {
            dialog = {
              _0 = function(_1)
  return ("%s nói đúng đấy. Thời gian còn lại của chúng ta không nhiều đâu. Ta phải lên đường thôi, Lomias.")
  :format(_1)
end,
              _1 = "Vâng. Palmia vẫn còn xa lắm. Có lẽ thật may khi chúng ta có được chút thời gian nghỉ ngơi trước khi mọi chuyện bắt đầu.",
              _2 = "Tạm biệt... hẹn ngày tái ngộ. Cầu cho phước lành của Lulwy luôn ở bên ngươi."
            },
            larnneire_died = "Ngươi... đồ khốn nạn!",
            leave = "Lomias và Larnneire rời khỏi hang động."
          }
        },
        begin = {
          _0 = "...ngươi... ngươi tỉnh rồi à? Đáng nể đấy. Ta đã bắt đầu lo rằng việc chăm sóc một nhà thám hiểm tầm thường sẽ làm lỡ chuyến đi gấp rút của chúng ta.",
          _1 = "Ngươi bị thương nặng và ngất lịm bên bờ sông. Thật may là chúng ta tìm thấy ngươi trước khi màn đêm u tối phủ xuống cả thung lũng này, cứ như thể chính nữ thần may mắn Ehekatl đã để mắt tới ngươi vậy.",
          _2 = "...dừng cái ánh mắt tò mò đó lại đi. Phải, chúng ta là những người con của Vindale - nơi người đời gọi là khu rừng bất kính. Dù tộc Elea bọn ta, những kẻ dị giáo cao quý nhưng vô tội, chẳng mấy hứng thú tốn thời gian rảnh trả lời từng câu hỏi ngớ ngẩn về giống loài mình, ngươi vẫn nên biết ơn số phận đi. Nếu không nhờ tiểu thư Larnneire chữa lành vết thương chí mạng cho ngươi, thì giờ ngươi chẳng còn ngồi đây nghe ta thuyết giảng đâu. Bởi tiểu thư không phải người Elea tầm thường và chỉ có cô ấy mới...",
          _3 = "Anh nói nhiều quá đấy Lomias, người bị thương trước mặt vẫn còn đang choáng váng kia kìa.",
          _4 = function(_1)
  return ("...ừ, tật xấu của tôi đấy. À mà này, %s...")
  :format(_1)
end,
          easter_egg = {
            _0 = "Hang động này... thật tốt để trú mưa. Lomias, vào gian trong kiểm tra xem có nguy hiểm gì ẩn nấp không.",
            _1 = "Rõ. Đợi ở đây nhé.",
            _2 = "...tiếng gì thế? ...Lomias, anh ổn chứ?",
            _3 = "Không sao đâu. Có vẻ hang này bị bỏ hoang lâu rồi. Ở lại đây tốt đấy.",
            _4 = "Ra vậy, thật tiện cho chúng ta... khoan đã Lomias, anh đang ôm cái gì thế?... Á! Putit!",
            _5 = "Đừng lo. Hình như mấy con putit này từng được ai đó nuôi làm thú cưng. Trông chúng cũng hơi... dễ thương đấy chứ.",
            _6 = "Hừ, nghe như ngay cả anh cũng có lúc mềm lòng nhỉ... Lại đây đi, người bị thương sắp tỉnh rồi.",
            something_is_killed = "Có thứ gì đó vừa bị giết.",
            ugh = "Áaaaa!",
            was_dream = "Đó chỉ là... một giấc mơ sao...?"
          },
          regain_consciousness = "Ngươi dần tỉnh lại."
        },
        tutorial = {
          after_dig = {
            dialog = "Có vẻ ngươi tìm thấy thứ gì đó rồi."
          },
          before = {
            choices = {
              no = "Tôi tự lo liệu được.",
              yes = "Tôi muốn chơi phần hướng dẫn."
            },
            dialog = "Xem ra ngươi chưa quen với vùng đất này lắm nhỉ. Trước khi rời đi, ta có thể bớt chút thời gian dạy cho ngươi vài bài học cơ bản.",
            yes = "Lựa chọn khôn ngoan đấy. Ta sẽ bắt đầu từ những điều căn bản nhất."
          },
          chests = {
            dialog = {
              _0 = "Hãy học một chút lịch sử của North Tyris nhé. Mảnh đất thiêng liêng do Palmia cai trị này nổi tiếng với các di tích cổ <<Nefia>>. Thỉnh thoảng những phế tích mới lại xuất hiện rồi biến mất do sự dịch chuyển bất thường của vỏ trái đất.",
              _1 = "Dưới tầng sâu nhất của mỗi phế tích đều có một chúa tể canh giữ kho báu lớn, thu hút vô số nhà thám hiểm tìm đến. Tuy nhiên, hãy tránh xa những phế tích vượt quá cấp độ hiện tại của ngươi. Có thể ngươi sẽ vớ bẫm, nhưng cũng có thể mất mạng đấy.",
              _2 = "Ngươi có thể tìm thấy các rương chứa chiến lợi phẩm trong phế tích. Có một cái ngay gần đây đấy, mở nó ra xem."
            },
            response = "Được."
          },
          combat = {
            finished = "Làm tốt lắm.",
            not_finished = "Giết sạch bọn chúng đi."
          },
          ["end"] = {
            dialog = {
              _0 = "Được rồi, xong xuôi cả rồi. Giờ hẳn ngươi đã biết cách sinh tồn tại North Tyris rồi đấy.",
              _1 = "(Ngươi đã hoàn thành phần hướng dẫn!)"
            }
          },
          equip = {
            choices = {
              alright = "Sẽ làm ngay.",
              done = "Xong cả rồi."
            },
            dialog = "Để trang bị vũ khí hoặc giáp, nhấn [c] rồi nhấn [9] để chọn [Mặc]. Lưu ý rằng nếu ngươi mặc trang bị bị nguyền, ngươi không thể tháo chúng ra theo cách thông thường và sẽ gặp vài hiệu ứng khó chịu. Cây cung đó bị nguyền rồi. Dùng cuộn giấy giải nguyền này để hóa giải lời nguyền cho nó đi.",
            done = {
              dialog = {
                _0 = "Tốt. Giờ nghe cho kỹ này.",
                _1 = "Khi di chuyển thẳng về phía mục tiêu, ngươi sẽ tự động tấn công nó bằng vũ khí cận chiến. Để dùng vũ khí tầm xa, ngươi có thể nhấn [z] rồi chọn [Bắn] hoặc chỉ cần nhấn [f] (Bắn). Ngươi sẽ bắn kẻ địch ở gần. Nếu muốn đổi mục tiêu, nhấn [*].",
                _2 = "Chuẩn bị đi. Ta sẽ triệu hồi vài con quái yếu. Hãy cố gắng hạ chúng bằng cung tên. Nhớ giữ khoảng cách với kẻ địch vì cung không hiệu quả ở cự ly gần đâu. Ta đã thả vài bình thuốc đề phòng ngươi bị thương. Ngươi biết cách dùng rồi chứ? Phải, dùng phím [x]."
              },
              lomias_releases = "Lomias thả ra những sinh vật nhỏ bé dễ thương."
            }
          },
          house = {
            dialog = {
              _0 = "Thấy chiếc rương có ổ khóa chứ? Rương khóa đòi hỏi kỹ năng mở khóa đủ cao và bộ đồ nghề phá khóa để mở. Ngươi cần luyện tập thêm mới mở được chiếc rương đó. Hãy nhớ, mấy cái rương nặng lắm đấy, tin ta đi, nếu không mở được khi đang ở trong hầm ngục thì cứ bỏ qua luôn. Ta từng thấy một gã ngốc vác cả cái rương trên lưng chạy vòng vòng rồi mất mạng đấy.",
              _1 = "Khi thám hiểm hầm ngục, ba lô của ngươi có thể bị nặng dần. Nhớ cất những món chưa cần dùng ở nhà nhé. Mang quá nặng sẽ làm chậm tốc độ di chuyển của ngươi.",
              _2 = "Cuối cùng, ta sẽ giải thích đôi chút về ngôi nhà của ngươi. Như ngươi đã biết, ngươi có thể cất giữ đồ đạc an toàn trong nhà. Và hòm lương bổng sẽ định kỳ được lấp đầy thêm vàng cùng vật phẩm. Dần dần ngươi có thể mua được một ngôi nhà mới.",
              _3 = "Ngươi có thể làm nhiều việc bằng bảng quản lý nhà trong nhà mình. Sau này hãy thử xem."
            }
          },
          identify = {
            choices = {
              alright = "Được, tôi sẽ thử.",
              done = "Xong rồi..."
            },
            dialog = {
              _0 = "Nhiều vật phẩm cần được giám định trước khi ngươi biết chính xác chúng là gì. Ngươi có thể giám định đồ bằng cách đọc một số cuộn giấy hoặc nhờ pháp sư trong thị trấn. Nhớ rằng dùng thuốc hoặc cuộn giấy chưa giám định rất nguy hiểm đấy.",
              _1 = "Vũ khí và giáp trụ cũng cần được giám định. Nếu mang theo chúng đủ lâu, ngươi sẽ mơ hồ cảm nhận được chúng tốt đến đâu. Nhưng để biết toàn bộ thông tin món đồ, ngươi bắt buộc phải giám định chúng.",
              _2 = "Giờ ta sẽ cho ngươi một cuộn giấy giám định. Đọc nó bằng phím [x] và giám định thỏi vàng ngươi vừa tìm thấy đi."
            },
            done = {
              dialog = {
                _0 = "(Lomias cười nhếch mép. Hình như hắn lén chôn nó từ lúc nào không hay.)",
                _1 = "Được rồi, giờ ta sẽ chỉ ngươi cách chiến đấu. Trước khi giao tranh, ngươi cần trang bị vũ khí. Lấy cây cung cũ cùng mũi tên của ta mà trang bị vào đi."
              }
            }
          },
          movement = {
            ate = {
              dialog = {
                _0 = "...ơ... ngươi ăn thật cái thứ đó luôn à? Thôi kệ vậy..",
                _1 = "Ngươi cũng có thể dùng các vật phẩm khác bằng phím [x]. Ví dụ, nếu muốn đọc sách, nhấn [x], nhấn [9] vài lần để chọn mục <Đọc>, rồi chọn cuốn sách ngươi muốn đọc.",
                _2 = "Giờ cho phép ta giải thích cách thực hiện hành động bằng phím [z]."
              },
              response = "Cái gì cơ!"
            },
            choices = {
              alright = "Được rồi.",
              ate = "Tôi ăn mất rồi."
            },
            dialog = {
              _0 = "Làm ơn nói với ta là ít nhất ngươi biết cách di chuyển đi. Đương nhiên bấm các phím mũi tên cũng được. Nhưng dùng bàn phím số (numpad) nếu có thì vẫn tốt hơn. Dùng bàn phím số giúp ngươi thao tác dễ dàng các phím hay dùng. Như [0] để nhặt đồ, [5] để qua lượt và [*] để chọn mục tiêu.",
              _1 = "Dù có rất nhiều hành động ngươi có thể làm, về cơ bản ngươi chỉ cần dùng 3 phím là tiếp cận hết được: [z], [x] và [c].",
              _2 = "Giờ hãy thử xem sao. Trước hết, ngươi cần thức ăn để sống. Nếu bụng đói meo, ngươi sẽ bị mất HP và tốc độ hành động bị chậm lại. Hãy đảm bảo luôn có đủ đồ ăn trong túi đồ.",
              _3 = "Này, cầm lấy miếng thịt này đi. Nhấn [x], sau đó nhấn [9] vài lần để chọn mục <Ăn>. Vào đó rồi thì chọn miếng thịt trên mặt đất."
            }
          },
          skills = {
            dialog = {
              _0 = "Ngươi có thể thi triển kỹ năng hoặc các hành động khác bao gồm húc và đào bằng cách nhấn [z]. Mẹo nhỏ cho ngươi: ngươi có thể húc cửa để phá khóa và húc cây để rụng quả. Cũng có thể dùng nó để đánh thức ai đó, nhưng chắc chắn họ chẳng vui vẻ gì đâu.",
              _1 = "Ngoài ra, hãy nhớ phím [space] là một phím cực kỳ hữu ích. Khi có vật thể dưới chân, nó sẽ tự động chọn hành động phù hợp nhất cho ngươi.",
              _2 = "Giờ thử luôn đi. Thử đào vài bức tường bằng cách nhấn [z] và chọn <đào>."
            },
            response = "Được."
          }
        }
      },
      loyter = {
        complete = "Có tiền rồi thì biến đi.",
        fame_too_low = "Mày là thằng quái nào thế?",
        quest = {
          begin = {
            choices = {
              no = "Chưa.",
              yes = "Rồi."
            },
            dialog = "Thế, ngươi sẵn sàng chưa?",
            no = "Nhanh cái chân lên.",
            yes = "Đi theo ta."
          },
          choices = {
            no = "Còn khuya, đồ sâu bọ.",
            yes = "Được thôi, làm tới đi."
          },
          dialog = {
            _0 = function(_1)
  return ("Này tên kia! Đứng lại! Ta từng thấy mặt mày rồi nhóc... %s... À phải rồi... Giờ ta nhớ ra rồi. Dạo này ngươi nổi danh khắp Tyris lắm phải không?")
  :format(_1)
end,
            _1 = "Muốn kiếm chút tiền nhanh không? Ta có một yêu cầu từ tổ chức của Zanan. Bọn họ cần một vật thí nghiệm để thu thập dữ liệu thử nghiệm. Hay nói thẳng là vật tế thần thì đúng hơn. *Nếu* ngươi sống sót trở về, ta sẽ trả ngươi đủ tiền ăn chơi trác táng đến tàn đời luôn. Quyết định nhanh lên."
          },
          ["end"] = "Ngươi còn sống trở về được cơ à... đáng kinh ngạc thật. Ngươi là kẻ đầu tiên và ta thề cũng là kẻ cuối cùng đấy. Các chỉ huy cấp cao của Zanan hẳn sẽ thấy đống dữ liệu này cực kỳ thú vị. Ta chẳng muốn một con quái vật vụng về như ngươi bọc hậu cho mình trên chiến trường đâu.",
          no = "Thế thì biến xéo đi đồ hèn không xương sống.",
          yes = "Tuyệt lắm. Báo cho ta biết khi nào ngươi chuẩn bị xong cho cái chết, ta sẽ đưa ngươi tới bãi thử nghiệm."
        }
      },
      marks = {
        complete = "Heh, đừng lo, ta sẽ không đột nhập vào nhà ngươi đâu.",
        fame_too_low = "Làm ơn để tôi yên.",
        quest = {
          bye = "Heh, khi nào có tiền thì quay lại nói chuyện với ta.",
          choices = {
            pay = "Được rồi, tôi trả."
          },
          dialog = {
            _0 = function(_1)
  return ("À, ngươi là %s lừng danh phải không? Ngươi đến thật đúng lúc. Phía bắc Kapul có một kim tự tháp bí ẩn; hẳn ngươi từng nghe danh rồi. Kim tự tháp đó đã tồn tại từ thuở Nefia còn là sa mạc cằn cỗi đến ngọn cỏ cũng không mọc nổi, và tương truyền bên trong chôn giấu kho báu cổ xưa. Tuy nhiên, nó bị phong ấn bởi thứ ma pháp kỳ quái nên không thể xâm nhập... à, TỪNG không thể xâm nhập.")
  :format(_1)
end,
            _1 = "Ta vừa nhận được một bức thư rất kỳ lạ. Kẻ gửi tự xưng là Tsen, chúa tể của Kim Tự Tháp. Hắn gửi thư mời ta bước vào kim tự tháp của hắn... Tuy nhiên, ta đâu có ngu ngốc đến mức đâm đầu vào cái bẫy như thế. Ta sẽ nhượng lại thư mời này cho ngươi. Đương nhiên, ta không cho không đâu. 20,000 vàng là nó thuộc về ngươi."
          },
          pay = "Thành giao. Ngươi có thể giữ lấy thư mời này."
        }
      },
      mia = {
        complete = "Mia vui vui lắm meo!",
        quest = {
          choices = {
            no = "Ôi... Trời ơi...",
            yes = "Tôi sẽ tìm giúp cô!"
          },
          dialog = "Không ai thấu nỗi khổ của Mia meo, không ai hiểu chuyện buồn của Mia đâu nyaa. Nya? Nhà thám hiểm? Ngươi tìm mèo bạc cho Mia nhé?",
          ["end"] = {
            _0 = "Meo meo! Ngươi mang mèo bạc về cho Mia rồi! Lại đây nào, ta không làm đau ngươi đâu, không cào ngươi đâu meo.",
            _1 = "Mia cảm ơn ngươi nhiều lắm. Ngươi có thể lấy báu vật của Mia nè!"
          },
          no = "Không chịu meo? Mia đợi ngươi được mà. Mia ngoan hiền lắm meo!",
          waiting = "Meow meow. Ngươi vẫn đang tìm mèo cho Mia hả?",
          yes = "Meow! Mia tin tưởng ngươi. Không được làm đau mèo đâu đấy!"
        }
      },
      miches = {
        complete = "Chào nhà thám hiểm! Ngài có muốn dùng chút trà không?",
        quest = {
          choices = {
            no = "Không phải lúc này.",
            yes = "Chắc chắn rồi."
          },
          dialog = {
            _0 = "À, ngài... nhà thám hiểm, ngài tìm đến đúng chỗ rồi đấy.",
            _1 = "Gần đây, sáng nào thức dậy thú nhồi bông của tôi cũng bị cắn nát bươm. Thế là đêm qua tôi thức trắng rình xem thử. Ngài biết tôi thấy gì không? Lũ Putit đang gặm nhấm thú nhồi bông của tôi! Tôi chắc mẩm chúng chui vào nhà qua cửa sổ thông sang nhà hàng xóm. Xin ngài đấy nhà thám hiểm, ngài diệt trừ lũ Putit giúp tôi được không?"
          },
          ["end"] = "Ơ? Ngài quét sạch lũ slime rồi sao? Cảm ơn ngài nhiều lắm. Đám thú nhồi bông của tôi cũng mừng rơn luôn. Này, có lẽ ngài sẽ thấy thứ này hữu ích đấy.",
          no = "Vâng... nhưng... nếu ngài đổi ý thì xin hãy quay lại nhé.",
          waiting = "Á! Thú nhồi bông của tôi hỏng hết rồi! Mau đi giết lũ Putit đi!",
          yes = "Tuyệt vời quá! Rắc rối nằm cả trong ngôi nhà ngay phía nam đây thôi."
        }
      },
      miral = {
        choices = {
          small_medals = "Tôi có vài đồng huy chương nhỏ.",
          upgrade_cart = "Ông nâng cấp xe đẩy giúp tôi được không?"
        },
        dialog = "Ồ ồ, khách quý nào đây, thật hiếm thấy! Một lữ khách ư? Ta đã đãi ngươi một bữa tiệc thịnh soạn rồi nếu hôm nay không phải Garokk đứng bếp. Ngươi biết đấy, tài nấu nướng của lão cũng thô kệch y như mấy món đồ lão rèn vậy. Thôi kệ, ngươi lặn lội tới tận đây rồi, ta có thể giúp gì cho ngươi?",
        small_medals = "Hô hô hô! Ngươi có huy chương nhỏ à! Đưa ta xem nào, đưa ta xem nào! Ngươi có muốn đổi chúng lấy một trong những tác phẩm tự hào của ta không?",
        upgrade_cart = {
          choices = {
            give = "Đây, cầm lấy mấy đồng huy chương này đi.",
            go_back = "Chắc thôi vậy."
          },
          dialog = function(_1)
  return ("Nâng cấp xe đẩy của ngươi à? Chuyện đó không khiến ta hào hứng lắm đâu, nhưng nếu ngươi đưa ta %s huy chương nhỏ thì ta sẽ suy nghĩ lại.")
  :format(_1)
end,
          give = {
            dialog = "Của ngươi đây.",
            limit_increased = function(_1)
  return ("Giới hạn trọng lượng xe đẩy của ngươi đã tăng thêm %s.")
  :format(_1)
end
          },
          go_back = "Hừ."
        }
      },
      noel = {
        complete = "Xem ra ngươi vẫn còn sống nhỉ. Chúc may mắn nhé, kẻ sát nhân vinh quang.",
        quest = {
          buy_nuke = {
            buy = "Đi đi, hãy khiến những đóa hồng đỏ thẫm rực rỡ nở rộ.",
            bye = "Vậy thì biến đi.",
            choices = {
              buy = "Tôi mua."
            },
            dialog = "Đây, ngươi cần một quả bom hạt nhân (nuke). Chỉ 12000 đồng vàng thôi."
          },
          bye = "Vậy thì tìm chỗ khác mà đứng đi, đồ hèn.",
          choices = {
            of_course = "Tất nhiên là tôi sẽ tham gia."
          },
          dialog = {
            _0 = "Này, ngươi không phải người quanh đây phải không? Ta ngửi mùi là biết ngay. Thế giới ngoài kia... đã dạy ta rằng kẻ yếu đuối tất yếu sẽ bị lợi dụng, chà đạp, rồi bị nhai nát và nuốt chửng trong tiếng gào thét vùng vẫy. Dân ở đây toàn một lũ thối nát, ngươi chẳng thể thu phục chúng bằng sự cảm thông hay lòng trắc ẩn đâu. Ngươi có bao giờ tự hỏi làm sao loại người như thế sống sót được không? Ngươi không muốn biết sao?",
            _1 = "Đơn giản lắm, chúng ta sống bằng cách hút máu kẻ khác. Lòng thù hận, sự căm ghét, thói tàn độc và bản tính tàn nhẫn không chùn tay là những sức mạnh duy nhất ngươi có thể trông cậy ở thị trấn này. Thế giới bên ngoài coi thường hạng người như chúng ta, vậy nên chúng ta sẽ bắt thế giới bên ngoài phải biết đến sức mạnh của mình. Này người lạ, sao ngươi không gia nhập thế giới của ta nhỉ?"
          },
          ["end"] = "Ta cảm nhận được rồi... nỗi thống khổ... sự bi ai... cơn đau đớn... Hôm nay ngươi đã giết rất nhiều người, ngươi nên tự hào vì điều đó. Trẻ con, thiếu nữ, đàn bà, ông già, người bệnh tật, kẻ yếu ớt, thậm chí cả những sinh linh chưa kịp chào đời hay thành hình. Cơ thể ta nóng bừng, phấn khích đến nghẹt thở... đêm nay ta chẳng ngủ nổi mất. Cảm ơn nhé, mấy thứ này là dành cho ngươi.",
          of_course = "Xem ra cuối cùng ngươi cũng cùng một giuộc với chúng ta. Ta không đãi ngươi tiệc chào mừng được, nhưng ta có thể kể cho ngươi một câu chuyện nhỏ thú vị. Mỗi khi tưởng tượng kẻ khác đau đớn, rên rỉ trong tuyệt vọng và khốn cùng, người ta lại nổi hết cả da gà. Thật tuyệt diệu! Ở quán trọ tại Palmia có một con thú nhồi bông nằm trên sàn trong phòng riêng. Hãy nhét quả bom này vào bên trong con thú đó giúp ta. Nếu ngươi nhấn chìm lũ kiến vô tri đó trong biển máu giúp ta, ta sẽ thưởng ngươi hậu hĩnh.",
          waiting = "Đi đi, hãy khiến những đóa hồng đỏ thẫm rực rỡ nở rộ."
        }
      },
      orphe = {
        dialog = {
          _0 = "Quả thực rất ấn tượng.",
          _1 = "<Câu này chưa được dịch.>",
          _2 = "<Câu này chưa được dịch.>",
          _3 = "<Câu này chưa được dịch.>",
          _4 = "<Câu này chưa được dịch.>",
          _5 = "<Câu này chưa được dịch.>"
        }
      },
      pael = {
        after_death = "Cút đi! Đừng bao giờ quay lại nữa! Đồ khốn nạn!",
        after_face = "Sao trông mẹ buồn thế nhỉ? Khuôn mặt mẹ có thay đổi nhưng mẹ vẫn là mẹ của cháu. Cháu biết bạn bè cháu cũng sẽ hiểu thôi... còn nếu họ không hiểu thì họ chẳng phải bạn của cháu! Cháu sẽ luôn ở bên cạnh mẹ. Mãi mãi.",
        after_sold = "Mẹ ơi... mẹ đi đâu rồi mẹ ơi?",
        before = "Mẹ cháu ốm nặng lắm... nhưng bác sĩ bảo mẹ mắc bệnh dịch ether và ông ấy không làm gì được cả...",
        festival = "Hôm nay trông mẹ khỏe hơn hẳn. Cháu ghét lễ hội vì ngoài kia đông người lắm, nhưng cháu mong Thánh Jure sẽ phù hộ cho mẹ!",
        give = {
          choice = "(Đưa cho cô bé một lọ thuốc chữa tha hóa.)",
          dialog = function(_1)
  return ("Th-thật sao ạ? Mẹ ơi, mẹ ơi! %s cho nhà mình thuốc chữa rồi! Mẹ sắp khỏe lại chưa ạ?")
  :format(_1)
end,
          do_not_have = "Đồ nói dối!",
          you_give = "Ngươi đưa cho cô bé một lọ thuốc."
        },
        progress = {
          _0 = "Cháu mong mẹ sớm khỏe lại!",
          _1 = function(_1)
  return ("Cảm ơn %s, anh tốt nhất trên đời! Mẹ cháu đang khỏe lên từng ngày rồi.")
  :format(_1)
end,
          _2 = function(_1)
  return ("A, chào %s. Nhờ có anh mà mẹ cháu đỡ hơn nhiều rồi! Nhưng... có vẻ mẹ vẫn cần thêm thời gian nữa mới thực sự bình phục.")
  :format(_1)
end,
          _3 = "Mấy hôm nay trông mẹ khỏe hơn hẳn rồi! Bác sĩ bảo mẹ sẽ ổn thôi. Mấy tuần qua cả các bạn nhỏ khác cũng sang thăm nữa. Cháu mong mẹ sớm ra chơi cùng bọn cháu...",
          _4 = function(_1)
  return ("%s ơi! Mẹ cháu... có chuyện gì đó không ổn rồi! Tự nhiên mẹ cư xử lạ lắm và... giờ cơ thể mẹ đang biến đổi và... ôi thần linh ơi...")
  :format(_1)
end,
          _5 = "Mẹ ơi! Mẹ có sao không? Mẹ ơi?",
          _6 = function(_1)
  return ("%s ơi, mẹ cháu có chuyện muốn nói với anh.")
  :format(_1)
end
        }
      },
      part_time_worker = {
        already_believe_in_jure = "À, ngươi đã thờ Jure rồi đúng không? Xin lỗi anh bạn, nhưng tụi này chỉ tìm tín đồ ký hợp đồng mới thôi.",
        choices = {
          no = "Không hứng thú.",
          yes = "Tôi sẽ trở thành tôi tớ trung thành của Jure."
        },
        dialog = "Chúng tôi đang chạy chiến dịch đặc biệt hỗ trợ ngươi gia nhập giáo phái! Trở thành huynh đệ của Jure ngay hôm nay để nhận miễn phí gối ôm hình Jure! Trong dịp lễ hội, ngươi cũng chẳng phải chịu phạt khi cải đạo đâu nhé. Còn chần chừ gì nữa? Đăng ký ngay thôi!",
        no = "Chết tiệt!",
        yes = {
          choices = {
            no = "Không.",
            yes = "Có."
          },
          dialog = "Okie, hỏi lại cho chắc thôi. Ngươi có thật sự muốn cải đạo không?",
          yes = "Cảm ơn nhé, anh bạn! Thế là mình đủ chỉ tiêu hôm nay rồi."
        }
      },
      poppy = {
        complete = "Gâu-gâu!",
        find = {
          choices = {
            take = "Ta sẽ đưa nhóc về"
          },
          dialog = "Gâu!",
          you_must_return = "Ngươi phải đưa chú chó con về an toàn."
        }
      },
      raphael = {
        bring_wife = {
          choices = {
            go_back = "Quên đi.",
            this_one = "Cô này thì sao?"
          },
          dialog = "Người nào? Ngươi đã dẫn ai đến cho ta xem mặt thế?",
          go_back = "Dẫn vợ ngươi tới đây cho ta!",
          this_one = {
            come_along = function(_1)
  return ("Vậy... đây là vợ ngươi hả? Tên nàng là %s à? Đừng ngại ngùng chứ, lại đây nào!")
  :format(_1)
end,
            ["end"] = "Nàng đúng là một tuyệt tác! Xem ra gu phụ nữ của chúng ta giống nhau đấy. Này, nếu ngươi dẫn cho ta thêm một cô tuyệt như thế này nữa, ta sẽ tặng ngươi thứ cực kỳ kinh ngạc.",
            leaving = "Á, anh định bỏ tôi lại với hắn sao!?",
            no_such_wife = "Hả?",
            not_human = "Cô ta... cô ta không phải--híiii--Cô ta thậm chí còn chẳng phải con--con ngườiiii..",
            not_married = "Ta muốn vợ của ngươi cơ, ngươi chưa cưới thì nói chuyện làm gì!"
          }
        },
        quest = {
          choices = {
            no = "Đừng có giễu cợt ta, đồ cặn bã bẩn thỉu.",
            yes = "Được thôi."
          },
          dialog = "Ngươi không biết ta là ai sao? Ta, không chút nghi ngờ, chắc chắn và chẳng cần ngại ngùng gì, chính là gã đàn ông quyến rũ nhất thị trấn này - nếu không muốn nói là cả North Tyris. Ta có thể có được bất kỳ người phụ nữ nào mình muốn. Ngay cả công chúa Palmia ta cũng cưa đổ được nếu thích. Thế nhưng, nghe hơi lạ, dạo gần đây ta phát chán trò chơi tình ái rồi. Thật lòng mà nói, ta muốn một người phụ nữ phục tùng ta vô điều kiện và không bao giờ phàn nàn. Sao ngươi không nhường cho ta một cô vợ của ngươi nhỉ? Ta sẽ cảm ơn ngươi lắm đấy.",
          no = "Xì, dù sao cũng chẳng quan trọng lắm.",
          yes = "Tuyệt lắm. Mang cho ta một cô gái trẻ đẹp nhé!"
        }
      },
      renton = {
        complete = "Tôi tự hỏi... cuộc đời mình thực sự có giá trị gì không?",
        quest = {
          brought = function(_1)
  return ("Bạn đã mang về %s cuốn sách chỉ vì tôi sao? Tôi xin cảm ơn. Nếu tôi nhớ không lầm thì bộ truyện này có bốn tập. Nếu bạn tìm đủ cả bốn tập cho tôi, tôi sẽ tìm cách đền đáp.")
  :format(_1)
end,
          brought_all = {
            dialog = {
              _0 = "Ồ! Đây chính là bộ truyện tranh của Rachel sao? Tôi thấy mình nên đọc chúng ngay... đã lâu lắm rồi. Cho tôi xin chút thời gian ngắm nhìn chúng nhé. Bức này... những bức này! Và cả bức này! Và... *Renton sùi bọt mép*",
              _1 = "...",
              _2 = "... ...",
              _3 = "... ... ...",
              _4 = "Và bức này nữa... *hộc* *hộc*",
              _5 = "*Một tia điên dại dâng lên trong mắt Renton* Những cuốn sách này... chỉ một thiên tài hội họa thực thụ mới vẽ được như thế. Chỉ nỗ lực thôi đơn thuần là không đủ... em gái tôi... dù con bé có cố gắng lâu đến đâu hay vất vả thế nào, cũng chẳng bao giờ vẽ nổi vẻ đẹp này. Nếu nữ thần may mắn thực sự tồn tại, tôi nên dâng hiến bản thân cho ngài ấy. Xin lỗi... đúng là bạn xứng đáng nhận phần thưởng. Tôi muốn ở một mình một lát... nếu bạn không phiền."
            },
            ehekatl = "Meo?"
          },
          dialog = {
            _0 = "Tài năng hay không tài năng... hễ thành công rồi thì điều đó còn quan trọng nữa đâu phải không? Em gái tôi tới Lumiest này với hy vọng trở thành họa sĩ. Con bé say mê vẻ đẹp của vạn vật, nhưng lại chẳng có năng khiếu hội họa. Nó đã cố gắng hết sức, ép bản thân vượt quá giới hạn để thành công, nhưng rốt cuộc vẫn bị từ chối và điều đó rút cạn sức sống khỏi nó. Người ở đây chế giễu và sỉ nhục nó; chẳng ai thấu hiểu nó cả. Rồi vào một ngày mùa đông, trong nỗi tuyệt vọng, nó đã nhảy xuống hồ tự vẫn.",
            _1 = "Tôi từng đinh ninh rằng... nỗi ám ảnh với hội họa đã hủy hoại sức khỏe của con bé. Sự tận tụy và khát khao danh vọng khiến nó xa lánh người thường. Thế nhưng, không lâu sau khi em tôi qua đời, một nữ họa sĩ thiên tài đặt chân tới Lumiest. Chẳng cần tốn chút công sức nào, mọi thứ em tôi hằng ao ước đều tìm đến cô ta. Danh tiếng, hạnh phúc, tiền tài...",
            _2 = "Được ban phước hay chịu cảnh bần hàn, tất cả chỉ là trò đùa của số phận và sự trùng hợp không thể tránh khỏi... Bạn có hiểu điều tôi đang cố nói không? Phải rồi, thật khó để tôi diễn tả chính xác cảm giác của mình lúc này. Chỉ là... có lẽ tôi không còn hiểu ý nghĩa của cuộc sống nữa... thế thôi.",
            _3 = "Tôi nhớ em gái tôi từng rất thích một bộ truyện thiếu nhi do một phụ nữ tên Rachel minh họa. Chắc chúng cực kỳ hiếm, thậm chí không thể tìm thấy nữa, nhưng... tôi muốn được đọc chúng dù chỉ một lần. Tôi cảm thấy có lẽ bạn hiểu được lòng tôi..."
          }
        }
      },
      rilian = {
        complete = "Xin chào!",
        quest = {
          bye = "Poppy ơi...",
          choices = {
            do_it = "Để tôi đi tìm cún con cho cháu."
          },
          dialog = "Ôi không, Poppy lại biến mất nữa rồi... Chắc nó lại lạc trong cái hang đó nữa rồi. Giờ phải làm sao đây, bố thì bận quá chẳng lo chuyện này được... Ôi, Nhà thám hiểm ơi, đi tìm Poppy giúp cháu với. Poppy ấy ạ? Nó là cún con của cháu, và cũng là bạn thân nhất của cháu đấy.",
          do_it = "Tuyệt quá! Cháu chắc chắn nó bị lạc trong cái hang mà nó vẫn hay vào chơi. Cái hang nằm ngay bên ngoài phía đông thị trấn thôi. Cảm ơn bác trước nhé.",
          ["end"] = "Poppy ơi, mày bình an rồi! Cảm ơn nhà thám hiểm nhé, bác cầm lấy cái này đi...",
          waiting = "Poppy đâu rồi ạ?"
        }
      },
      rogue_boss = {
        ambush = {
          choices = {
            surrender = "Tôi đầu hàng.",
            try_me = "Nhào vô thử xem."
          },
          dialog = function(_1, _2)
  return ("Dừng lại, dừng lại ngay, lữ khách. Ngươi thật là kẻ may mắn đấy. Đứng trước mặt ngươi là băng cướp huyền thoại khét tiếng \"%s\" mà chỉ cần nhắc tên thôi cũng đủ làm con nít nín khóc. Ấy thế mà bọn ta sẽ tha mạng cho ngươi chỉ với chút lộ phí %s đồng vàng cùng số hàng hóa của ngươi. Quả thật quá may mắn rồi còn gì.")
  :format(_1, _2)
end,
          surrender = "Lựa chọn khôn ngoan đấy.",
          try_me = "Có gan đấy. Nhưng quyết định của ngươi chắc chắn chẳng khôn ngoan đâu. Nơi này sẽ là mồ chôn của ngươi, nhóc con."
        },
        too_poor = "Xì, một tên ăn mày không xu dính túi. Thật tốn thời gian! Biến khuất mắt đi!"
      },
      shena = {
        complete = "Ồ, là anh đấy à, người hùng của chúng tôi.",
        quest = {
          choices = {
            no = "Đừng làm phiền tôi.",
            yes = "Tôi rất sẵn lòng giúp."
          },
          dialog = {
            _0 = "Chào mừng quý khách~!",
            _1 = "Xin lỗi, anh có rảnh một lát không? Mấy thùng rượu ở quán bar bị trộm mất rồi, làm ông chủ đang bực mình lắm. Nếu anh không bận, anh giúp chúng tôi một tay được không? Chắc chắn là lũ côn đồ đó làm, tôi dám khẳng định luôn. Bọn chúng chắc chắn đã dựng căn cứ ngay bên trong Vernis. Với đống bùn đất bọn chúng để lại khắp nơi, nhiều khả năng chúng đang tụ tập gần khu nghĩa trang."
          },
          ["end"] = "Vâng, tôi đã nghe phong thanh về chiến công của anh rồi. Dẹp được lũ bất lương đó thật nhẹ cả người. Tôi chẳng biết cảm ơn anh sao cho đủ nữa. Tuy chẳng đáng là bao, xin anh hãy nhận lấy thứ này như chút lòng thành của chúng tôi.",
          no = "Được rồi, nhưng làm ơn... hãy suy nghĩ lại nhé.",
          waiting = "Chào mừng! Chào mừng! Anh đã tìm thấy sào huyệt của bọn cướp chưa? Nó nằm ở gần khu nghĩa trang đấy.",
          yes = "Thật sao? Cảm ơn anh, chúng tôi thực sự rất biết ơn."
        }
      },
      slan = {
        dialog = {
          _0 = "Ngươi... ngươi đằng kia, nghe ta nói đây. *khụ* *khụ* T-ta là trinh sát của Palmia... Ta đã điều tra những hành tung kỳ lạ của Zanan tại Lesimas.... *khụ* Ta có một việc muốn nhờ...",
          _1 = "Kh-không còn thời gian để ta giải thích hết đâu.... vết thương của ta... *khụ* Nghe đây, Sierra Terre đang gặp nguy hiểm... bức thư này.. bức thư này... đây là hy vọng duy nhất của chúng ta....",
          _2 = "Ta chẳng còn lựa chọn nào ngoài tin tưởng ngươi.... *khụ* hãy mang bức thư này về Palmia.... T-ta van ngươi... Ngươi có thể lấy mọi thứ trên người ta... nên... làm.. ơn.."
        },
        dies = function(_1)
  return ("%s lặng lẽ trút hơi thở cuối cùng...")
  :format(basename(_1))
end,
        you_receive = "Ngươi nhận được một bức thư gửi Đức Vua Xabi. Nhật ký của ngươi đã được cập nhật."
      },
      stersha = {
        early = "Palmia là một vương quốc lâu đời giàu truyền thống, luôn tôn trọng hòa bình và tự do. Chế độ quân chủ chuyên chế đã lỗi thời từ lâu, nhưng người dân vẫn giữ lòng trung thành với các vị tiên vương và phu quân của ta, Đức Vua Xabi.",
        late = "Bi kịch của Đức Vua, và sự sụp đổ của thế giới chúng ta, Palmia đang... Sierra Terre đang trải qua những tháng ngày vô cùng gian khó.",
        mid = "Cả vương quốc đều suy sụp khi hay tin dữ về Đức Vua. Ngai vàng này... thiếu vắng ngài, thật lạnh lẽo biết bao."
      },
      strange_scientist = {
        choices = {
          replenish = "Tôi cần bổ sung thêm mấy quả cầu nhỏ.",
          reward = "Thế còn phần thưởng ông đã hứa với tôi thì sao?",
          turn_over = "(Giao nộp em gái nhỏ.)"
        },
        dialog = "Nhiều người cho rằng chúng ta cần giải thoát những cô bé này khỏi ách áp bức triền miên, nhưng cũng có lũ khốn nạn sẵn sàng sát hại các em vì tư lợi bản thân. Đúng thế đấy; người ta đồn ăn thịt các cô bé sẽ giúp cơ thể con người tiến hóa. Ta biết chắc chắn phải có cách tốt hơn để giúp các em... đừng quên điều đó. Hãy nhớ rằng nếu ngươi tước đoạt sinh mạng các em, sớm muộn gì ngươi cũng sẽ phải trả giá.",
        first = "Làm ơn, nghe ta nói đã. Nếu trên đường phiêu lưu ngươi tình cờ bắt gặp bất kỳ em gái nhỏ nào, xin hãy cứu giúp các em. Thoạt nhìn trông các em giống quái vật, nhưng ta đang thực hiện một nghiên cứu quan trọng nhằm đưa các cô bé trở về bản tính dịu dàng hay cười thuở trước. Xin ngươi đấy, ta van ngươi... hãy dùng những quả cầu này đưa các em gái nhỏ về đây cho ta. Ta sẽ vô cùng biết ơn, thậm chí có thể thưởng cho ngươi nữa.",
        replenish = "Vậy thì cầm lấy thứ này theo đi. Nhưng cẩn thận đấy, nó nặng lắm.",
        reward = {
          choose_one = "Ngươi có thể chọn 1 món đồ.",
          dialog = "Phải rồi... phần thưởng của ngươi đây. Các em gái nhỏ vẫn luôn nhặt giúp ngươi những thứ người dân đánh rơi trong thị trấn. Cứ tự nhiên chọn bất cứ thứ gì ngươi thích. Nếu muốn, ngươi có thể đợi đến khi nào bản thân đánh mất món gì thật giá trị rồi hãy nhận.",
          find = "Ngươi có tìm thấy thứ mình đang kiếm không?",
          not_enough = "Ngươi vẫn chưa mang về đủ số em gái cho ta. Mang thêm vài em nữa rồi chúng ta sẽ bàn chuyện phần thưởng."
        },
        saved_count = function(_1, _2)
  return ("Ngươi đã cứu em gái nhỏ %s lần và giết %s lần.")
  :format(_1, _2)
end,
        turn_over = {
          dialog = "Cảm ơn, ta rất trân trọng việc ngươi đã làm. Chẳng bao lâu nữa ta sẽ có thể thưởng cho ngươi thôi.",
          text = "Ngươi giao nộp em gái nhỏ."
        }
      },
      tam = {
        complete = "Chà... thật ra... tôi thấy ở quán trọ này còn thoải mái hơn ở nhà mình nữa.",
        quest = {
          choices = {
            no = "Không phải việc của tôi.",
            yes = "Không thành vấn đề."
          },
          dialog = "Này anh bạn, anh có... ờm... ổn với lũ mèo không? Chà, cái lũ bẩn thỉu... bọn sinh vật đó chiếm luôn nhà tôi rồi. Từ bữa đó tôi nhờ hết nhà thám hiểm này đến nhà thám hiểm khác dọn sạch lũ mèo khỏi nhà mà chẳng thấy ai quay lại cả. Chuyện quái gì đang xảy ra trong nhà tôi thế? Anh... anh vào nhà tôi ngó thử một cái được không?",
          ["end"] = "Cái gì cơ? Một gã thuần thú mèo tà ác á? Trời đất ơi... tôi chẳng hiểu sao lại có thứ quái gở như thế chiếm nhà mình nữa. Nhưng mà ờm... dù sao cũng cảm ơn nhé.",
          no = "Ờm... tùy vậy...",
          waiting = "Nhà tôi đã an toàn khỏi lũ mèo chưa?",
          yes = "Tạ ơn Trời. Nhà tôi nằm ở phía nam nơi này. Cẩn thận nhé, vì chẳng biết thứ gì đang trú ngụ trong nhà tôi đâu."
        }
      },
      whom_dwell_in_the_vanity = {
        dialog = "Để ta yên."
      },
      xabi = {
        early = {
          _0 = "Ngươi nói sao? Ngươi mang tin nhắn từ một trinh sát của ta về à? ...Được lắm, đưa ta xem nào.",
          _1 = function(_1)
  return ("Ta hiểu rồi... vậy là điều chúng ta lo sợ quả thực đã xảy ra. Nếu thế lực tà ác đã nhắm tới cổ vật ẩn giấu dưới tầng sâu Lesimas, thì vì danh dự của Quốc vương, ta buộc phải ngăn chặn nó... Ngươi hẳn đã mệt rồi, %s. Cho ta một lát để chuẩn bị phần thưởng xứng đáng cho công lao của ngươi hôm nay.")
  :format(_1)
end
        },
        late = "Mọi sự hỗ trợ ngươi dành cho chúng ta đều vô cùng đáng quý.",
        mid = "Trong thời buổi thế này, chúng ta không thể để những người đáng tin cậy ngồi yên gác kiếm được. Nếu ngươi sẵn lòng phụng sự Palmia, hãy đến gặp Erystia ở thư viện. Ta chắc chắn sẽ ban thưởng vinh hoa phú quý xứng đáng với sự hy sinh của ngươi."
      },
      zeome = {
        dialog = "Ngươi đã tiến được tới tận đây cơ đấy. Hiển nhiên là <Hỗn Mang> chẳng muốn giữ chút thể diện nào ngay cả trong chính tạo vật của chúng... Nefia. Chà, xem ra chúng chẳng để ta còn lựa chọn nào khác ngoài việc dạy cho ngươi một trận!"
      }
    }
  }
}
