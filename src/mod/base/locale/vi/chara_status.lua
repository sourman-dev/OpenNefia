return {
  chara_status = {
    gain_new_body_part = function(_1, _2)
      return ("%s mọc thêm %s mới!")
        :format(name(_1), _2)
    end,
    karma = {
      changed = function(_1)
        return ("Nghiệp lực (%s)")
          :format(_1)
      end,
      you_are_criminal_now = "Bạn đã trở thành tội phạm.",
      you_are_no_longer_criminal = "Bạn không còn là tội phạm nữa."
    }
  }
}
