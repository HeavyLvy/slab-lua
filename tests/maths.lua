print(math.floor(2.7), math.floor(-2.7), math.ceil(2.1), math.ceil(-2.1), math.floor(5))
print(math.abs(-4), math.abs(-4.5), math.abs(3), math.max(1, 5, 3), math.min(4, 2.5, 9))
print(math.sqrt(16), math.sin(0), math.cos(0))
print(math.pi > 3.14 and math.pi < 3.15)
print(math.tointeger(3.0), math.tointeger(3.5))
local ok = true
for i = 1, 20 do
  local r = math.random(3, 6)
  if r < 3 or r > 6 then ok = false end
  local f = math.random()
  if f < 0 or f >= 1 then ok = false end
end
print(ok, math.random(1) == 1)
