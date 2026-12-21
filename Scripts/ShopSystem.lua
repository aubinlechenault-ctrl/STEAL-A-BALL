
-- STEAL A BALL
-- SHOP SYSTEM

local ShopSystem = {}

ShopSystem.Items = {
    Football = {Price = 50},
    Basketball = {Price = 100},
    TennisBall = {Price = 150},
    GoldenBall = {Price = 1000}
}

function ShopSystem.Buy(player, itemName)

    local item = ShopSystem.Items[itemName]

    if not item then
        return false
    end

    local stats = player:FindFirstChild("leaderstats")
    local coins = stats and stats:FindFirstChild("Coins")

    if not coins then
        return false
    end

    if coins.Value < item.Price then
        return false
    end

    coins.Value -= item.Price

    print(player.Name .. " purchased " .. itemName)

    return true
end

return ShopSystem
