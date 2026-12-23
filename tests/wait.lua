--> 1
--> 5
--> 0
--> true
local function now() return select(2, mc.command("time query gametime")) end
local start = now()
mc.wait()
print(now() - start)
start = now()
mc.wait(5)
print(now() - start)
start = now()
mc.wait(0)
print(now() - start)
print(mc.wait(1) == nil)
