
-- STEAL A BALL - Shop System

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local shop = {
    Football = {Price = 50},
    Basketball = {Price = 100},
    TennisBall = {Price = 150},
    GoldenBall = {Price = 1000}
}

local function purchase(player, itemName)
    local item = shop[itemName]
    if not item then return false end

    local stats = player:FindFirstChild("leaderstats")
    local coins = stats and stats:FindFirstChild("Coins")

    if coins and coins.Value >= item.Price then
        coins.Value -= item.Price
        print(player.Name .. " purchased " .. itemName)
        return true
    end

    return false
end

print("STEAL A BALL Shop System loaded!")
