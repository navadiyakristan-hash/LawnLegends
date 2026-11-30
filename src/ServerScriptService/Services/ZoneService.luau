local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GameConfig = require(ReplicatedStorage.Config.GameConfig)
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local DataService = require(script.Parent:WaitForChild("DataService"))
local QuestService = require(script.Parent:WaitForChild("QuestService"))

local ZoneService = {}

function ZoneService:Init()
    remotes.UnlockZoneRequest.OnServerEvent:Connect(function(player, zoneId)
        self:UnlockZone(player, zoneId)
    end)
    
    local zonesFolder = Workspace:WaitForChild("Map"):WaitForChild("Zones")
    for _, zModel in ipairs(zonesFolder:GetChildren()) do
        local pad = zModel:FindFirstChild("ReturnPad")
        if pad then
            local debounce = {}
            pad.Touched:Connect(function(hit)
                local char = hit.Parent
                local player = Players:GetPlayerFromCharacter(char)
                if not player then return end
                
                local now = os.clock()
                if debounce[player] and (now - debounce[player]) < 2.0 then return end
                debounce[player] = now
                
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    hrp.CFrame = CFrame.new(0, 4, -28)
                end
            end)
        end
    end
end

function ZoneService:UnlockZone(player, zoneId)
    local zoneCfg = GameConfig.Zones[zoneId]
    if not zoneCfg then return end
    
    local data = DataService:Get(player)
    if not data then return end
    
    local sId = tostring(zoneId)
    if data.UnlockedZones[sId] then
        remotes.ShowNotification:FireClient(player, "Zone is already unlocked!", Color3.fromRGB(100, 200, 255))
        return
    end
    
    if data.Coins < zoneCfg.Cost then
        remotes.ShowNotification:FireClient(player, "Need " .. tostring(zoneCfg.Cost) .. " Coins to unlock!", Color3.fromRGB(255, 80, 80))
        return
    end
    
    data.Coins = data.Coins - zoneCfg.Cost
    data.UnlockedZones[sId] = true
    
    QuestService:OnZoneUnlocked(player, zoneId)
    DataService:Sync(player)
    
    remotes.ShowNotification:FireClient(player, "🎉 UNLOCKED: " .. zoneCfg.Name .. "!", Color3.fromRGB(255, 215, 0))
    remotes.PlayWorldSound:FireClient(player, "UnlockZone")
end

return ZoneService
