-- Only here to make the demo easy to try. Leave this file out of your own mod.
if isClient() then return end

---Gives a new character both painkillers, and a scratched arm that they can ease.
---@param player IsoPlayer
local function setUpDemo(player)
    local inventory = player:getInventory()
    inventory:AddItem("HerbalMedicine.HerbalPainkillers")
    inventory:AddItems("HerbalMedicine.PainkillingHerb", 3)

    local arm = player:getBodyDamage():getBodyPart(BodyPartType.ForeArm_L)
    local forceNoInfection = true
    arm:setScratched(true, forceNoInfection)
    arm:setScratchTime(25) -- a smaller scratch may not hurt enough for the pain moodle
end

Events.OnNewGame.Add(setUpDemo)
