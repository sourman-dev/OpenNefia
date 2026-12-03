return {
   production = {
      menu = {
         detail = "Chi tiết",
         make = function(_1)
            return ("Chế tạo [%s]")
               :format(_1)
         end,
         material = "Nguyên liệu",
         product = "Thành phẩm",
         requirement = "Yêu cầu",
         skill_needed = "Kỹ năng cần thiết",
         title = "Sản xuất",
         x = "x"
      },
      you_crafted = function(_1)
         return ("Bạn đã chế tạo %s.")
            :format(_1)
      end,
      you_do_not_meet_requirements = "Bạn chưa đủ điều kiện để chế tạo vật phẩm này."
   }
}
