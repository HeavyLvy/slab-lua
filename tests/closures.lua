local function counter()
  local n = 0
  return function() n = n + 1; return n end, function() return n end
end
local inc, get = counter()
local inc2 = counter()
inc() inc() inc2()
print(get(), inc2())
local fs = {}
for i = 1, 3 do fs[i] = function() i = i + 10; return i end end
print(fs[1](), fs[2](), fs[3](), fs[1]())
local function outer(p)
  return function() return function() p = p * 2; return p end end
end
local f = outer(5)()
print(f(), f())
local ks = {}
for _, k in ipairs({"a", "b"}) do ks[#ks + 1] = function() return k end end
print(ks[1]() .. ks[2]())
local i = 1
local gs = {}
while i <= 2 do local j = i; gs[i] = function() j = j + 1 return j end i = i + 1 end
print(gs[1](), gs[1](), gs[2]())
local function even(n) if n == 0 then return true end return odd(n - 1) end
function odd(n) if n == 0 then return false end return even(n - 1) end
print(even(10), even(7))
