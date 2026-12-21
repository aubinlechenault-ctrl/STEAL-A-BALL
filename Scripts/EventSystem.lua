
-- STEAL A BALL
-- GALAXY UPDATE
-- EVENT SYSTEM

local CollectionService = game:GetService("CollectionService")
local Workspace = game:GetService("Workspace")

local EVENT_INTERVAL = 100 * 60
local EVENT_DURATION = 90
local BALLS_PER_EVENT = 12

local EVENT_BALLS_FOLDER = Workspace:FindFirstChild("EventBalls")

if not EVENT_BALLS_FOLDER then
    EVENT_BALLS_FOLDER = Instance.new("Folder")
    EVENT_BALLS_FOLDER.Name = "EventBalls"
    EVENT_BALLS_FOLDER.Parent = Workspace
end

local Events = {
    {
        Name = "GALAXY RAIN",
        Color = Color3.fromRGB(145, 50, 255),
        Material = Enum.Material.Neon,
        Reward = 50
    },
    {
        Name = "GOLDEN STORM",
        Color = Color3.fromRGB(255, 200, 30),
        Material = Enum.Material.Neon,
        Reward = 100
    },
    {
        Name = "BLACK HOLE",
        Color = Color3.fromRGB(35, 20, 70),
        Material = Enum.Material.Neon,
        Reward = 150
    },
    {
        Name = "RAINBOW CHAOS",
        Color = Color3.fromRGB(0, 255, 200),
        Material = Enum.Material.Neon,
        Reward = 75
    }
}

local function createBall(event)

    local ball = Instance.new("Part")

    ball.Name = event.Name .. "_Ball"
    ball.Shape = Enum.PartType.Ball
    ball.Size = Vector3.new(3, 3, 3)
    ball.Color = event.Color
    ball.Material = event.Material
    ball.Anchored = false
    ball.CanCollide = true

    ball.Position = Vector3.new(
        math.random(-60, 60),
        math.random(35, 65),
        math.random(-60, 60)
    )

    ball:SetAttribute("EventName", event.Name)
    ball:SetAttribute("EventReward", event.Reward)

    ball.Parent = EVENT_BALLS_FOLDER

    CollectionService:AddTag(ball, "CollectibleBall")

    return ball
end

local function startEvent()

    local event = Events[math.random(1, #Events)]

    print("================================")
    print("STEAL A BALL EVENT: " .. event.Name)
    print("GALAXY EVENT STARTED!")
    print("================================")

    for i = 1, BALLS_PER_EVENT do

        createBall(event)

        task.wait(2)

    end

    task.wait(EVENT_DURATION)

    print("GALAXY EVENT FINISHED!")

end

print("STEAL A BALL: GALAXY EVENT SYSTEM LOADED!")

while true do

    task.wait(EVENT_INTERVAL)

    startEvent()

end
