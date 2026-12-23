--> true	7
--> 7
--> false	nil
--> true
--> it's "quoted"
--> true	40
mc.command("scoreboard objectives add lua_test dummy")
print(mc.command("scoreboard players set #a lua_test 7"))
local ok, n = mc.command("/scoreboard players get #a lua_test")
print(n)
print(mc.command("kill @e[tag=nobody_has_this]"))
print((mc.command('data modify storage lua:test text set value "it\'s \\"quoted\\""')))
print('it\'s "quoted"')
-- far more quotes than fit in one paste
local many = {}
for i = 1, 40 do many[i] = '"' .. i .. '"' end
mc.command("data modify storage lua:test list set value [" .. table.concat(many, ",") .. "]")
print(mc.command("data get storage lua:test list"))
mc.command("data remove storage lua:test list")
mc.command("data remove storage lua:test text")
mc.command("scoreboard objectives remove lua_test")
