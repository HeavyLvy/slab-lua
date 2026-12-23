-- Ability: press jump again in the air to double jump.
-- Works in survival. Keeps running until you press Stop.

local function me(what)
  return (mc.command("execute if predicate {type:entity_properties,entity:this,predicate:{" .. what .. "}}"))
end

local function on_ground()
  return me("flags:{is_on_ground:true}")
end

local function holding_jump()
  return me("'type_specific/player':{input:{jump:true}}")
end

local function boost()
  mc.command("particle cloud ~ ~ ~ 0.3 0 0.3 0.05 20")
  mc.command("playsound entity.breeze.jump player @a ~ ~ ~")
  mc.command("effect give @s levitation 1 15 true")
  mc.wait(5)
  mc.command("effect clear @s levitation")
  mc.command("effect give @s slow_falling 2 0 true")
end

print("Double jump is on!")
local ready, held = false, false
while true do
  local jump = holding_jump()
  if on_ground() then
    ready = true
  elseif ready and jump and not held then
    ready = false
    boost()
  end
  held = jump
  mc.wait()
end
