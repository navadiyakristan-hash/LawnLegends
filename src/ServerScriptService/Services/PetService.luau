local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GameConfig = require(ReplicatedStorage.Config.GameConfig)
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local DataService = require(script.Parent:WaitForChild("DataService"))
local EquipmentService = require(script.Parent:WaitForChild("EquipmentService"))

local PetService = {}

function PetService:Init()
    remotes.HatchEggRequest.OnServerEvent:Connect(function(player)
        self:HatchEgg(player)
    end)
    remotes.EquipPetRequest.OnServerEvent:Connect(function(player, uniqueId)
        self:EquipPet(player, uniqueId)
    end)
    remotes.UnequipPetRequest.OnServerEvent:Connect(function(player, uniqueId)
        self:UnequipPet(player, uniqueId)
    end)
end

function PetService:HatchEgg(player)
    local data = DataService:Get(player)
    if not data then return end
    
    local cost = GameConfig.EggCost or 1000
    if data.Coins < cost then
        remotes.ShowNotification:FireClient(player, "Not enough coins! (1,000 Coins needed)", Color3.fromRGB(255, 80, 80))
        return
    end
    
    data.Coins = data.Coins - cost
    
    local roll = math.random(1, 100)
    local selectedId = "Rabbit"
    if roll <= 1 then
        selectedId = "MagicalDeer"
    elseif roll <= 6 then
        selectedId = "GrassDragon"
    elseif roll <= 20 then
        selectedId = "GoldenBee"
    elseif roll <= 50 then
        selectedId = "GardenCat"
    else
        selectedId = "Rabbit"
    end
    
    local petCfg = GameConfig.Pets[selectedId]
    local newPet = {
        UniqueId = HttpService:GenerateGUID(false),
        Id = selectedId,
        Level = 1
    }
    
    table.insert(data.Pets, newPet)
    
    if #data.EquippedPets < GameConfig.MaxEquippedPets then
        table.insert(data.EquippedPets, newPet.UniqueId)
        EquipmentService:UpdateSpeed(player, data)
    end
    
    DataService:Sync(player)
    
    local rarityColors = {
        Common = Color3.fromRGB(200, 200, 200),
        Uncommon = Color3.fromRGB(80, 220, 80),
        Rare = Color3.fromRGB(60, 150, 255),
        Epic = Color3.fromRGB(180, 60, 240),
        Legendary = Color3.fromRGB(255, 215, 0)
    }
    local col = rarityColors[petCfg.Rarity] or Color3.fromRGB(255, 255, 255)
    remotes.ShowNotification:FireClient(player, "🐣 HATCHED: [" .. petCfg.Rarity .. "] " .. petCfg.Name .. "!", col)
    remotes.PlayWorldSound:FireClient(player, "HatchEgg")
end

function PetService:EquipPet(player, uniqueId)
    local data = DataService:Get(player)
    if not data then return end
    
    local owns = false
    for _, p in ipairs(data.Pets) do
        if p.UniqueId == uniqueId then
            owns = true
            break
        end
    end
    if not owns then return end
    
    for _, id in ipairs(data.EquippedPets) do
        if id == uniqueId then return end
    end
    
    if #data.EquippedPets >= GameConfig.MaxEquippedPets then
        remotes.ShowNotification:FireClient(player, "Max 3 pets equipped! Unequip one first.", Color3.fromRGB(255, 120, 120))
        return
    end
    
    table.insert(data.EquippedPets, uniqueId)
    EquipmentService:UpdateSpeed(player, data)
    DataService:Sync(player)
end

function PetService:UnequipPet(player, uniqueId)
    local data = DataService:Get(player)
    if not data then return end
    
    for i, id in ipairs(data.EquippedPets) do
        if id == uniqueId then
            table.remove(data.EquippedPets, i)
            break
        end
    end
    
    EquipmentService:UpdateSpeed(player, data)
    DataService:Sync(player)
end

return PetService
