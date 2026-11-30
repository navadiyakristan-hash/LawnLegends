local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GameConfig = require(ReplicatedStorage.Config.GameConfig)
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local DataService = require(script.Parent:WaitForChild("DataService"))
local EquipmentService = require(script.Parent:WaitForChild("EquipmentService"))
local QuestService = require(script.Parent:WaitForChild("QuestService"))

local UpgradeService = {}

function UpgradeService:Init()
    remotes.BuyUpgradeRequest.OnServerEvent:Connect(function(player, upgradeKey)
        self:BuyUpgrade(player, upgradeKey)
    end)
end

function UpgradeService:GetUpgradeCost(upgradeKey, currentLevel)
    local cfg = GameConfig.Upgrades[upgradeKey]
    if not cfg then return 0 end
    return math.floor(cfg.BaseCost * (cfg.CostMultiplier ^ currentLevel))
end

function UpgradeService:BuyUpgrade(player, upgradeKey)
    local cfg = GameConfig.Upgrades[upgradeKey]
    if not cfg then return end
    
    local data = DataService:Get(player)
    if not data then return end
    
    local currentLevel = (data.Upgrades and data.Upgrades[upgradeKey]) or 0
    if currentLevel >= cfg.MaxLevel then
        remotes.ShowNotification:FireClient(player, "Upgrade is already at max level!", Color3.fromRGB(255, 180, 50))
        return
    end
    
    local cost = self:GetUpgradeCost(upgradeKey, currentLevel)
    if data.Coins < cost then
        remotes.ShowNotification:FireClient(player, "Not enough coins for upgrade!", Color3.fromRGB(255, 80, 80))
        return
    end
    
    data.Coins = data.Coins - cost
    data.Upgrades[upgradeKey] = currentLevel + 1
    
    if upgradeKey == "MovementSpeed" then
        EquipmentService:UpdateSpeed(player, data)
    end
    
    QuestService:OnUpgradePurchased(player)
    DataService:Sync(player)
    
    remotes.ShowNotification:FireClient(player, "Upgraded " .. cfg.Name .. " to Lv. " .. tostring(currentLevel + 1) .. "!", Color3.fromRGB(80, 255, 120))
    remotes.PlayWorldSound:FireClient(player, "BuyUpgrade")
end

return UpgradeService
