-- Ability: sneak to strike lightning where you look.
-- Keeps running until you press Stop. Do not aim at your own feet in survival.

local function sneaking()
  return (mc.command("execute if predicate {type:entity_properties,entity:this,predicate:{flags:{is_sneaking:true}}}"))
end

-- the point this many blocks away, in the direction you look
local function look(distance)
  return "execute anchored eyes positioned ^ ^ ^" .. distance .. " "
end

local function strike()
  for distance = 3, 60 do
    if mc.command(look(distance) .. "unless block ~ ~ ~ #air") then
      mc.command(look(distance) .. "run summon lightning_bolt")
      return true
    end
  end
  return false
end

print("Sneak to strike!")
while true do
  if sneaking() then
    if strike() then print("Zap!") else print("Too far away") end
    while sneaking() do mc.wait() end
  end
  mc.wait()
end
