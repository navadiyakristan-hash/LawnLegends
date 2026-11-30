local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GameConfig = require(ReplicatedStorage.Config.GameConfig)
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local DataController = {}
local currentData = nil
local listeners = {}

function DataController:Init()
    remotes.DataSync.OnClientEvent:Connect(function(newData)
        currentData = newData
        for _, cb in ipairs(listeners) do
            task.spawn(cb, currentData)
        end
    end)
    
    -- Fetch immediate initial data from server
    task.spawn(function()
        local getRemote = remotes:WaitForChild("GetServerData", 5)
        if getRemote and getRemote:IsA("RemoteFunction") then
            local initialData = getRemote:InvokeServer()
            if initialData then
                currentData = initialData
                for _, cb in ipairs(listeners) do
                    task.spawn(cb, currentData)
                end
            end
        end
    end)
end

function DataController:GetData()
    if not currentData then
        local getRemote = remotes:FindFirstChild("GetServerData")
        if getRemote and getRemote:IsA("RemoteFunction") then
            local ok, res = pcall(function()
                return getRemote:InvokeServer()
            end)
            if ok and res then
                currentData = res
            end
        end
    end
    return currentData
end

function DataController:OnDataChanged(callback)
    table.insert(listeners, callback)
    if currentData then
        task.spawn(callback, currentData)
    else
        task.spawn(function()
            local d = self:GetData()
            if d then callback(d) end
        end)
    end
end

function DataController:GetMaxCapacity()
    local data = self:GetData()
    if not data then return 25 end
    local bpCfg = GameConfig.Backpacks[data.EquippedBackpack or 1]
    local baseCap = bpCfg and bpCfg.Capacity or 25
    local capLvl = (data.Upgrades and data.Upgrades.BackpackCapacity) or 0
    local capMult = 1 + (capLvl * 0.20)
    
    local petBonus = 0
    if data.EquippedPets and data.Pets then
        for _, uId in ipairs(data.EquippedPets) do
            for _, p in ipairs(data.Pets) do
                if p.UniqueId == uId then
                    local pCfg = GameConfig.Pets[p.Id]
                    if pCfg and pCfg.CapacityBonus then
                        petBonus = petBonus + pCfg.CapacityBonus
                    end
                end
            end
        end
    end
    
    return math.floor(baseCap * capMult * (1 + petBonus))
end

return DataController
