
-- STEAL A BALL
-- UPGRADE SYSTEM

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

    if not coins then
        return false
    end

    if coins.Value < price then
        return false
    end

    coins.Value -= price

    local currentLevel = player:GetAttribute(upgradeName) or 0

    player:SetAttribute(upgradeName, currentLevel + 1)

    return true
end

return UpgradeSystem
