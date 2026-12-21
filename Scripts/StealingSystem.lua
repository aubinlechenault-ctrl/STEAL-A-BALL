
-- STEAL A BALL - Stealing System

local function CanSteal(thief, owner, item)
    if not thief or not owner or not item then
        return false
    end

    if thief == owner then
        return false
    end

    if item:GetAttribute("Protected") then
        return false
    end

    return true
end

return CanSteal
