local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GameConfig = require(ReplicatedStorage.Config.GameConfig)
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local DataService = require(script.Parent:WaitForChild("DataService"))

local QuestService = {}

function QuestService:Init()
    remotes.ClaimQuestRequest.OnServerEvent:Connect(function(player, questId)
        self:ClaimQuest(player, questId)
    end)
end

function QuestService:CheckQuestProgress(player, questType, increment, absoluteVal)
    local data = DataService:Get(player)
    if not data or not data.Quests then return end
    
    local anyChanged = false
    
    for qId, qCfg in pairs(GameConfig.Quests) do
        local sId = tostring(qId)
        local qState = data.Quests[sId]
        if not qState then
            qState = { Progress = 0, Completed = false, Claimed = false }
            data.Quests[sId] = qState
        end
        
        if not qState.Completed and qCfg.Type == questType then
            if absoluteVal then
                qState.Progress = absoluteVal
            else
                qState.Progress = (qState.Progress or 0) + (increment or 1)
            end
            
            if qState.Progress >= qCfg.Target then
                qState.Progress = qCfg.Target
                qState.Completed = true
                remotes.ShowNotification:FireClient(player, "🏆 QUEST COMPLETE: " .. qCfg.Title .. "! Claim in Quests menu.", Color3.fromRGB(100, 255, 100))
                remotes.PlayWorldSound:FireClient(player, "QuestComplete")
            end
            anyChanged = true
        end
    end
    
    if anyChanged then
        DataService:Sync(player)
    end
end

function QuestService:OnGrassCut(player, amount, variety)
    self:CheckQuestProgress(player, "CutGrass", amount)
    if variety == "Golden" then
        self:CheckQuestProgress(player, "CutGolden", 1)
    end
end

function QuestService:OnGrassSold(player, amount)
    self:CheckQuestProgress(player, "SellTimes", 1)
end

function QuestService:OnCoinsEarned(player, totalCoins)
    self:CheckQuestProgress(player, "TotalCoins", nil, totalCoins)
end

function QuestService:OnUpgradePurchased(player)
    self:CheckQuestProgress(player, "BuyUpgrades", 1)
end

function QuestService:OnZoneUnlocked(player, zoneId)
    if zoneId >= 2 then
        self:CheckQuestProgress(player, "WorldExplorer", 1)
    end
end

function QuestService:ClaimQuest(player, questId)
    local qCfg = GameConfig.Quests[tonumber(questId)]
    if not qCfg then return end
    
    local data = DataService:Get(player)
    if not data or not data.Quests then return end
    
    local sId = tostring(questId)
    local qState = data.Quests[sId]
    if not qState or not qState.Completed or qState.Claimed then
        return
    end
    
    qState.Claimed = true
    data.Coins = data.Coins + qCfg.RewardCoins
    DataService:Sync(player)
    
    remotes.ShowNotification:FireClient(player, "Reward Claimed: +" .. tostring(qCfg.RewardCoins) .. " Coins!", Color3.fromRGB(255, 215, 0))
    remotes.PlayWorldSound:FireClient(player, "DailyReward")
end

return QuestService
