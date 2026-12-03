return {
   aspect = {
      _ = {
         elona = {
            IItemUseable = {
               prompt = function(_1) return ("Bạn muốn dùng %s thế nào?"):format(_1) end,
            },
            IItemSeed = {
               action_name = "Hạt giống"
            },
            IItemMusicDisc = {
               action_name = "Đĩa nhạc"
            },
            IItemMonsterBall = {
               action_name = "Cầu quái vật",

               level = function(s, lv)
                  return ("%s Cấp %s (Trống)"):format(s, lv)
               end
            },
            IItemCookingTool = {
               action_name = "Dụng cụ nấu ăn"
            },
            IItemGaroksHammer = {
               action_name = "Búa của Garok"
            },
            IItemFishingPole = {
               action_name = "Cần câu",

               remaining = function(s, bait, charges)
                  return ("%s (%s %s)"):format(s, charges, bait)
               end
            },
            IItemBait = {
               action_name = "Mồi câu",

               title = function(s, bait_name)
                  return ("%s <%s>"):format(s, bait_name)
               end
            },
            IItemMoneyBox = {
               action_name = "Ống heo",

               amount = function(s, amount)
                  return ("%s (%s)"):format(s, amount)
               end,
               increments = {
                  _500       = "500 GP",
                  _2000      = "2k GP",
                  _10000     = "10K GP",
                  _50000     = "50K GP",
                  _500000    = "500K GP",
                  _5000000   = "5M GP",
                  _100000000 = "500M GP"
               }
            },
            IItemChair = {
               action_name = "Ghế"
            },

            IItemReadable = {
               prompt = function(_1) return ("Bạn muốn đọc %s thế nào?"):format(_1) end,
            },
            IItemTextbook = {
               action_name = "Sách giáo khoa",

               title = function(s, skill_name)
                  return ("%s tựa <Nghệ thuật %s>"):format(s, skill_name)
               end
            },
            IItemBook = {
               action_name = "Sách",

               title = function(s, title)
                  return ("%s tựa <%s>"):format(s, title)
               end
            },
            IItemBookOfRachel = {
               action_name = "Sách của Rachel",

               title = function(s, no)
                  return ("%s của Rachel số %s"):format(s, no)
               end
            },
            IItemSpellbook = {
               action_name = "Sách phép",
            },
            IItemAncientBook = {
               action_name = "Cổ thư",

               decoded = nil,
               undecoded = function(_1)
                  return ("%s chưa giải mã"):format(_1)
               end,

               title = function(title, name)
                  return ("%s tựa <%s>"):format(name, title)
               end,
               titles = {
                  _0 = "Bản thảo Voynich",
                  _1 = "Thánh ca Dhol",
                  _2 = "Kinh thư Ponape",
                  _3 = "Khải huyền của Glaaki",
                  _4 = "Mảnh vỡ G'harne",
                  _5 = "Thư tịch Đọa Đày",
                  _6 = "Sách Dzyan",
                  _7 = "Sách Eibon",
                  _8 = "Đại Ma Đạo Thư",
                  _9 = "Mảnh vỡ Celaeno",
                  _10 = "Tử Thư Necronomicon",
                  _11 = "Văn bản R'lyeh",
                  _12 = "Mảnh gốm Eltdown",
                  _13 = "Cành Vàng",
                  _14 = "Khải Huyền"
               },
            },

            IItemPotion = {
               action_name = "Bình thuốc"
            },
            IItemWell = {
               action_name = "Giếng"
            },

            IItemZappable = {
               prompt = function(_1) return ("Bạn muốn bắn gậy %s thế nào?"):format(_1) end,
            },
            IItemRod = {
               action_name = "Gậy phép"
            },

            IFeatActivatable = {
               prompt = function(_1) return ("Bạn muốn dùng %s thế nào?"):format(_1) end,
            },
            IFeatDescendable = {
               prompt = function(_1) return ("Bạn muốn dùng %s thế nào?"):format(_1) end,
            },
            IFeatLockedHatch = {
               action_name = "Cửa hầm"
            },

            IItemChargeable = {
               action_name = "Có thể nạp"
            }
         }
      }
   }
}
