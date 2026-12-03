return {
  news = {
    accomplishment = {
      text = function(_1, _2, _3)
  return ("%s %s đã hoàn thành nhiệm vụ và nhận %s danh vọng.")
  :format(_1, _2, _3)
end,
      title = "Thành tựu"
    },
    discovery = {
      text = function(_1, _2, _3, _4)
  return ("%s %s đã khám phá ra %s tại %s.")
  :format(_1, _2, _3, _4)
end,
      title = "Khám phá"
    },
    growth = {
      text = function(_1, _2, _3)
  return ("%s %s đã tích lũy kinh nghiệm và đạt cấp %s.")
  :format(_1, _2, _3)
end,
      title = "Trưởng thành"
    },
    recovery = {
      text = function(_1, _2)
  return ("%s %s đã hoàn toàn bình phục chấn thương.")
  :format(_1, _2)
end,
      title = "Bình phục chấn thương"
    },
    retirement = {
      text = function(_1, _2)
  return ("%s %s nhận ra giới hạn của bản thân và rời khỏi North Tyris.")
  :format(_1, _2)
end,
      title = "Giải nghệ"
    }
  }
}
