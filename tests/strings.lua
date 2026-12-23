print("a" .. "b" .. 1 .. 2.5)
print('single "double" inside', "it's", "tab\tend")
print("back\\slash", "\65\066C", #"\"\\")
local s = "Hello"
print(s:upper(), s:lower(), s:len(), s:rep(2), s:reverse())
print(s:sub(2, 3), s:sub(-3), s:sub(2), s:sub(0), s:sub(4, 2) == "")
print(s:byte(), s:byte(-1), string.char(72, 105, 34))
print(("x"):rep(3, "-"), ("abc"):find("c"), ("abc"):find("z"))
print(string.format("%d %s %.2f %f %%", 42, "str", 1 / 3, 0.5))
print(string.format("%.0f %.1f %.3f", 2.6, -1.25, 10))
print([[long
string]] == "long\nstring", [==[with ]] inside]==])
print("a" < "b", "a" < "B", "abc" < "abd", "ab" < "abc", "b" >= "a")
print(tostring(nil), tostring(true), tostring(12), tostring(1.5), tonumber("10") + 1)
print(tonumber("0x10"), tonumber("abc"), tonumber("1.5"), tonumber(""), tonumber("5 apples"))
--[[ a long
comment ]] print("after comment") -- end
local quote = '"'
print(quote == '"', "say " .. quote .. "hi" .. quote, ({[quote] = 1})['"'])
