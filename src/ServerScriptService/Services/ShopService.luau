local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GameConfig = require(ReplicatedStorage.Config.GameConfig)
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local DataService = require(script.Parent:WaitForChild("DataService"))
local EquipmentService = require(script.Parent:WaitForChild("EquipmentService"))

local ShopService = {}

function ShopService:Init()
    remotes.BuyToolRequest.OnServerEvent:Connect(function(player, toolId)
        self:BuyTool(player, toolId)
    end)
    remotes.EquipToolRequest.OnServerEvent:Connect(function(player, toolId)
        self:EquipTool(player, toolId)
    end)
    remotes.BuyBackpackRequest.OnServerEvent:Connect(function(player, bpId)
        self:BuyBackpack(player, bpId)
    end)
    remotes.EquipBackpackRequest.OnServerEvent:Connect(function(player, bpId)
        self:EquipBackpack(player, bpId)
    end)
end

function ShopService:BuyTool(player, toolId)
    local toolCfg = GameConfig.Tools[toolId]
    if not toolCfg then return end
    
    local data = DataService:Get(player)
    if not data then return end
    
    local sId = tostring(toolId)
    if data.OwnedTools[sId] then
        self:EquipTool(player, toolId)
        return
    end
    
    if data.Coins < toolCfg.Cost then
        remotes.ShowNotification:FireClient(player, "Not enough coins!", Color3.fromRGB(255, 80, 80))
        return
    end
    
    data.Coins = data.Coins - toolCfg.Cost
    data.OwnedTools[sId] = true
    data.EquippedTool = toolId
    
    EquipmentService:ApplyEquipment(player, data)
    DataService:Sync(player)
    
    remotes.ShowNotification:FireClient(player, "Purchased & Equipped " .. toolCfg.Name .. "!", Color3.fromRGB(80, 255, 120))
    remotes.PlayWorldSound:FireClient(player, "BuyUpgrade")
end

function ShopService:EquipTool(player, toolId)
    local toolCfg = GameConfig.Tools[toolId]
    if not toolCfg then return end
    
    local data = DataService:Get(player)
    if not data then return end
    
    local sId = tostring(toolId)
    if not data.OwnedTools[sId] then return end
    
    data.EquippedTool = toolId
    EquipmentService:ApplyEquipment(player, data)
    DataService:Sync(player)
    
    remotes.ShowNotification:FireClient(player, "Equipped " .. toolCfg.Name .. "!", Color3.fromRGB(100, 200, 255))
end

function ShopService:BuyBackpack(player, bpId)
    local bpCfg = GameConfig.Backpacks[bpId]
    if not bpCfg then return end
    
    local data = DataService:Get(player)
    if not data then return end
    
    local sId = tostring(bpId)
    if data.OwnedBackpacks[sId] then
        self:EquipBackpack(player, bpId)
        return
    end
    
    if data.Coins < bpCfg.Cost then
        remotes.ShowNotification:FireClient(player, "Not enough coins!", Color3.fromRGB(255, 80, 80))
        return
    end
    
    data.Coins = data.Coins - bpCfg.Cost
    data.OwnedBackpacks[sId] = true
    data.EquippedBackpack = bpId
    
    EquipmentService:ApplyEquipment(player, data)
    DataService:Sync(player)
    
    remotes.ShowNotification:FireClient(player, "Purchased & Equipped " .. bpCfg.Name .. "!", Color3.fromRGB(80, 255, 120))
    remotes.PlayWorldSound:FireClient(player, "BuyUpgrade")
end

function ShopService:EquipBackpack(player, bpId)
    local bpCfg = GameConfig.Backpacks[bpId]
    if not bpCfg then return end
    
    local data = DataService:Get(player)
    if not data then return end
    
    local sId = tostring(bpId)
    if not data.OwnedBackpacks[sId] then return end
    
    data.EquippedBackpack = bpId
    EquipmentService:ApplyEquipment(player, data)
    DataService:Sync(player)
    
    remotes.ShowNotification:FireClient(player, "Equipped " .. bpCfg.Name .. "!", Color3.fromRGB(100, 200, 255))
end

return ShopService
