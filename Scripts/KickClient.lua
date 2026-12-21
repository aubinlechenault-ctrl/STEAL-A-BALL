-- STEAL A BALL
-- GALAXY UPDATE
-- KICK CLIENT

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local kickEvent = ReplicatedStorage:WaitForChild("KickBallEvent")

local MAX_POWER = 100
local MIN_POWER = 10
local MAX_DISTANCE = 15
local CHARGE_TIME = 2

local charging = false
local chargeStart = 0
local power = 0

local gui = Instance.new("ScreenGui")
gui.Name = "KickPowerGui"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 240, 0, 55)
frame.Position = UDim2.new(0.5, -120, 0.85, 0)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 22)
title.BackgroundTransparency = 1
title.Text = "⚽ POWER KICK"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextScaled = true
title.Parent = frame

local barBack = Instance.new("Frame")
barBack.Size = UDim2.new(0.9, 0, 0, 14)
barBack.Position = UDim2.new(0.05, 0, 0, 30)
barBack.BackgroundColor3 = Color3.fromRGB(65, 65, 75)
barBack.Parent = frame

local bar = Instance.new("Frame")
bar.Size = UDim2.new(0, 0, 1, 0)
bar.BackgroundColor3 = Color3.fromRGB(0, 220, 130)
bar.Parent = barBack

local function getNearestBall()
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then return nil end

    local nearest = nil
    local nearestDistance = MAX_DISTANCE

    for _, ball in ipairs(CollectionService:GetTagged("CollectibleBall")) do
        if ball:IsA("BasePart") and ball:IsDescendantOf(workspace) then
            local distance = (root.Position - ball.Position).Magnitude
            if distance <= nearestDistance then
                nearest = ball
                nearestDistance = distance
            end
        end
    end

    return nearest
end

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.Space and getNearestBall() then
        charging = true
        chargeStart = os.clock()
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Space and charging then
        charging = false

        local ball = getNearestBall()
        if not ball then
            bar.Size = UDim2.new(0, 0, 1, 0)
            return
        end

        local duration = math.min(os.clock() - chargeStart, CHARGE_TIME)
        power = MIN_POWER + (duration / CHARGE_TIME) * (MAX_POWER - MIN_POWER)

        local character = player.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")

        if root then
            local direction = root.CFrame.LookVector
            kickEvent:FireServer(ball, power, direction)
        end

        bar.Size = UDim2.new(0, 0, 1, 0)
    end
end)

RunService.RenderStepped:Connect(function()
    if charging then
        local duration = math.min(os.clock() - chargeStart, CHARGE_TIME)
        power = MIN_POWER + (duration / CHARGE_TIME) * (MAX_POWER - MIN_POWER)
        bar.Size = UDim2.new(power / MAX_POWER, 0, 1, 0)
    end
end)

print("STEAL A BALL: KICK CLIENT LOADED!")
