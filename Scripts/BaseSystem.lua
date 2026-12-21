
-- STEAL A BALL - Base System
local Players = game:GetService("Players")

local bases = {}

for i = 1, 4 do
    bases[i] = {
        Name = "Base " .. i,
        Owner = nil,
        Items = {}
    }
end

Players.PlayerAdded:Connect(function(player)
    for _, base in ipairs(bases) do
        if base.Owner == nil then
            base.Owner = player
            player:SetAttribute("BaseName", base.Name)
            print(player.Name .. " owns " .. base.Name)
            break
        end
    end
end)

Players.PlayerRemoving:Connect(function(player)
    for _, base in ipairs(bases) do
        if base.Owner == player then
            base.Owner = nil
            base.Items = {}
        end
    end
end)
