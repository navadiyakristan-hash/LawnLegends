local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GameConfig = require(ReplicatedStorage.Config.GameConfig)
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local DataService = require(script.Parent:WaitForChild("DataService"))
local EquipmentService = require(script.Parent:WaitForChild("EquipmentService"))

local RebirthService = {}

function RebirthService:Init()
    remotes.RebirthRequest.OnServerEvent:Connect(function(player)
        self:DoRebirth(player)
    end)
end

function RebirthService:GetRebirthCost(currentRebirths)
    local cfg = GameConfig.Rebirth
    return math.floor(cfg.BaseCost * (cfg.CostMultiplier ^ (currentRebirths or 0)))
end

function RebirthService:DoRebirth(player)
    local data = DataService:Get(player)
    if not data then return end
    
    local currentRebirths = data.Rebirths or 0
    local cost = self:GetRebirthCost(currentRebirths)
    
    if data.Coins < cost then
        remotes.ShowNotification:FireClient(player, "Need " .. tostring(cost) .. " Coins to Rebirth!", Color3.fromRGB(255, 80, 80))
        return
    end
    
    data.Rebirths = currentRebirths + 1
    data.RebirthPoints = (data.RebirthPoints or 0) + 1
    data.Coins = 0
    data.Grass = 0
    data.EquippedTool = 1
    data.EquippedBackpack = 1
    
    EquipmentService:ApplyEquipment(player, data)
    DataService:Sync(player)
    
    local msg = "🌟 " .. player.DisplayName .. " HAS REBIRTHED! (Rebirth " .. tostring(data.Rebirths) .. ") 🌟"
    remotes.ShowNotification:FireAllClients(msg, Color3.fromRGB(255, 215, 0))
    remotes.PlayWorldSound:FireClient(player, "RebirthFanfare")
end

return RebirthService
