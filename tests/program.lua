-- bubble sort, primes and a small class
local data = {5, 2, 9, 1, 7}
for i = 1, #data do
  for j = 1, #data - i do
    if data[j] > data[j + 1] then data[j], data[j + 1] = data[j + 1], data[j] end
  end
end
print(table.concat(data, " "))

local primes = {}
for n = 2, 50 do
  local prime = true
  for _, p in ipairs(primes) do
    if p * p > n then break end
    if n % p == 0 then prime = false break end
  end
  if prime then primes[#primes + 1] = n end
end
print(#primes, primes[#primes])

local Stack = {}
function Stack.new()
  local self = {items = {}, size = 0}
  function self.push(v) self.size = self.size + 1; self.items[self.size] = v end
  function self.pop()
    local v = self.items[self.size]
    self.items[self.size] = nil
    self.size = self.size - 1
    return v
  end
  return self
end
local st = Stack.new()
st.push("a") st.push("b")
print(st.pop(), st.pop(), st.size)
