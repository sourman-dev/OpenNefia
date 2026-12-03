return {
  building = {
    built_new = function(_1)
  return ("Bạn đã xây một %s!")
  :format(_1)
end,
    built_new_house = "Bạn đã xây một ngôi nhà mới!",
    can_only_use_in_world_map = "Chỉ dùng được ở bản đồ thế giới.",
    cannot_build_anymore = "Không thể xây thêm công trình nữa.",
    cannot_build_it_here = "Không thể xây ở đây.",
    home = {
      design = {
        help = "Chuột trái để đặt ô, chuột phải để chọn ô dưới con trỏ, phím di chuyển để dời vị trí, nhấn Enter để mở danh sách ô, phím Hủy để thoát."
      },
      move = {
        dont_touch_me = function(_1)
  return ("%s\"Đừng chạm vào ta!\"")
  :format(basename(_1))
end,
        invalid = "Vị trí không hợp lệ.",
        is_moved = function(_1)
  return ("%s đã được chuyển đến vị trí mới.")
  :format(basename(_1))
end,
        where = function(_1)
  return ("Bạn muốn chuyển %s đi đâu?")
  :format(basename(_1))
end,
        who = "Chuyển ai?"
      },
      rank = {
        change = function(_1, _2, _3, _4, _5)
  return ("Giá trị nội thất:%s Giá trị gia bảo:%s Hạng nhà:%s->%s Ngôi nhà của bạn nay được gọi là <%s>.")
  :format(_1, _2, _3, _4, _5)
end,
        heirloom_rank = "Hạng Gia bảo",
        place = function(_1)
  return ("%s")
  :format(_1)
end,
        star = "*",
        title = "Giá trị Tư gia",
        type = {
          base = "Cơ bản",
          deco = "Trang trí",
          heir = "Gia bảo",
          total = "Tổng"
        },
        value = "Giá trị"
      },
      staying = {
        add = {
          ally = function(_1)
  return ("%s hiện đang ở lại nhà bạn.")
  :format(basename(_1))
end,
          worker = function(_1)
  return ("%s hiện đang phụ trách công việc.")
  :format(basename(_1))
end
        },
        count = function(_1, _2)
  return ("%s thành viên đang ở nhà bạn (Tối đa: %s).")
  :format(_1, _2)
end,
        remove = {
          ally = function(_1)
  return ("%s không còn ở lại nhà bạn nữa.")
  :format(basename(_1))
end,
          worker = function(_1)
  return ("Bạn cho %s thôi việc.")
  :format(basename(_1))
end
        }
      }
    },
    house_board = {
      choices = {
        allies_in_your_home = "Đồng hành ở nhà",
        assign_a_breeder = "Phân công người chăn nuôi",
        assign_a_shopkeeper = "Phân công chủ tiệm",
        design = "Thiết kế",
        extend = function(_1)
  return ("Mở rộng (%s GP)")
  :format(_1)
end,
        home_rank = "Xếp hạng tư gia",
        move_a_stayer = "Chuyển vị trí người ở",
        recruit_a_servant = "Tuyển người hầu"
      },
      item_count = function(_1, _2, _3, _4)
  return ("Có %s vật phẩm và %s đồ nội thất trong %s. (Tối đa:%s) ")
  :format(_2, _3, _1, _4)
end,
      only_use_in_home = "Chỉ dùng được ở nhà của bạn.",
      what_do = "Bạn muốn làm gì?"
    },
    museum = {
      rank_change = function(_1, _2, _3)
  return ("Hạng Bảo tàng:%s->%s Bảo tàng của bạn nay được gọi là <%s>.")
  :format(_1, _2, _3)
end
    },
    names = {
      _521 = "bảo tàng",
      _522 = "cửa tiệm",
      _542 = "ruộng vườn",
      _543 = "nhà kho",
      _572 = "trang trại",
      _712 = "hầm ngục"
    },
    ranch = {
      current_breeder = function(_1)
  return ("Người chăn nuôi hiện tại là %s.")
  :format(basename(_1))
end,
      no_assigned_breeder = "Bạn chưa phân công người chăn nuôi."
    },
    really_build_it_here = "Thực sự muốn xây ở đây? ",
    shop = {
      current_shopkeeper = function(_1)
  return ("Chủ tiệm hiện tại là %s.")
  :format(basename(_1))
end,
      extend = function(_1)
  return ("Bạn đã mở rộng cửa tiệm! Giờ có thể bày tối đa %s món hàng!")
  :format(_1)
end,
      info = "Cửa tiệm",
      log = {
        and_items = function(_1)
  return (" và %s món hàng")
  :format(_1)
end,
        could_not_sell = function(_1, _2)
  return ("%s khách đã ghé tiệm nhưng %s không bán được món nào.")
  :format(_1, basename(_2))
end,
        gold = function(_1)
  return ("%s vàng")
  :format(_1)
end,
        no_shopkeeper = "Cửa tiệm của bạn chưa có chủ tiệm.",
        sold_items = function(_1, _2, _3, _4)
  return ("%s khách đã ghé tiệm và %s bán được %s món. %s cất %s vào két tiệm.")
  :format(_1, basename(_2), _3, basename(_2), _4)
end
      },
      no_assigned_shopkeeper = "Bạn chưa phân công chủ tiệm."
    }
  }
}
