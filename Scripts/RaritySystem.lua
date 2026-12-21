
-- STEAL A BALL
-- RARITY SYSTEM

local RaritySystem = {}

RaritySystem.Rarities = {
    Common = {
        Multiplier = 1,
        Chance = 50
    },

    Rare = {
        Multiplier = 2,
        Chance = 25
    },

    Epic = {
        Multiplier = 5,
        Chance = 15
    },

    Legendary = {
        Multiplier = 10,
        Chance = 8
    },

    Mythical = {
        Multiplier = 25,
        Chance = 2
    }
}

function RaritySystem.GetReward(rarity)
    local data = RaritySystem.Rarities[rarity]

    if not data then
        return 10
    end

    return 10 * data.Multiplier
end

function RaritySystem.GetRarity(rarity)
    return RaritySystem.Rarities[rarity]
end

return RaritySystem
