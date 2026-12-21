
-- STEAL A BALL
-- BALL COLLECTION SYSTEM

local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")

local REWARD = 10

local function setupBall(ball)

    if not ball:IsA("BasePart") then
        return
    end

    if ball:GetAttribute("Configured") then
        return
    end

    ball:SetAttribute("Configured", true)

    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = "Collect"
    prompt.ObjectText = "Sports Ball"
    prompt.HoldDuration = 0.5
    prompt.MaxActivationDistance = 10
    prompt.Parent = ball

    prompt.Triggered:Connect(function(player)

        local leaderstats = player:FindFirstChild("leaderstats")
        local coins = leaderstats and leaderstats:FindFirstChild("Coins")

        if not coins then
            return
        end

        coins.Value += REWARD

        ball:Destroy()

    end)

end

for _, ball in ipairs(CollectionService:GetTagged("CollectibleBall")) do
    setupBall(ball)
end

CollectionService:GetInstanceAddedSignal("CollectibleBall"):Connect(setupBall)

print("STEAL A BALL: Ball Collection System loaded!")
