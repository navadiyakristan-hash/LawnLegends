local Players = game:GetService("Players")
local ServerScriptService = game:GetService("ServerScriptService")
local services = ServerScriptService:WaitForChild("Services")

-- 1. Core Foundation Services (Network, Assets, Map & Atmosphere)
local NetworkService = require(services:WaitForChild("NetworkService"))
local AssetBuilderService = require(services:WaitForChild("AssetBuilderService"))
local MapService = require(services:WaitForChild("MapService"))
local AtmosphereService = require(services:WaitForChild("AtmosphereService"))

NetworkService:Init()
AssetBuilderService:Init()
MapService:Init()
AtmosphereService:Init()

-- 2. Gameplay Services
local DataService = require(services:WaitForChild("DataService"))
local EquipmentService = require(services:WaitForChild("EquipmentService"))
local QuestService = require(services:WaitForChild("QuestService"))
local GrassService = require(services:WaitForChild("GrassService"))
local SellingService = require(services:WaitForChild("SellingService"))
local ShopService = require(services:WaitForChild("ShopService"))
local UpgradeService = require(services:WaitForChild("UpgradeService"))
local ZoneService = require(services:WaitForChild("ZoneService"))
local PetService = require(services:WaitForChild("PetService"))
local DailyRewardService = require(services:WaitForChild("DailyRewardService"))
local RebirthService = require(services:WaitForChild("RebirthService"))
local LeaderboardService = require(services:WaitForChild("LeaderboardService"))

-- Initialize all gameplay services
QuestService:Init()
GrassService:Init()
SellingService:Init()
ShopService:Init()
UpgradeService:Init()
ZoneService:Init()
PetService:Init()
DailyRewardService:Init()
RebirthService:Init()
LeaderboardService:Init()

print("[ServerMain] All 16 Lawn Legends Core & Gameplay Services initialized successfully!")

local function onPlayerAdded(player)
    local data = DataService:Load(player)
    
    player.CharacterAdded:Connect(function(char)
        char:WaitForChild("HumanoidRootPart")
        task.wait(0.2)
        EquipmentService:ApplyEquipment(player, data)
    end)
    
    if player.Character then
        EquipmentService:ApplyEquipment(player, data)
    end
end

local function onPlayerRemoving(player)
    DataService:Remove(player)
end

Players.PlayerAdded:Connect(onPlayerAdded)
Players.PlayerRemoving:Connect(onPlayerRemoving)

for _, p in ipairs(Players:GetPlayers()) do
    task.spawn(function()
        onPlayerAdded(p)
    end)
end

task.spawn(function()
    while true do
        task.wait(60)
        for _, p in ipairs(Players:GetPlayers()) do
            DataService:Save(p)
        end
    end
end)

game:BindToClose(function()
    for _, p in ipairs(Players:GetPlayers()) do
        DataService:Save(p)
    end
end)
