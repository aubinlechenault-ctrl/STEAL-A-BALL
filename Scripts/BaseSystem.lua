
-- STEAL A BALL
-- BASE SYSTEM

local Players = game:GetService("Players")

local MAX_BASES = 8

local bases = {}

for i = 1, MAX_BASES do
    bases[i] = {
        Name = "Base " .. i,
        Owner = nil,
        Items = {}
    }
end

local function assignBase(player)
    for _, base in ipairs(bases) do
        if base.Owner == nil then
            base.Owner = player
            player:SetAttribute("BaseName", base.Name)
            print(player.Name .. " owns " .. base.Name)
            return
        end
    end

    warn("No available base for " .. player.Name)
end

local function releaseBase(player)
    for _, base in ipairs(bases) do
        if base.Owner == player then
            base.Owner = nil
            base.Items = {}
            player:SetAttribute("BaseName", nil)
            print("Base released by " .. player.Name)
            return
        end
    end
end

Players.PlayerAdded:Connect(assignBase)
Players.PlayerRemoving:Connect(releaseBase)

for _, player in ipairs(Players:GetPlayers()) do
    assignBase(player)
end

print("STEAL A BALL: Base System loaded!")
