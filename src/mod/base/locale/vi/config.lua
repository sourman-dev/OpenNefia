return {
   config = {
      common = {
         assign_button = "Để gán nút, di chuyển con trỏ tới\nmột mục rồi bấm nút đó.",
         formatter = {
            every_minutes = function(_1)
               return ("Mỗi %s phút")
                  :format(_1)
            end,
            wait = function(_1)
               return ("Chờ %s")
                  :format(_1)
            end
         },
         menu = "Menu",
         no_desc = "(Không có mô tả.)",
         require_restart = "Mục có dấu * cần khởi động lại để áp dụng.",
         yes_no = {
            default = {
               no = "Không",
               yes = "Có"
            },
            enable_disable = {
               no = "Tắt",
               yes = "Bật"
            },
            high_low = {
               no = "Thấp",
               yes = "Cao"
            },
            on_off = {
               no = "Tắt",
               yes = "Bật"
            },
            play_dont_play = {
               no = "Không phát",
               yes = "Phát"
            },
            show_dont_show = {
               no = "Không hiện",
               yes = "Hiện"
            },
            slow_fast = {
               no = "Không (Nhanh)",
               yes = "Có (Chậm)"
            },
            unsupported = {
               no = "Không (chưa hỗ trợ)",
               yes = "Không (chưa hỗ trợ)"
            },
            use_dont_use = {
               no = "Không dùng",
               yes = "Dùng"
            }
         }
      },
      menu = {
         base = {
            default = {
               name = "Tùy chọn",
            },
            game = {
               name = "Cài đặt Trò chơi"
            },
            screen = {
               name = "Màn hình & Âm thanh"
            },
            net = {
               name = "Cài đặt Mạng"
            },
            anime = {
               name = "Hiệu ứng & Hoạt ảnh"
            },
            input = {
               name = "Điều khiển"
            },
            keybindings = {
               name = "Gán phím"
            },
            message = {
               name = "Tin nhắn & Nhật ký"
            },
            language = {
               name = "Ngôn ngữ"
            },
            theme = {
               name = "Giao diện",
               key_hint = {
                  increase_priority = "Ưu tiên+",
                  decrease_priority = "Ưu tiên-",
               }
            },
         }
      },
      option = {
         base = {
            extra_help = {
               doc = "Hiện bảng hướng dẫn phụ cho người chơi mới.",
               name = "Trợ giúp thêm"
            },
            attack_neutral_npcs = {
               doc = "Tấn công NPC trung lập khi đi đụng phải họ.",
               name = "Đánh NPC trung lập"
            },
            story = {
               doc = "Cho phép phát các đoạn cắt cảnh cốt truyện.",
               name = "Bật cắt cảnh"
            },
            default_save = {
               doc = "Bản lưu mặc định tự tải khi khởi động.\nDanh sách được quét khi mở game.\nNếu thiếu, hãy khởi động lại game.",
               name = "Bản lưu mặc định",
               variants = {
                  [""] = "Không có"
               }
            },
            hide_shop_updates = {
               doc = "Ẩn báo cáo bán hàng hằng ngày của các cửa tiệm bạn sở hữu.",
               name = "Ẩn tin cửa tiệm"
            },
            hide_autoidentify = {
               doc = "Ẩn thông báo tự nhận diện phẩm chất vật phẩm.",
               name = "Ẩn tự giám định"
            },
            skip_random_event_popups = {
               doc = "Bỏ qua cửa sổ bật lên của sự kiện ngẫu nhiên.\nSự kiện vẫn diễn ra và chọn phương án mặc định.",
               name = "Bỏ qua sự kiện"
            },
            autosave = {
               doc = "Tần suất tự động lưu game.",
               name = "Tự động lưu",
               variants = {
                  always = "Luôn luôn",
                  sometimes = "Thỉnh thoảng",
                  rarely = "Hiếm khi",
                  almost_never = "Hầu như không"
               }
            },
            default_return_to_title = {
               doc = "Nếu bật, đặt 'Về màn hình chính' làm mặc định trong menu thoát.",
               name = "Mặc định về Tiêu đề",
            },

            music = {
               doc = "Bật hoặc tắt nhạc nền.",
               name = "Nhạc nền*",
               yes_no = "config.common.yes_no.on_off"
            },
            midi_driver = {
               doc = "Trình phát nhạc MIDI.\nTrình chung hoạt động trên mọi nền tảng.\nMCI chỉ dành cho Windows.",
               name = "Trình MIDI",
               variants = {
                  generic = "Chung",
                  native = "MCI"
               }
            },
            midi_device = {
               doc = "Thiết bị phát MIDI.\nChỉ áp dụng khi dùng trình MIDI chung.",
               name = "Thiết bị MIDI"
            },
            sound = {
               doc = "Bật hoặc tắt hiệu ứng âm thanh.",
               name = "Âm thanh*",
               yes_no = "config.common.yes_no.on_off"
            },
            positional_audio = {
               doc = "Phát âm thanh theo hướng nguồn phát (như niệm phép, ăn uống, sát thương).",
               name = "Âm thanh định hướng"
            },
            screen_mode = {
               doc = "Chế độ toàn màn hình.",
               name = "Chế độ màn hình*",
               variants = {
                  desktop = "Toàn màn hình (Desktop)",
                  exclusive = "Toàn màn hình",
                  windowed = "Cửa sổ"
               }
            },
            object_shadows = {
               doc = "Hiện bóng dưới các vật phẩm trên mặt đất.",
               name = "Bóng vật phẩm",
               yes_no = "config.common.yes_no.slow_fast"
            },
            screen_resolution = {
               doc = "Độ phân giải màn hình.\nTùy chọn phụ thuộc vào phần cứng đồ họa.",
               name = "Độ phân giải*"
            },
            high_quality_shadows = {
               doc = "Vẽ bóng đổ ở chất lượng cao hơn.",
               name = "Chất lượng bóng",
               yes_no = "config.common.yes_no.high_low"
            },
            heartbeat = {
               doc = "Phát tiếng tim đập khi HP xuống thấp.",
               name = "Tiếng tim đập"
            },
            heartbeat_threshold = {
               doc = "Ngưỡng % HP còn lại để phát tiếng tim đập.",
               name = "Ngưỡng tim đập"
            },

            enable_net = {
               doc = "Bật hoặc tắt các tính năng mạng.",
               name = "Dùng Mạng"
            },

            attack_anime = {
               doc = "Phát hoạt ảnh khi tấn công cận chiến hoặc tầm xa.",
               name = "Hoạt ảnh đánh"
            },
            general_wait = {
               doc = "Số khung hình chờ cho hầu hết hoạt ảnh/hành động.",
               formatter = "config.common.formatter.wait",
               name = "Độ trễ chung"
            },
            title_effect = {
               doc = "Phát hiệu ứng sóng nước tại màn hình tiêu đề.",
               name = "Hiệu ứng Tiêu đề",
               yes_no = "config.common.yes_no.on_off"
            },
            auto_turn_speed = {
               doc = "Tốc độ các lượt tự động.",
               name = "Tốc độ tự động",
               variants = {
                  high = "Cao",
                  highest = "Cao nhất",
                  normal = "Thường"
               }
            },
            scroll = {
               doc = "Bật hiệu ứng cuộn bản đồ mượt mà.",
               name = "Cuộn mượt",
               variants = {
                  none = "Không",
                  player = "Chỉ người chơi",
                  all = "Mọi nhân vật"
               }
            },
            scroll_type = {
               doc = "Cách kết xuất chuyển động cuộn camera.",
               name = "Chất lượng cuộn",
               variants = {
                  smooth = "Mượt",
                  classic = "Cổ điển"
               }
            },
            window_anime = {
               doc = "Phát hiệu ứng mở cửa sổ cho một số menu nhân vật.",
               name = "Hoạt ảnh cửa sổ"
            },
            always_center = {
               doc = "Luôn giữ nhân vật ở giữa màn hình ngay cả khi đi gần rìa bản đồ.",
               name = "Luôn căn giữa"
            },
            alert_wait = {
               doc = "Số khung hình dừng chờ khi nhận thông báo quan trọng.",
               name = "Độ trễ cảnh báo"
            },
            screen_refresh = {
               doc = "Số khung hình chờ giữa mỗi lần cập nhật hiệu ứng thời tiết/ánh sáng.",
               formatter = "config.common.formatter.wait",
               name = "Làm mới màn hình"
            },
            anime_wait = {
               doc = "Số khung hình chờ cho hoạt ảnh chiến đấu & tự động.",
               formatter = "config.common.formatter.wait",
               name = "Độ trễ hoạt ảnh"
            },
            anime_wait_type = {
               name = "Kiểu chờ hoạt ảnh",
               variants = {
                  always_wait = "Luôn chờ",
                  at_turn_start = "Đầu lượt",
                  never_wait = "Không chờ"
               }
            },
            weather_effect = {
               doc = "Hiển thị hiệu ứng thời tiết (mưa, tuyết...).",
               name = "Hiệu ứng thời tiết"
            },
            background_effect_wait = {
               name = "Độ trễ hiệu ứng nền",
            },
            update_unfocused_ui_layers = {
               doc = "Cập nhật nền khi đang mở cửa sổ phụ.\nCẢNH BÁO: Tính năng thử nghiệm, dễ gây lỗi.",
               name = "Vẽ lại lớp nền",
            },
            scroll_when_run = {
               doc = "Hiển thị hiệu ứng cuộn màn hình khi chạy nhanh.",
               name = "Cuộn khi chạy"
            },
            skip_sleep_animation = {
               doc = "Bỏ qua hiệu ứng tối màn hình khi ngủ.",
               name = "Bỏ hoạt ảnh ngủ"
            },

            message_timestamps = {
               doc = "Thêm mốc lượt vào mỗi dòng nhật ký.",
               name = "Hiện mốc lượt"
            },
            message_transparency = {
               doc = "Độ mờ của các dòng thông báo cũ.",
               formatter = function(_1)
                  return ("%s %%")
                     :format(_1*10)
               end,
               name = "Độ trong suốt"
            },

            language = {
               name = "Ngôn ngữ*",
            },

            autodisable_numlock = {
               doc = "Tự tắt Numlock khi chơi (chỉ có tác dụng trên Windows).",
               name = "Tự tắt Numlock"
            },
            attack_wait = {
               doc = "Độ trễ giữa các đòn đánh liên tiếp khi đi đụng vào địch.",
               formatter = "config.common.formatter.wait",
               name = "Nhịp tấn công"
            },
            key_repeat_wait = {
               doc = "Số khung hình chờ giữa các lần lặp phím.",
               formatter = "config.common.formatter.wait",
               name = "Độ trễ lặp phím"
            },
            select_wait = {
               doc = "Số khung hình chờ ban đầu khi chọn mục.",
               formatter = "config.common.formatter.wait",
               name = "Độ trễ chọn mục"
            },
            run_wait = {
               doc = "Độ trễ bước chân khi chạy nhanh.",
               formatter = "config.common.formatter.wait",
               name = "Tốc độ chạy"
            },
            initial_key_repeat_wait = {
               doc = "Độ trễ giữa thao tác đầu tiên và lần lặp tiếp theo.",
               formatter = "config.common.formatter.wait",
               name = "Trễ lặp phím đầu"
            },
            walk_wait = {
               doc = "Độ trễ bước chân khi đi bộ.",
               formatter = "config.common.formatter.wait",
               name = "Tốc độ đi bộ"
            },
            key_wait = {
               doc = "Độ trễ giữa các lần bấm phím tắt.",
               formatter = "config.common.formatter.wait",
               name = "Độ trễ phím"
            },
            select_fast_wait = {
               doc = "Độ trễ khi giữ phím cuộn danh sách nhanh.",
               formatter = "config.common.formatter.wait",
               name = "Trễ chọn nhanh"
            },
            start_run_wait = {
               doc = "Số bước đi bộ trước khi chuyển sang chạy.",
               formatter = function(_1)
                  return ("Sau %s+1 bước")
                     :format(_1)
               end,
               name = "Trễ bắt đầu chạy"
            },
            select_fast_start_wait = {
               doc = "Số bước trước khi kích hoạt cuộn danh sách nhanh.",
               formatter = "config.common.formatter.wait",
               name = "Trễ bắt đầu chọn nhanh"
            },
         }
      }
   }
}
