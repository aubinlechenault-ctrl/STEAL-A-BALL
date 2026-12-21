
-- STEAL A BALL - Upgrade System

local UpgradeSystem = {}

UpgradeSystem.Prices = {
    Speed = 100,
    Income = 250,
    Protection = 500
}

function UpgradeSystem.Buy(player, upgradeName)
    local price = UpgradeSystem.Prices[upgradeName]

    if not price then
        return false
    end

    local stats = player:FindFirstChild("leaderstats")
    local coins = stats and stats:FindFirstChild("Coins")

    if coins and coins.Value >= price then
        coins.Value -= price

        local current = player:GetAttribute(upgradeName) or 0
        player:SetAttribute(upgradeName, current + 1)

        return true
    end

    return false
end

return UpgradeSystem
