
-- STEAL A BALL - Rarity System

local Rarities = {
    Common = {
        Multiplier = 1
    },
    Rare = {
        Multiplier = 2
    },
    Epic = {
        Multiplier = 5
    },
    Legendary = {
        Multiplier = 10
    },
    Mythical = {
        Multiplier = 25
    }
}

local function GetReward(rarity)
    local data = Rarities[rarity]

    if data then
        return 10 * data.Multiplier
    end

    return 10
end

return {
    Rarities = Rarities,
    GetReward = GetReward
}
