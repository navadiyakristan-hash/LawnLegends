local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GameConfig = require(ReplicatedStorage.Config.GameConfig)
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local DataService = require(script.Parent:WaitForChild("DataService"))
local QuestService = require(script.Parent:WaitForChild("QuestService"))

local SellingService = {}

function SellingService:Init()
    local sellPad = Workspace:WaitForChild("Map"):WaitForChild("Hub"):WaitForChild("SellStationPad")
    
    local debounce = {}
    sellPad.Touched:Connect(function(hit)
        local char = hit.Parent
        local player = Players:GetPlayerFromCharacter(char)
        if not player then return end
        
        local now = os.clock()
        if debounce[player] and (now - debounce[player]) < 1.0 then return end
        debounce[player] = now
        
        self:SellGrass(player)
    end)
    
    remotes.SellGrassRequest.OnServerEvent:Connect(function(player)
        local char = player.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        
        local dist = (hrp.Position - sellPad.Position).Magnitude
        if dist > 25 then return end
        
        self:SellGrass(player)
    end)
end

function SellingService:SellGrass(player)
    local data = DataService:Get(player)
    if not data or data.Grass <= 0 then return end
    
    local grassSold = data.Grass
    local grassRate = 1.0
    
    local rebirths = data.Rebirths or 0
    local rebirthMult = 1 + (rebirths * GameConfig.Rebirth.MultiplierPerRebirth)
    
    local petBonus = 0
    if data.EquippedPets and data.Pets then
        for _, uId in ipairs(data.EquippedPets) do
            for _, p in ipairs(data.Pets) do
                if p.UniqueId == uId then
                    local pCfg = GameConfig.Pets[p.Id]
                    if pCfg and pCfg.CoinBonus then
                        petBonus = petBonus + pCfg.CoinBonus
                    end
                end
            end
        end
    end
    
    local totalCoins = math.floor(grassSold * grassRate * rebirthMult * (1 + petBonus))
    totalCoins = math.max(totalCoins, 1)
    
    data.Grass = 0
    data.Coins = data.Coins + totalCoins
    data.Stats.TotalCoinsEarned = (data.Stats.TotalCoinsEarned or 0) + totalCoins
    data.Stats.TotalSales = (data.Stats.TotalSales or 0) + 1
    
    QuestService:OnGrassSold(player, grassSold)
    QuestService:OnCoinsEarned(player, data.Stats.TotalCoinsEarned)
    
    DataService:Sync(player)
    
    remotes.ShowNotification:FireClient(player, "+" .. tostring(totalCoins) .. " Coins!", Color3.fromRGB(255, 220, 50))
    remotes.PlayWorldSound:FireClient(player, "SellChime")
end

return SellingService
