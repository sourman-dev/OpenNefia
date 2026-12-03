return {
   servant = {
      shop_title = {
         armory = function(_1)
            return ("%s chủ tiệm vũ khí")
               :format(basename(_1))
         end,
         blackmarket = function(_1)
            return ("%s chủ chợ đen")
               :format(basename(_1))
         end,
         general_store = function(_1)
            return ("%s chủ tiệm tạp hóa")
               :format(basename(_1))
         end,
         goods_store = function(_1)
            return ("%s chủ tiệm hàng hóa")
               :format(basename(_1))
         end,
         magic_store = function(_1)
            return ("%s chủ tiệm ma pháp")
               :format(basename(_1))
         end
      },
      hire = {
         too_many_guests = "Nhà bạn đã có quá nhiều khách rồi.",
         who = "Bạn muốn thuê ai?",
         not_enough_money = "Bạn không đủ tiền...",
         you_hire = function(_1)
            return ("Bạn thuê %s.")
               :format(basename(_1))
         end
      },
   }
}
