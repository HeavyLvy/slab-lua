local function dump(v, depth)
  depth = depth or 0
  if type(v) ~= "table" then return tostring(v) end
  local parts = {}
  for i = 1, #v do parts[#parts + 1] = dump(v[i], depth + 1) end
  for _, k in ipairs({"name", "tags", "pos"}) do
    if v[k] ~= nil then parts[#parts + 1] = k .. "=" .. dump(v[k], depth + 1) end
  end
  return "{" .. table.concat(parts, ",") .. "}"
end
print(dump({1, {2, 3, {}}, name = "zed", pos = {x = 1, 4.5, -2}, tags = {"a", true}}))
local function first_over(list, limit)
  for i, v in ipairs(list) do
    for j = 1, 2 do if v * j > limit then return i, j end end
  end
end
print(first_over({1, 5, 9}, 9))
local total = 0
for i = 1, 3 do total = total + select(2, first_over({i, i * 4}, 5)) end
print(total)
local function f(t) return t[1] or t.n or t end
print(f{7}, f{n = 8}, f"text", (f{9}))
local deep = {a = {b = {}}}
deep.a["b"].c = {d = function(self, x) return x * 2, self end}
print(deep.a.b.c:d(21) == 42, (deep.a.b.c.d(nil, 4)))
local a = {b = 1}; local i = "b"
a[i], a.c = a[i] + 1, a.b * 10; print(a.b, a.c)
local function lvl1()
  local x = 0
  return function()
    return function() x = x + 1; return x end
  end, function() return x end
end
local mk, read = lvl1()
local one, two = mk(), mk()
one() two() one()
print(read())
local acts = {}
for n = 1, 5 do
  if n % 2 == 0 then acts[#acts + 1] = function() n = n * 10; return n end end
  if n == 4 then break end
end
print(#acts, acts[1](), acts[1](), acts[2]())
local s, w = "", 0
while true do
  w = w + 1
  if w > 10 then break elseif w % 3 == 0 then s = s .. w .. ";" end
end
print(s)
local function sum(...)
  local acc = 0
  for _, v in ipairs({...}) do acc = acc + v end
  return acc, ...
end
print(sum(1, 2, 3), (sum(4, 5)))
print((sum(table.unpack({10, 20, 30}))))
local function hanoi(n, x, y, z) if n == 0 then return 0 end return hanoi(n - 1, x, z, y) + 1 + hanoi(n - 1, z, y, x) end
print(hanoi(5, "a", "b", "c"))
local order = {}
local function note(v) order[#order + 1] = v; return v end
local r = note(1) + note(2) * note(3) - note(4)
print(r, table.concat(order))
print(#"abc" + 1, -2 ^ 2, not nil == true, 1 .. 2 == "12", 2 * 3 % 4, 7 // 2 * 2)
print(1 < 2 == true, "a" .. "b" == "ab" and "same", (1 or error("x")) and nil)
local q = {first = 1, last = 0}
local function push(v) q.last = q.last + 1; q[q.last] = v end
local function pop() local v = q[q.first]; q[q.first] = nil; q.first = q.first + 1; return v end
for k = 1, 4 do push(k * k) end
print(pop(), pop(), q.last - q.first + 1)
goodbye = "global"; print(goodbye, undefined)
local longest; for _, word in ipairs({"aa", "bbbb", "c"}) do if not longest or #word > #longest then longest = word end end
print(longest)
local it = 0
local function range(n) return function(limit, c) if c < limit then return c + 1, c * c end end, n, 0 end
for v, sq in range(4) do it = it + sq end
print(it)
repeat local done = true; it = it - 1 until done and it < 10
print(it)
print(({pcall_like = 3}).pcall_like, ({1, 2, 3})[2], ("x"):rep(3))
local grid = {}
for y = 1, 3 do grid[y] = {} for x = 1, 3 do grid[y][x] = x * y end end
print(grid[2][3], grid[3][3], #grid[1])
