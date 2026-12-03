return {
   ui = {
      menu = {
         config = {
            title = {
               individual = "Cài đặt riêng",
               default = "Cài đặt mặc định"
            },
            hint = {
               action = {
                  reset = "Đặt lại",
                  individual_settings = "Cài đặt riêng",
                  default_settings = "Mặc định"
               }
            },
            options = {
               talk_type = {
                  title = "Kiểu thoại",
                  choices = {
                     male = {
                        _0 = "Kiểu 0",
                        _1 = "Kiểu 1",
                        _2 = "Kiểu 2",
                        _3 = "Kiểu 3",
                        _4 = "Kiểu 4",
                        _5 = "Kiểu 5",
                        _6 = "Kiểu 6"
                     },
                     female = {
                        _0 = "Kiểu 0",
                        _1 = "Kiểu 1",
                        _2 = "Kiểu 2",
                        _3 = "Kiểu 3",
                        _4 = "Kiểu 4",
                        _5 = "Kiểu 5",
                        _6 = "Kiểu 6"
                     }
                  }
               },
               show_when_disabled = {
                  title = "Hiện khi tắt",
                  choices = {
                     disabled = "Không hiện",
                     once = "Một lần",
                     unlimited = "Không giới hạn",
                  }
               },
               x_offset = {
                  title = "Độ lệch X",
               },
               y_offset = {
                  title = "Độ lệch Y",
               },
               text_color = {
                  title = "Màu chữ",
               },
               bg_color = {
                  title = "Màu nền",
               },
               font = {
                  title = "Phông chữ",
               },
               font_size = {
                  title = "Cỡ chữ",
               },
               font_style = {
                  title = "Kiểu chữ",
                  choices = {
                     normal = "Thường",
                     bold = "Đậm",
                     italic = "Nghiêng",
                     underline = "Gạch chân",
                     strikethrough = "Gạch ngang",
                  }
               },
            },
            key_actions = {
               individual_config = "Cấu hình riêng",
               default_config = "Cấu hình mặc định"
            },
            topic = {
               category = "Danh mục"
            },

            test_text = "Thử nghiệm Bong bóng thoại",

            individual_setting = function(_1) return ("Cài đặt riêng: %s"):format(_1) end,
         }
      }
   }
}
