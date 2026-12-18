-- Run from the addon directory with: lua tests/Parser.lua
local parser = dofile("Parser.lua")

local shock = parser.Parse("Blasts the target with Holy energy, causing 451 to 480 Holy damage to an enemy, " ..
  "or 1,125 to 1,194 healing to an ally.")
assert(shock.heal.found and shock.heal.direct == 1159.5, "Holy Shock should average the healing range")
assert(not shock.damage.found, "The alternate damage must not take precedence in the tooltip")

local heal = parser.Parse("Heals a friendly target for 47 to 58 and another 98 over 21 sec.")
assert(heal.heal.direct == 52.5 and heal.heal.periodic == 98, "Direct and periodic healing should both count")

local hit = parser.Parse("Blasts the target for 451 to 480 Holy damage.")
assert(hit.damage.direct == 465.5 and not hit.heal.found, "Holy damage alone should remain damage")
