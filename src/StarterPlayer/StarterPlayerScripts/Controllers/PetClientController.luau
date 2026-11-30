local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local petsFolder = ReplicatedStorage:WaitForChild("Assets"):WaitForChild("Pets")
local player = Players.LocalPlayer

local PetClientController = {}
local activePetInstances = {}

function PetClientController:Init(DataController)
    self.DataController = DataController
    
    DataController:OnDataChanged(function(data)
        self:UpdatePets(data)
    end)
    
    RunService.RenderStepped:Connect(function()
        self:RenderPets()
    end)
end

function PetClientController:UpdatePets(data)
    if not data then return end
    local equippedIds = data.EquippedPets or {}
    
    -- Clear removed pets
    for uId, inst in pairs(activePetInstances) do
        local stillEquipped = false
        for _, eqId in ipairs(equippedIds) do
            if eqId == uId then
                stillEquipped = true
                break
            end
        end
        if not stillEquipped then
            inst:Destroy()
            activePetInstances[uId] = nil
        end
    end
    
    -- Spawn new pets
    for _, eqId in ipairs(equippedIds) do
        if not activePetInstances[eqId] then
            -- Find pet config
            local petRecord = nil
            for _, p in ipairs(data.Pets or {}) do
                if p.UniqueId == eqId then
                    petRecord = p
                    break
                end
            end
            
            if petRecord then
                local template = petsFolder:FindFirstChild(petRecord.Id)
                if template then
                    local clone = template:Clone()
                    clone.Name = "FollowerPet_" .. eqId
                    for _, pt in ipairs(clone:GetDescendants()) do
                        if pt:IsA("BasePart") then
                            pt.CanCollide = false
                            pt.Anchored = true
                        end
                    end
                    clone.Parent = Workspace
                    activePetInstances[eqId] = clone
                end
            end
        end
    end
end

function PetClientController:RenderPets()
    local char = player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    
    local petsList = {}
    for _, inst in pairs(activePetInstances) do
        table.insert(petsList, inst)
    end
    
    local count = #petsList
    if count == 0 then return end
    
    local t = os.clock()
    for i, pet in ipairs(petsList) do
        local angle = t * 1.5 + (i * (2 * math.pi / count))
        local radius = 4.2
        local bob = math.sin(t * 3.5 + i) * 0.35
        
        local offset = Vector3.new(math.cos(angle) * radius, 0.8 + bob, math.sin(angle) * radius)
        local targetPos = hrp.Position + offset
        
        if pet.PrimaryPart then
            local currentPos = pet.PrimaryPart.Position
            local newPos = currentPos:Lerp(targetPos, 0.2)
            local lookAt = hrp.Position + Vector3.new(0, 0.5, 0)
            pet.PrimaryPart.CFrame = CFrame.lookAt(newPos, lookAt)
        end
    end
end

return PetClientController
