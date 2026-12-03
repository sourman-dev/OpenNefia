return {
   sidequest = {
      journal = {
         title = "[Nhiệm vụ Phụ]",
         done = "[Hoàn thành]",
      },
      _ = {
         elona = {
            ambitious_scientist = {
               progress = {
                  _0 = function(_1)
                     return ("Icolle ở Port Kapul nhờ mình mang về 5 quả cầu quái vật đã thu phục. Mình còn cần mang thêm %s quả nữa.")
                        :format(_1)
                  end
               },
               name = "Nhà khoa học tham vọng Lv5"
            },
            cat_house = {
               progress = {
                  _0 = "Tam ở Yowyn nhờ mình dọn sạch lũ mèo trong nhà ông ấy. Ngôi nhà nằm ở phía nam Yowyn.",
                  _1 = "Mình đã giải thoát ngôi nhà của Tam khỏi lũ mèo. Để nhận thưởng, cần quay lại nói chuyện với Tam ở Yowyn."
               },
               name = "Ngôi nhà mèo Lv25"
            },
            defense_line = {
               progress = {
                  _0 = "Đại tá Gilbert ở Yowyn nhờ mình giúp lực lượng tự do Juere chống lại Quân đội Yerles. Hãy nói chuyện lại với ông ấy khi đã sẵn sàng.",
                  _1 = "Mình cần tiêu diệt Quân đội Yerles.",
                  _2 = "Mình đã thắng trận chiến. Giờ hãy mang tin vui về cho Đại tá Gilbert."
               },
               name = "Phòng tuyến Lv17"
            },
            guild_fighter_joining = {
               progress = {
                  _0 = function(_1, _2)
                     return ("Để gia nhập Hội Chiến Binh, mình cần hạ thêm %s %s rồi nói chuyện với lính gác hội ở Port Kapul.")
                        :format(_1, _2)
                  end
               },
               name = "Gia nhập Hội Chiến Binh"
            },
            guild_mage_joining = {
               progress = {
                  _0 = function(_1)
                     return ("Để gia nhập Hội Pháp Sư, mình cần tích thêm %s điểm hội rồi nói chuyện với lính gác hội ở Lumiest. Có thể kiếm điểm bằng cách thu thập cổ thư, giải mã chúng, rồi bỏ vào thùng giao nhận cạnh lính gác hội.")
                        :format(_1)
                  end
               },
               name = "Gia nhập Hội Pháp Sư"
            },
            guild_thief_joining = {
               progress = {
                  _0 = "Để gia nhập Hội Đạo Tặc, mình cần trốn thuế suốt 4 tháng, đồng nghĩa chắc chắn sẽ trở thành tội phạm."
               },
               name = "Gia nhập Hội Đạo Tặc"
            },
            kamikaze_attack = {
               progress = {
                  _0 = "Arnord ở Port Kapul nhờ mình tiếp ứng cho trung đoàn 10 Palmia đang bị cô lập trước đợt tấn công cảm tử dữ dội. Nên chuẩn bị kỹ rồi nói chuyện với Arnord khi sẵn sàng.",
                  _1 = "Mình phải giữ vững phòng tuyến để câu giờ cho quân đội Palmia rút lui. Sẽ có người đưa tin báo khi hoàn tất.",
                  _2 = "Mình đã sống sót qua đợt tấn công cảm tử. Phải mang tin vui này báo cho Arnord ở Port Kapul."
               },
               name = "Đợt tấn công cảm tử Lv14"
            },
            little_sister = {
               progress = {
                  _0 = "Một nhà khoa học kỳ lạ nhờ mình bắt các em gái nhỏ về cho cô ta. Để bắt một em gái nhỏ, mình phải hạ Big Daddy trước rồi ném quả cầu nhỏ vào em ấy."
               },
               name = "Em gái nhỏ Lv30"
            },
            mias_dream = {
               progress = {
                  _0 = "Mia ở Palmia muốn có một con mèo bạc, loài mèo cực kỳ quý hiếm. Nếu tình cờ bắt được một con, mình nên mang đến cho Mia."
               },
               name = "Giấc mơ của Mia Lv1"
            },
            minotaur_king = {
               progress = {
                  _0 = "Tướng Conery muốn mình đi săn thủ lĩnh Minotaur. Hang ổ của chúng nằm ở phía nam Yowyn.",
                  _1 = "Mình đã hạ thủ lĩnh Minotaur. Nên quay về Palmia để báo cho Tướng Conery."
               },
               name = "Vua Minotaur Lv24"
            },
            nightmare = {
               progress = {
                  _0 = "Loyter ở Vernis có một việc cực kỳ nguy hiểm nhưng thù lao rất hậu hĩnh. Mình cần chuẩn bị kỹ trước khi nói chuyện lại với anh ta.",
                  _1 = "Mình phải tiêu diệt toàn bộ quái vật trong bãi thử nghiệm.",
                  _2 = "Mình đã sống sót qua cơn ác mộng. Giờ hãy gặp Loyter ở Vernis để nhận phần thưởng."
               },
               name = "Ác mộng Lv50"
            },
            novice_knight = {
               progress = {
                  _0 = "Ainc ở Yowyn nhờ mình giúp bài kiểm tra thăng cấp của anh ấy. Mình cần vào hầm ngục của Yeek nằm ở phía tây Yowyn và hạ tên thủ lĩnh.",
                  _1 = "Mình đã đánh bại thủ lĩnh Yeek. Nên quay về Yowyn để báo cáo cho Ainc."
               },
               name = "Hiệp sĩ tập sự Lv8"
            },
            pael_and_her_mom = {
               progress = {
                  _0 = "Mẹ của Pael đang mắc Bệnh Ether và mình đã đưa cho Pael một lọ thuốc chữa tha hóa ở Noyel. Hãy đợi xem tình trạng của mẹ cô bé có thay đổi gì không.",
                  _1 = "Tình trạng của mẹ Pael đã có biến chuyển. Khi nào rảnh mình nên ghé thăm cô bé."
               },
               name = "Pael và mẹ Lv20"
            },
            puppys_cave = {
               progress = {
                  _0 = "Rilian ở Vernis nhờ mình tìm chú chó cưng tên Poppy trong hang chó con ở phía đông Vernis."
               },
               name = "Hang chó con Lv4"
            },
            putit_attacks = {
               progress = {
                  _0 = "Miches ở Vernis nhờ mình điều tra ngôi nhà ngay phía nam nhà cô ấy.",
                  _1 = "Mình đã quét sạch ổ Putit. Phải quay lại gặp Miches ở Vernis để báo tin."
               },
               name = "Putit tấn công Lv6"
            },
            pyramid_trial = {
               progress = {
                  _0 = "Mình nhận được thư mời đến kim tự tháp. Nó nằm ở phía bắc Port Kapul và được đồn là cất giấu kho báu lớn."
               },
               name = "Thử thách kim tự tháp Lv16"
            },
            guild_fighter_quota = {
               progress = {
                  _0 = function(_1, _2)
                     return ("Để thăng hạng trong Hội Chiến Binh, mình cần hạ thêm %s %s rồi nói chuyện với lính gác hội ở Port Kapul.")
                        :format(_1, _2)
                  end
               },
               name = "Chỉ tiêu Hội Chiến Binh"
            },
            guild_mage_quota = {
               progress = {
                  _0 = function(_1)
                     return ("Để thăng hạng trong Hội Pháp Sư, bạn cần tích thêm %s điểm hội rồi nói chuyện với lính gác ở Lumiest. Có thể kiếm điểm bằng cách thu thập cổ thư, giải mã chúng, rồi bỏ vào thùng giao nhận cạnh lính gác hội.")
                        :format(_1)
                  end
               },
               name = "Chỉ tiêu Hội Pháp Sư"
            },
            guild_thief_quota = {
               progress = {
                  _0 = function(_1)
                     return ("Để thăng hạng trong Hội Đạo Tặc, mình cần bán đồ ăn trộm với tổng giá trị %s vàng (gp) rồi nói chuyện với lính gác hội ở Derphy.")
                        :format(_1)
                  end
               },
               name = "Chỉ tiêu Hội Đạo Tặc"
            },
            rare_books = {
               progress = {
                  _0 = "Renton ở Lumiest đang tìm bộ sách cổ tích do Rachael viết. Nếu tình cờ tìm thấy, mình nên mang đến cho anh ấy. Bộ này có tổng cộng 4 cuốn."
               },
               name = "Sách hiếm Lv12"
            },
            red_blossom_in_palmia = {
               progress = {
                  _0 = "Noel ở Derphy nhờ mình đặt bom tại Palmia. Mình cần đặt nó ngay lên con gấu bông trong quán trọ.",
                  _1 = "Mình đã phá hủy Palmia thành công. Giờ chỉ cần quay về báo cho Noel ở Derphy."
               },
               name = "Hoa đỏ ở Palmia Lv14"
            },
            sewer_sweeping = {
               progress = {
                  _0 = "Balzak ở Lumiest muốn mình quét sạch toàn bộ cống ngầm. Lối vào cống nằm quanh khu vực quán trọ.",
                  _1 = "Mình đã dọn sạch cống ngầm. Cần báo lại cho Balzak ở Lumiest."
               },
               name = "Quét sạch cống ngầm Lv23"
            },
            thieves_hideout = {
               progress = {
                  _0 = "Lũ cướp đang hoành hành trộm cắp ở Vernis. Mình cần tìm ra và tiêu diệt hang ổ của chúng.",
                  _1 = "Lũ cướp đó đã bị xóa sổ. Giờ chỉ cần mang tin về báo cho Shena ở Vernis."
               },
               name = "Hang ổ đạo tặc Lv2"
            },
            wife_collector = {
               progress = {
                  _0 = "Raphael ở Port Kapul nhờ mình mang vợ của mình đến cho hắn. Đúng là đồ ngốc."
               },
               name = "Kẻ sưu tầm vợ Lv3"
            }
         }
      }
   }
}
