return {
   journal = {
      menu = {
         title = "Sổ tay",
      },
      _ = {
         elona = {
            news = {
               title = "Tin tức"
            },
            quest = {
               title = "Nhiệm vụ"
            },
            quest_item = {
               title = "Vật phẩm nhiệm vụ"
            },
            title_and_ranking = {
               title = "Danh hiệu & Xếp hạng",
               fame = function(_1) return ("Danh vọng: %d"):format(_1) end,
               arena = function(_1, _2)
                  return ("Đấu trường EX Thắng:%s  Cấp cao nhất:%s")
                     :format(_1, _2)
               end,
               deadline = function(_1)
                  return ("Hạn chót: Còn %s ngày")
                     :format(_1)
               end,
               pay = function(_1)
                  return ("Lương: Khoảng %s vàng ")
                     :format(_1)
               end
            },
            income_and_expense = {
               title = "Thu & Chi",
               bills = {
                  labor = function(_1)
                     return ("  Nhân công: Khoảng %s GP")
                        :format(_1)
                  end,
                  maintenance = function(_1)
                     return ("  Bảo trì  : Khoảng %s GP")
                        :format(_1)
                  end,
                  sum = function(_1)
                     return ("  Tổng     : Khoảng %s GP")
                        :format(_1)
                  end,
                  tax = function(_1)
                     return ("  Thuế     : Khoảng %s GP")
                        :format(_1)
                  end,
                  title = "Hóa đơn  (Phát hành ngày 1 hằng tháng)",
                  unpaid = function(_1)
                     return ("Ngươi đang nợ %s hóa đơn chưa trả.")
                        :format(_1)
                  end
               },
               salary = {
                  sum = function(_1)
                     return ("  Tổng     : Khoảng %s GP")
                        :format(_1)
                  end,
                  title = "Lương (Trả vào ngày 1 và 15 hằng tháng)"
               }
            },
            completed_quests = {
               title = "Nhiệm vụ đã xong",
            }
         }
      }
   }
}
