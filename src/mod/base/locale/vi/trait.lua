return {
   trait = {
      anorexia = "Ngươi mắc chứng biếng ăn.",
      body_is_complicated = function(_1)
         return ("Cơ thể ngươi trở nên dị thường. [TĐ-%s%%]")
            :format(_1)
      end,
      ether_disease_grows = {
         fast = "Bệnh Ether của ngươi tiến triển nhanh.",
         slow = "Bệnh Ether của ngươi tiến triển chậm."
      },
      incognito = "Ngươi đang cải trang.",
      pregnant = "Ngươi đang mang thai.",
      window = {
         hint = {
            action = {
               ally = "Đồng hành",
               gain_feat = "Lấy Đặc tính",
            }
         },
         already_maxed = "Ngươi đã nâng đặc tính này lên mức tối đa.",
         available_feats = "[Đặc tính có thể chọn]",
         category = {
            etc = "Khác",
            ether_disease = "Bệnh",
            feat = "Đặc tính",
            mutation = "Đột biến",
            race = "Chủng tộc"
         },
         detail = "Chi tiết",
         feats_and_traits = "[Đặc tính & Thiên bẩm]",
         his_equipment = function(_1, _2)
            return ("Trang bị của %s: %s")
               :format(_1, _2)
         end,
         level = "Cấp",
         name = "Tên",
         requirement = "yêu cầu",
         title = "Đặc tính & Thiên bẩm",
         you_can_acquire = function(_1)
            return ("Có thể chọn %s đặc tính")
               :format(_1)
         end,
         your_trait = function(_1)
            return ("Đặc tính của %s")
               :format(_1)
         end
      }
   }
}
