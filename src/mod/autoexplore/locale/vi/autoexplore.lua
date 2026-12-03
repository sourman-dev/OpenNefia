return {
    autoexplore = {
        confused = function(_1)
            return ("Bạn đang bị bối rối. Dừng %s."):format(_1)
        end,
        enemy_sighted = function(_1, _2)
            return ("Phát hiện kẻ địch (%s). Dừng %s."):format(name(_1), _2)
        end,
        explore = {
            cannot_in_overworld = "Không thể tự khám phá trên bản đồ thế giới.",
            name = "tự khám phá",
            start = "Đang tự khám phá."
        },
        key_pressed = function(_1)
            return ("Đã nhấn phím. Dừng %s."):format(_1)
        end,
        pathing = {
            aborted = function(_1)
                return ("Hủy %s."):format(_1)
            end,
            finished = function(_1)
                return ("Đã hoàn thành %s."):format(_1)
            end,
            halt = {
                chara = function(_1)
                    return ("%s đang chắn đường."):format(name(_1))
                end,
                danger = "Có thứ nguy hiểm phía trước.",
                default = "Không có đường đi thông thoáng.",
                solid = "Điểm đến bị chặn.",
                unknown_tile = "Bạn chưa biết có gì ở đó."
            },
        },
        travel = {
            already_there = "Bạn đã ở đó rồi!",
            name = "di chuyển nhanh",
            prompt = "Bạn muốn đi đâu?",
            start = "Đang di chuyển."
        },
    }
}
