return {
  main_menu = {
    about = {
      credits = "Ghi công",
      foobar_changelog = "Nhật ký Elona foobar",
      foobar_homepage = "Trang chủ Elona foobar",
      license = "Giấy phép",
      title = "Thông tin",
      vanilla_homepage = "Trang chủ Elona gốc"
    },
    about_changelog = {
      title = "Nhật ký thay đổi"
    },
    continue = {
      delete = function(_1)
        return ("Bạn có chắc muốn xóa %s không?")
          :format(_1)
      end,
      delete2 = function(_1)
        return ("Xác nhận xóa vĩnh viễn %s?")
          :format(_1)
      end,
      hint = {
        action = {
          delete = "Xóa"
        }
      },
      no_save = "Không tìm thấy file lưu",
      title = "Chọn bản lưu",
      which_save = "Bạn muốn tiếp tục bản lưu nào?"
    },
    incarnate = {
      no_gene = "Không tìm thấy file gen",
      title = "Chọn di truyền",
      which_gene = "Bạn muốn kế thừa file gen nào?"
    },
    mod_develop = {
      exist = function(_1)
        return ("Mod '%s' đã tồn tại.")
          :format(_1)
      end,
      invalid_id = function(_1)
        return ("'%s' không hợp lệ. Chỉ dùng chữ cái, số và dấu gạch dưới.")
          :format(_1)
      end,
      key_hint = "Enter [Tạo]",
      lets_create = "Hãy tạo một mod mới.",
      no_template = "Không tìm thấy mẫu",
      title = "Quản lý Mod"
    },
    mod_list = {
      download = {
        failed = "Không thể tải danh sách mod."
      },
      hint = {
        download = "[Chuyển sang tải về]",
        info = "[Thông tin Mod]",
        installed = "[Chuyển sang đã cài]",
        toggle = "[Bật/Tắt]"
      },
      info = {
        author = "Tác giả",
        description = "Mô tả",
        id = "ID",
        name = "Tên",
        title = "Thông tin",
        version = "Phiên bản"
      },
      no_readme = "(Không có README.)",
      title = {
        download = "Tải Mod",
        installed = "Mod đã cài"
      }
    },
    mods = {
      menu = {
        develop = "Phát triển",
        list = "Danh sách"
      },
      title = "MOD"
    },
    title_menu = {
      title = "Menu Chính",
      about = "Thông tin",
      restore = "Tiếp tục phiêu lưu",
      exit = "Thoát",
      incarnate = "Kế thừa nhân vật",
      mods = "Mod",
      generate = "Tạo nhân vật mới",
      options = "Tùy chọn"
    }
  }
}
