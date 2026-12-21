
-- STEAL A BALL
-- Money System

local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)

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
        coins.Value = 0
        coins.Parent = leaderstats
    end

end)

print("STEAL A BALL - Money System loaded!")
