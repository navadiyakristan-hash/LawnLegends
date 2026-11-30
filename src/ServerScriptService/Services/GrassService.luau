local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GameConfig = require(ReplicatedStorage.Config.GameConfig)
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local DataService = require(script.Parent:WaitForChild("DataService"))
local QuestService = require(script.Parent:WaitForChild("QuestService"))

local GrassService = {}
local clumps = {}
local lastCutTime = {}

function GrassService:Init()
    local grassFolder = Workspace:WaitForChild("Map"):WaitForChild("GrassFields")
    for _, zFolder in ipairs(grassFolder:GetChildren()) do
        for _, clump in ipairs(zFolder:GetChildren()) do
            local cid = clump:GetAttribute("ClumpId")
            if cid then
                clumps[cid] = clump
            end
        end
    end
    
    remotes.CutGrassRequest.OnServerEvent:Connect(function(player, targetClumpId)
        self:HandleCut(player, targetClumpId)
    end)
    
    task.spawn(function()
        while true do
            task.wait(90)
            self:SpawnRareGrassEvent()
        end
    end)
end

function GrassService:GetMaxCapacity(player, data)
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

function GrassService:HandleCut(player, clumpId)
    local char = player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    
    local data = DataService:Get(player)
    if not data then return end
    
    local toolCfg = GameConfig.Tools[data.EquippedTool or 1]
    if not toolCfg then return end
    
    local speedLvl = (data.Upgrades and data.Upgrades.CuttingSpeed) or 0
    local speedReduction = math.clamp(speedLvl * 0.05, 0, 0.5)
    local cooldown = toolCfg.Cooldown * (1 - speedReduction)
    
    local now = os.clock()
    if lastCutTime[player] and (now - lastCutTime[player]) < (cooldown - 0.05) then
        return
    end
    lastCutTime[player] = now
    
    local maxCap = self:GetMaxCapacity(player, data)
    if data.Grass >= maxCap then
        remotes.ShowNotification:FireClient(player, "Backpack Full! Visit the Selling Station!", Color3.fromRGB(255, 80, 80))
        return
    end
    
    local cid = tonumber(clumpId) or clumpId
    local clump = clumps[cid]
    if not clump or not clump.PrimaryPart then
        local grassFolder = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("GrassFields")
        if grassFolder then
            for _, zFolder in ipairs(grassFolder:GetChildren()) do
                for _, c in ipairs(zFolder:GetChildren()) do
                    if c:GetAttribute("ClumpId") == cid or c.Name == "Clump_" .. tostring(cid) then
                        clump = c
                        clumps[cid] = c
                        break
                    end
                end
                if clump then break end
            end
        end
    end
    
    if not clump or not clump.PrimaryPart then return end
    
    local isAvail = clump:GetAttribute("IsAvailable")
    if isAvail == false then return end
    
    local rangeLvl = (data.Upgrades and data.Upgrades.CuttingRange) or 0
    local maxRange = toolCfg.Range * (1 + rangeLvl * 0.15) + 6
    local dist = (hrp.Position - clump.PrimaryPart.Position).Magnitude
    if dist > maxRange then return end
    
    local zId = clump:GetAttribute("ZoneId") or 1
    if not data.UnlockedZones[tostring(zId)] and not data.UnlockedZones[zId] then
        remotes.ShowNotification:FireClient(player, "Unlock this zone first!", Color3.fromRGB(255, 100, 100))
        return
    end
    
    clump:SetAttribute("IsAvailable", false)
    
    local variety = clump:GetAttribute("Variety") or "Normal"
    local varietyCfg = GameConfig.GrassVarieties[variety] or GameConfig.GrassVarieties.Normal
    local zoneCfg = GameConfig.Zones[zId] or GameConfig.Zones[1]
    
    local powerLvl = (data.Upgrades and data.Upgrades.CuttingPower) or 0
    local harvestAmount = math.floor(toolCfg.Power * (1 + powerLvl * 0.25) * varietyCfg.Multiplier)
    harvestAmount = math.clamp(harvestAmount, 1, maxCap - data.Grass)
    
    data.Grass = data.Grass + harvestAmount
    data.Stats.TotalGrassCut = data.Stats.TotalGrassCut + harvestAmount
    
    QuestService:OnGrassCut(player, harvestAmount, variety)
    DataService:Sync(player)
    
    remotes.GrassCutEffect:FireAllClients(cid, harvestAmount, variety, player)
    
    local respawnTime = zoneCfg.RespawnTime or 4
    task.delay(respawnTime, function()
        if clump and clump.Parent then
            clump:SetAttribute("IsAvailable", true)
            remotes.GrassCutEffect:FireAllClients(cid, 0, "Regrow", nil)
        end
    end)
end

function GrassService:SpawnRareGrassEvent()
    local allClumpList = {}
    for _, c in pairs(clumps) do
        table.insert(allClumpList, c)
    end
    if #allClumpList == 0 then return end
    
    local chosen = allClumpList[math.random(1, #allClumpList)]
    if chosen then
        chosen:SetAttribute("Variety", "Magical")
        chosen:SetAttribute("IsAvailable", true)
        
        for _, p in ipairs(chosen:GetChildren()) do
            if p.Name:find("Blade") and p:IsA("BasePart") then
                p.Color = Color3.fromRGB(255, 80, 240)
                p.Material = Enum.Material.Neon
            end
        end
        
        remotes.ShowNotification:FireAllClients("✨ A RAINBOW GRASS PATCH HAS SPAWNED! ✨", Color3.fromRGB(255, 215, 0))
    end
end

return GrassService
