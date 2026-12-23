-- A rainbow double helix, twelve blocks east of you
local colors = {"red", "orange", "yellow", "lime", "light_blue", "blue", "purple", "magenta"}

local function here(axis)
  local ok, value = mc.command("data get entity @s Pos[" .. axis .. "]")
  return value or 0
end
local x, y, z = here(0) + 12, here(1), here(2)

local function block(dx, dy, dz, name)
  mc.command("setblock " .. x + dx .. " " .. y + dy .. " " .. z + dz .. " " .. name)
end

for step = 0, 255 do
  local angle, height = step * 0.1, step // 4
  local dx = math.floor(math.cos(angle) * 6 + 0.5)
  local dz = math.floor(math.sin(angle) * 6 + 0.5)
  local color = colors[height // 2 % #colors + 1]
  block(dx, height, dz, color .. "_concrete")
  block(-dx, height, -dz, color .. "_concrete")
  if step % 16 == 0 then
    for i = -5, 5 do
      block(math.floor(dx * i / 6 + 0.5), height, math.floor(dz * i / 6 + 0.5), "sea_lantern")
    end
  end
end
print("Done!")
