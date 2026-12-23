-- The Mandelbrot set as a wall of concrete, twelve blocks south of you
local shades = {"white", "yellow", "orange", "red", "magenta", "purple", "blue", "cyan"}

local function here(axis)
  local ok, value = mc.command("data get entity @s Pos[" .. axis .. "]")
  return value or 0
end
local x, y, z = here(0) - 32, here(1), here(2) + 12

for row = 0, 40 do
  for column = 0, 63 do
    local cr, ci = column / 24 - 2, row / 16 - 1.25
    local a, b, n = 0, 0, 0
    while n < 24 and a * a + b * b < 4 do
      a, b = a * a - b * b + cr, 2 * a * b + ci
      n = n + 1
    end
    local color = "black"
    if n < 24 then color = shades[n % #shades + 1] end
    mc.command("setblock " .. x + column .. " " .. y + row .. " " .. z .. " " .. color .. "_concrete")
  end
end
print("Done!")
