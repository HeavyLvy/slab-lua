local t = {10, 20, 30, x = 1, ["a b"] = 2, [100] = "hundred"}
print(#t, t[1], t[3], t[4], t.x, t["a b"], t[100])
t[#t + 1] = 40
t.y = {z = {1, 2, {3}}}
print(#t, t.y.z[3][1])
t[4] = nil
print(#t, t[4])
t.x = nil
print(t.x)
local sparse = {}
sparse[3] = "c"; sparse[2] = "b"; sparse[1] = "a"
print(#sparse, sparse[1] .. sparse[2] .. sparse[3])
local alias = t
alias.shared = true
print(t.shared, alias == t, {} == {})
local keys = {}
keys[1.0] = "one"; keys[true] = "yes"; keys[2.5] = "float"; keys[t] = "table"; keys[print] = "fn"
print(keys[1], keys[true], keys[2.5], keys[t], keys[print], keys[false])
local sum, count = 0, 0
for k, v in pairs({1, 2, 3, a = 4, b = 5}) do sum = sum + v; count = count + 1 end
print(sum, count)
for i, v in ipairs({"x", "y", nil, "z"}) do print(i, v) end
local del = {a = 1, b = 2, c = 3}
for k in pairs(del) do del[k] = nil end
print(next(del), next({7}))
local a, b = 1, 2
a, b = b, a
print(a, b)
local q = {1, 2}
local i = 1
i, q[i] = i + 1, 20
print(i, q[1], q[2])
table.insert(q, 3) table.insert(q, 1, 0)
print(table.concat(q, ","), table.remove(q), table.remove(q, 1), table.concat(q, "-", 1, 2))
print(table.unpack({1, 2, 3}))
print(#{n = 1}, #{1, 2, nil}, #"four")
local obj = {n = 5}
function obj:add(k) self.n = self.n + k; return self end
print(obj:add(1):add(2).n)
function obj.static(v) return v end
print(obj.static(9))
