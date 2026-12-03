local i18n = require("internal.i18n")

local vi = {}

function vi.you()
   return i18n.get("chara.you")
end

function vi.name(obj, ignore_sight)
   if type(obj) == "table" then
      if obj.is_player then
         return vi.you()
      end

      if not obj.is_visible and not ignore_sight then
         return i18n.get("chara.something")
      end

      return obj.name or i18n.get("chara.something")
   end

   return i18n.get("chara.something")
end

function vi.basename(obj)
   if type(obj) == "table" then
      return obj.basename or obj.name or i18n.get("chara.something")
   end

   return i18n.get("chara.something")
end

function vi.itemname(obj)
   if type(obj) == "table" then
      return obj.name or i18n.get("chara.something")
   end

   return i18n.get("chara.something")
end

vi.itembasename = vi.basename

function vi.ordinal(n)
   return "thứ " .. tostring(n)
end

function vi.s(_obj, _need_e)
   return ""
end

function vi.is(_obj)
   return "là"
end

function vi.have(_obj)
   return "có"
end

function vi.does(_obj)
   return ""
end

function vi.he(obj, ignore_sight)
   if type(obj) ~= "table" then
      return "nó"
   end

   if not ignore_sight and not obj.is_visible then
      return "nó"
   end

   if obj.is_player then
      return "bạn"
   elseif obj.gender == "male" then
      return "anh ấy"
   elseif obj.gender == "female" then
      return "cô ấy"
   end

   return "nó"
end

function vi.his(obj, ignore_sight)
   if type(obj) ~= "table" then
      return "của nó"
   end

   if not ignore_sight and not obj.is_visible then
      return "của nó"
   end

   if obj.is_player then
      return "của bạn"
   elseif obj.gender == "male" then
      return "của anh ấy"
   elseif obj.gender == "female" then
      return "của cô ấy"
   end

   return "của nó"
end

vi.him = vi.he

function vi.his_owned(obj)
   if type(obj) == "table" and obj.is_player then
      return " của bạn"
   end

   return ""
end

function vi.himself(obj)
   if type(obj) == "table" then
      if not obj.is_visible then
         return "chính nó"
      end
      if obj.is_player then
         return "chính bạn"
      elseif obj.gender == "male" then
         return "chính anh ấy"
      elseif obj.gender == "female" then
         return "chính cô ấy"
      end
   end

   return "chính nó"
end

function vi.trim_job(name_with_job)
   return string.gsub(name_with_job, " .*", "")
end

function vi.name_nojob(obj)
   return vi.trim_job(vi.name(obj))
end

local VI_UPPER_MAP = {
   ["ă"] = "Ă", ["â"] = "Â", ["đ"] = "Đ", ["ê"] = "Ê", ["ô"] = "Ô", ["ơ"] = "Ơ", ["ư"] = "Ư",
   ["á"] = "Á", ["à"] = "À", ["ả"] = "Ả", ["ã"] = "Ã", ["ạ"] = "Ạ",
   ["ắ"] = "Ắ", ["ằ"] = "Ằ", ["ẳ"] = "Ẳ", ["ẵ"] = "Ẵ", ["ặ"] = "Ặ",
   ["ấ"] = "Ấ", ["ầ"] = "Ầ", ["ẩ"] = "Ẩ", ["ẫ"] = "Ẫ", ["ậ"] = "Ậ",
   ["é"] = "É", ["è"] = "È", ["ẻ"] = "Ẻ", ["ẽ"] = "Ẽ", ["ẹ"] = "Ẹ",
   ["ế"] = "Ế", ["ề"] = "Ề", ["ể"] = "Ể", ["ễ"] = "Ễ", ["ệ"] = "Ệ",
   ["í"] = "Í", ["ì"] = "Ì", ["ỉ"] = "Ỉ", ["ĩ"] = "Ĩ", ["ị"] = "Ị",
   ["ó"] = "Ó", ["ò"] = "Ò", ["ỏ"] = "Ỏ", ["õ"] = "Õ", ["ọ"] = "Ọ",
   ["ố"] = "Ố", ["ồ"] = "Ồ", ["ổ"] = "Ổ", ["ỗ"] = "Ỗ", ["ộ"] = "Ộ",
   ["ớ"] = "Ớ", ["ờ"] = "Ờ", ["ở"] = "Ở", ["ỡ"] = "Ỡ", ["ợ"] = "Ợ",
   ["ú"] = "Ú", ["ù"] = "Ù", ["ủ"] = "Ủ", ["ũ"] = "Ũ", ["ụ"] = "Ụ",
   ["ứ"] = "Ứ", ["ừ"] = "Ừ", ["ử"] = "Ử", ["ữ"] = "Ữ", ["ự"] = "Ự",
   ["ý"] = "Ý", ["ỳ"] = "Ỳ", ["ỷ"] = "Ỷ", ["ỹ"] = "Ỹ", ["ỵ"] = "Ỵ",
}

function vi.capitalize(str)
   if str == nil or str == "" then
      return str or ""
   end

   local b = str:byte(1)
   if b < 128 then
      return str:gsub("^%l", string.upper)
   end

   local seq_len = 1
   if b >= 240 then
      seq_len = 4
   elseif b >= 224 then
      seq_len = 3
   elseif b >= 192 then
      seq_len = 2
   end

   local first = str:sub(1, seq_len)
   local upper = VI_UPPER_MAP[first]
   if upper then
      return upper .. str:sub(seq_len + 1)
   end
   return str
end

function vi.plural(_count, _suffix)
   return ""
end

return vi
