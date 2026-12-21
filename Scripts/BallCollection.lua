
-- STEAL A BALL
-- Ball Collection System

local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")

local REWARD = 10

-- Create player coins
Players.PlayerAdded:Connect(function(player)
    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    leaderstats.Parent = player

    local coins = Instance.new("IntValue")
    coins.Name = "Coins"
    coins.Value = 0
    coins.Parent = leaderstats
end)

-- Configure collectible balls
local function setupBall(ball)
    if not ball:IsA("BasePart") then return end
    if ball:GetAttribute("Configured") then return end

    ball:SetAttribute("Configured", true)

    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = "Collect"
    prompt.ObjectText = "Sports Ball"
    prompt.HoldDuration = 0.5
    prompt.MaxActivationDistance = 10
    prompt.Parent = ball

    prompt.Triggered:Connect(function(player)
        local stats = player:FindFirstChild("leaderstats")
        local coins = stats and stats:FindFirstChild("Coins")

        if coins then
            coins.Value += REWARD
            ball:Destroy()
        end
    end)
end

for _, ball in ipairs(CollectionService:GetTagged("CollectibleBall")) do
    setupBall(ball)
end

CollectionService:GetInstanceAddedSignal("CollectibleBall"):Connect(setupBall)

print("STEAL A BALL collection system loaded!")
