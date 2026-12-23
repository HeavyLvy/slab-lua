--! line 2: stack overflow
local function f() return 1 + f() end
f()
