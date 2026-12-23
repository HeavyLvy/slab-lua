local function add(a, b) return a + b end
print(add(1, 2))
local function many() return 1, 2, 3 end
print(many())
print(many(), 10)
print((many()))
local a, b, c, d = many()
print(a, b, c, d)
local t = {many(), many()}
print(#t)
function fact(n) if n <= 1 then return 1 end return n * fact(n - 1) end
print(fact(10))
local function fib(n) if n < 2 then return n end return fib(n - 1) + fib(n - 2) end
print(fib(10))
local function va(...)
  local x, y = ...
  return select("#", ...), x, y, ...
end
print(va())
print(va(1, nil, 3))
print(select(2, "a", "b", "c"))
print(select(-1, "a", "b", "c"))
local function missing(a, b) return a, b end
print(missing(1))
print(missing(1, 2, 3))
print((function(...) return ... end)(4, 5))
local function none() end
print(none())
print(type(none), type(print), type(nil), type(1), type("s"), type({}))
