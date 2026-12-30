-- Both functions are global, because the game looks up OnEat functions by name.

local herbEffect = 2700 -- 30 is one second. The game's own painkillers set 5400.

---Starts the game's own painkiller effect. It lasts 3 minutes, whatever number PainMeds gets.
---@param item InventoryItem
---@param character IsoGameCharacter
function HerbalMedicine_TakePainkiller(item, character)
    character:PainMeds(0.45)
end

---Starts the same effect for half as long.
---@param item InventoryItem
---@param character IsoGameCharacter
function HerbalMedicine_EatPainkillingHerb(item, character)
    -- max() keeps a longer effect that is already running
    character:setPainEffect(math.max(character:getPainEffect(), herbEffect))
end
