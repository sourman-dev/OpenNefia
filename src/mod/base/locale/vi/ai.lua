return {
  ai = {
    ally = {
      sells_items = function(_1, _2, _3)
  return ("%s bán %s món đồ và kiếm được %s vàng.")
  :format(name(_1), _2, _3)
end,
      visits_trainer = function(_1)
  return ("%s ghé thăm huấn luyện viên và phát triển tiềm năng của bản thân!")
  :format(basename(_1))
end
    },
    crushes_wall = function(_1)
  return ("%s đập vỡ bức tường!")
  :format(name(_1))
end,
    fire_giant = { "Lũ quái vật bẩn thỉu!", "Xuống địa ngục đi!", "Ta sẽ tiêu diệt ngươi.", "Ăn đòn này!" },
    makes_snowman = function(_1, _2)
  return ("%s nặn %s!")
  :format(name(_1), _2)
end,
    snail = { "Ốc sên!", "Giết!" },
    snowball = { "*cười nhếch mép*", "Ném lựu đạn đây!", "Hí hí hí!", "Ăn đòn này!", "Coi chừng!", "Chết này!" },
    swap = {
      displace = function(_1, _2)
  return ("%s đẩy %s sang một bên.")
  :format(name(_1), name(_2))
end,
      glare = function(_1, _2)
  return ("%s lườm %s.")
  :format(name(_2), name(_1))
end
    }
  }
}
