
-- STEAL A BALL
-- MONEY SYSTEM

local Players = game:GetService("Players")

local STARTING_COINS = 100

local function setupPlayer(player)

    local leaderstats = player:FindFirstChild("leaderstats")

    if not leaderstats then
        leaderstats = Instance.new("Folder")
        leaderstats.Name = "leaderstats"
        leaderstats.Parent = player
    end

    local coins = leaderstats:FindFirstChild("Coins")

    if not coins then
        coins = Instance.new("IntValue")
        coins.Name = "Coins"
        coins.Value = STARTING_COINS
        coins.Parent = leaderstats
    end

end

Players.PlayerAdded:Connect(setupPlayer)

for _, player in ipairs(Players:GetPlayers()) do
    setupPlayer(player)
end

print("STEAL A BALL: Money System loaded!")
