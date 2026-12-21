
-- STEAL A BALL
-- GALAXY UPDATE
-- KICK SYSTEM

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")

local kickEvent = ReplicatedStorage:FindFirstChild("KickBallEvent")

if not kickEvent then
    kickEvent = Instance.new("RemoteEvent")
    kickEvent.Name = "KickBallEvent"
    kickEvent.Parent = ReplicatedStorage
end

local MAX_POWER = 100
local MIN_POWER = 10
local MAX_DISTANCE = 15
local COOLDOWN = 1

local lastKick = {}

kickEvent.OnServerEvent:Connect(function(player, ball, power, direction)

    if typeof(ball) ~= "Instance" or not ball:IsA("BasePart") then
        return
    end

    if not CollectionService:HasTag(ball, "CollectibleBall") then
        return
    end

    if not ball:IsDescendantOf(workspace) then
        return
    end

    if typeof(power) ~= "number" then
        return
    end

    if typeof(direction) ~= "Vector3" or direction.Magnitude < 0.1 then
        return
    end

    power = math.clamp(power, MIN_POWER, MAX_POWER)

    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")

    if not root then
        return
    end

    if (root.Position - ball.Position).Magnitude > MAX_DISTANCE then
        return
    end

    local now = os.clock()

    if lastKick[player] and now - lastKick[player] < COOLDOWN then
        return
    end

    lastKick[player] = now

    ball.Anchored = false

    local impulse = direction.Unit * power * ball.AssemblyMass

    ball:ApplyImpulse(impulse)

    print(player.Name .. " kicked a ball with power " .. power)

end)

game:GetService("Players").PlayerRemoving:Connect(function(player)
    lastKick[player] = nil
end)

print("STEAL A BALL: KICK SYSTEM LOADED!")
