return {
  wish = {
    general_wish = {
      card = "thẻ bài",
      figure = "tượng",
      item = "vật phẩm",
      skill = "kỹ năng",
      summon = "triệu hồi"
    },
    it_is_sold_out = "Món đó hết hàng rồi.",
    something_appears = function(_1)
  return ("%s xuất hiện.")
  :format(itemname(_1))
end,
    something_appears_from_nowhere = function(_1)
  return ("%s bỗng dưng xuất hiện.")
  :format(itemname(_1))
end,
    special_wish = {
      alias = { "danh hiệu", "biệt danh", "tên", "bí danh" },
      ally = { "bạn", "đồng hành", "bạn đồng hành" },
      death = "cái chết",
      fame = "danh vọng",
      god_inside = "vị thần bên trong",
      gold = { "tiền", "vàng", "tài sản", "của cải" },
      man_inside = "người bên trong",
      platinum = { "bạch kim", "xu bạch kim" },
      redemption = { "chuộc tội", "sám hối" },
      sex = "giới tính",
      small_medal = { "xu", "huy chương", "đồng xu nhỏ", "huy chương nhỏ" },
      youth = { "tuổi trẻ", "tuổi tác", "sắc đẹp" }
    },
    what_do_you_wish_for = "Bạn ước điều gì? ",
    wish_alias = {
      impossible = "*cười lớn*",
      new_alias = function(_1)
  return ("Từ nay bạn sẽ được biết đến với danh hiệu <%s>.")
  :format(_1)
end,
      no_change = "Thật lãng phí một điều ước!",
      what_is_your_new_alias = "Danh hiệu mới của bạn là gì?"
    },
    wish_death = "Nếu đó là điều ngươi muốn...",
    wish_man_inside = "Chẳng có người nào bên trong cả.",
    wish_gold = "Rất nhiều đồng vàng xuất hiện.",
    wish_god_inside = "Chẳng có vị thần nào bên trong cả.",
    wish_platinum = "Những đồng bạch kim xuất hiện.",
    wish_redemption = {
      what_a_convenient_wish = "Thật là một điều ước tiện lợi!",
      you_are_not_a_sinner = "Bạn không phải là kẻ tội đồ."
    },
    wish_sex = function(_1, _2)
  return ("%s đã trở thành %s!")
  :format(name(_1), _2)
end,
    wish_small_medal = "Một đồng xu nhỏ xuất hiện.",
    wish_youth = "Một điều ước quá đỗi bình thường.",
    you_learn_skill = function(_1)
  return ("Bạn học được kỹ năng %s!")
  :format(_1)
end,
    your_skill_improves = function(_1)
  return ("Kỹ năng %s của bạn được nâng cao!")
  :format(_1)
end,
    your_wish = function(_1)
  return ("%s!!")
  :format(_1)
end
  }
}
