local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GameConfig = require(ReplicatedStorage.Config.GameConfig)
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local DataService = require(script.Parent:WaitForChild("DataService"))

local DailyRewardService = {}

function DailyRewardService:Init()
    remotes.ClaimDailyRewardRequest.OnServerEvent:Connect(function(player)
        self:ClaimReward(player)
    end)
end

function DailyRewardService:IsClaimable(data)
    if not data or not data.DailyRewards then return false, 0 end
    local lastClaim = data.DailyRewards.LastClaimTimestamp or 0
    local now = os.time()
    
    if lastClaim == 0 then
        return true, 1
    end
    
    local diff = now - lastClaim
    local cooldown = 20 * 3600
    
    if diff >= cooldown then
        local nextDay = ((data.DailyRewards.Streak or 0) % 7) + 1
        return true, nextDay
    else
        return false, (data.DailyRewards.Streak or 1)
    end
end

function DailyRewardService:ClaimReward(player)
    local data = DataService:Get(player)
    if not data then return end
    
    local claimable, targetDay = self:IsClaimable(data)
    if not claimable then
        local remaining = 20 * 3600 - (os.time() - (data.DailyRewards.LastClaimTimestamp or 0))
        local hours = math.floor(remaining / 3600)
        local mins = math.floor((remaining % 3600) / 60)
        remotes.ShowNotification:FireClient(player, "Next daily reward in " .. tostring(hours) .. "h " .. tostring(mins) .. "m!", Color3.fromRGB(255, 180, 50))
        return
    end
    
    local rewardCfg = GameConfig.DailyRewards[targetDay]
    if not rewardCfg then return end
    
    data.DailyRewards.Streak = targetDay
    data.DailyRewards.LastClaimTimestamp = os.time()
    data.Coins = data.Coins + rewardCfg.Coins
    
    if rewardCfg.Pet then
        table.insert(data.Pets, {
            UniqueId = HttpService:GenerateGUID(false),
            Id = rewardCfg.Pet,
            Level = 1
        })
    end
    
    DataService:Sync(player)
    
    remotes.ShowNotification:FireClient(player, "🎁 CLAIMED DAY " .. tostring(targetDay) .. ": +" .. tostring(rewardCfg.Coins) .. " Coins!", Color3.fromRGB(255, 215, 0))
    remotes.PlayWorldSound:FireClient(player, "DailyReward")
end

return DailyRewardService
