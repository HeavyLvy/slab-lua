for i = 1, 3 do print(i) end
for i = 10, 1, -4 do print(i) end
for i = 1, 0 do print("never") end
for x = 0, 1, 0.25 do print(x) end
local n = 0
while true do
  n = n + 1
  if n == 2 then goto_skipped = true
  elseif n == 5 then break
  else print("n", n) end
end
repeat local k = n; n = n - 2 until k < 3
print(n)
do local n = "inner"; print(n) end
print(n)
if nil then print("bad") elseif false then print("bad") else print("else") end
for i = 1, 3 do
  for j = 1, 3 do
    if j == 2 then break end
    print(i, j)
  end
end
print(nil == false, not nil, not 0, 1 and 2, nil and 1, false or "x", nil or false)
print(1 < 2 and "yes" or "no", (nil or 5) + 1)
local x = 5
print(x > 3 and x < 10, not (x > 3), x == 5 or error("not evaluated"))
