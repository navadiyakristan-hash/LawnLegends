local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GameConfig = require(ReplicatedStorage.Config.GameConfig)
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local DataService = {}
local playerData = {}
_G.LawnLegendsPlayerData = playerData

local dataStore = nil

-- Attempt to connect to DataStore safely
local success, err = pcall(function()
    dataStore = DataStoreService:GetDataStore("LawnLegends_V1.0")
end)
if not success then
    warn("[DataService] DataStore disabled or in Studio mock mode:", err)
end

local function getDefaultData()
    local defaultQuests = {}
    for id, q in pairs(GameConfig.Quests) do
        defaultQuests[tostring(id)] = {
            Progress = 0,
            Completed = false,
            Claimed = false
        }
    end

    return {
        Coins = 0,
        Grass = 0,
        Rebirths = 0,
        RebirthPoints = 0,
        EquippedTool = 1,
        OwnedTools = { ["1"] = true },
        EquippedBackpack = 1,
        OwnedBackpacks = { ["1"] = true },
        Upgrades = {
            MovementSpeed = 0,
            BackpackCapacity = 0,
            CuttingSpeed = 0,
            CuttingPower = 0,
            CuttingRange = 0
        },
        UnlockedZones = { ["1"] = true },
        Pets = {},
        EquippedPets = {},
        DailyRewards = {
            Streak = 0,
            LastClaimTimestamp = 0
        },
        Quests = defaultQuests,
        Stats = {
            TotalGrassCut = 0,
            TotalCoinsEarned = 0,
            TotalSales = 0
        }
    }
end

local function reconcileData(saved)
    local default = getDefaultData()
    if type(saved) ~= "table" then return default end
    
    for k, v in pairs(default) do
        if saved[k] == nil then
            saved[k] = v
        elseif type(v) == "table" and type(saved[k]) == "table" then
            for subK, subV in pairs(v) do
                if saved[k][subK] == nil then
                    saved[k][subK] = subV
                end
            end
        end
    end
    return saved
end

-- Allow client to request initial data sync
local getRemote = remotes:FindFirstChild("GetServerData")
if getRemote and getRemote:IsA("RemoteFunction") then
    getRemote.OnServerInvoke = function(player)
        return DataService:Get(player)
    end
end

function DataService:Load(player)
    local uid = player.UserId
    local key = "Player_" .. tostring(uid)
    local loaded = nil
    
    if dataStore then
        local s, res = pcall(function()
            return dataStore:GetAsync(key)
        end)
        if s and res then
            loaded = res
        end
    end
    
    local data = reconcileData(loaded)
    playerData[uid] = data
    
    -- Setup leaderstats for standard leaderboard display
    local leaderstats = player:FindFirstChild("leaderstats")
    if not leaderstats then
        leaderstats = Instance.new("Folder")
        leaderstats.Name = "leaderstats"
        leaderstats.Parent = player
    end
    
    local coinsVal = leaderstats:FindFirstChild("Coins")
    if not coinsVal then
        coinsVal = Instance.new("NumberValue")
        coinsVal.Name = "Coins"
        coinsVal.Parent = leaderstats
    end
    coinsVal.Value = data.Coins
    
    local grassVal = leaderstats:FindFirstChild("Grass")
    if not grassVal then
        grassVal = Instance.new("NumberValue")
        grassVal.Name = "Grass"
        grassVal.Parent = leaderstats
    end
    grassVal.Value = data.Grass
    
    local rebirthsVal = leaderstats:FindFirstChild("Rebirths")
    if not rebirthsVal then
        rebirthsVal = Instance.new("IntValue")
        rebirthsVal.Name = "Rebirths"
        rebirthsVal.Parent = leaderstats
    end
    rebirthsVal.Value = data.Rebirths

    self:Sync(player)
    return data
end

function DataService:Save(player)
    local uid = (typeof(player) == "Instance" and player:IsA("Player")) and player.UserId or tonumber(player)
    local data = uid and playerData[uid]
    if not data then return end
    
    if dataStore then
        local key = "Player_" .. tostring(uid)
        pcall(function()
            dataStore:SetAsync(key, data)
        end)
    end
end

function DataService:Get(player)
    local uid = (typeof(player) == "Instance" and player:IsA("Player")) and player.UserId or tonumber(player)
    if not uid then return nil end
    
    if not playerData[uid] and typeof(player) == "Instance" and player:IsA("Player") then
        return self:Load(player)
    end
    
    return playerData[uid]
end

function DataService:Sync(player)
    local data = self:Get(player)
    if not data then return end
    
    -- Update leaderstats
    local leaderstats = player:FindFirstChild("leaderstats")
    if leaderstats then
        local c = leaderstats:FindFirstChild("Coins")
        if c then c.Value = data.Coins end
        local g = leaderstats:FindFirstChild("Grass")
        if g then g.Value = data.Grass end
        local r = leaderstats:FindFirstChild("Rebirths")
        if r then r.Value = data.Rebirths end
    end
    
    remotes.DataSync:FireClient(player, data)
end

function DataService:Remove(player)
    self:Save(player)
    local uid = (typeof(player) == "Instance" and player:IsA("Player")) and player.UserId or tonumber(player)
    if uid then
        playerData[uid] = nil
    end
end

return DataService
