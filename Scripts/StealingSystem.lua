
-- STEAL A BALL
-- STEALING SYSTEM

local StealingSystem = {}

function StealingSystem.CanSteal(thief, owner, item)

    if not thief or not owner or not item then
        return false
    end

    if thief == owner then
        return false
    end

    if item:GetAttribute("Protected") == true then
        return false
    end

    return true
end

return StealingSystem
