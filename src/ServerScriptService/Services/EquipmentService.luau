local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GameConfig = require(ReplicatedStorage.Config.GameConfig)
local assets = ReplicatedStorage:WaitForChild("Assets")
local toolsFolder = assets:WaitForChild("Tools")
local backpacksFolder = assets:WaitForChild("Backpacks")

local EquipmentService = {}

function EquipmentService:ApplyEquipment(player, data)
    local char = player.Character
    if not char then return end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    
    local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
    local rightHand = char:FindFirstChild("RightHand") or char:FindFirstChild("Right Arm")
    if not torso or not rightHand then return end
    
    -- 1. Equip Backpack
    local existingBag = char:FindFirstChild("EquippedBackpack")
    if existingBag then existingBag:Destroy() end
    
    local bpId = data.EquippedBackpack or 1
    local bpTemplate = backpacksFolder:FindFirstChild("Backpack" .. tostring(bpId))
    if bpTemplate then
        local bpClone = bpTemplate:Clone()
        bpClone.Name = "EquippedBackpack"
        
        for _, part in ipairs(bpClone:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
                part.Massless = true
            end
        end
        
        local rootPart = bpClone.PrimaryPart or bpClone:FindFirstChild("Main")
        if rootPart then
            rootPart.CFrame = torso.CFrame * CFrame.new(0, 0.2, 0.9)
            local weld = Instance.new("WeldConstraint")
            weld.Part0 = torso
            weld.Part1 = rootPart
            weld.Parent = rootPart
        end
        bpClone.Parent = char
    end
    
    -- 2. Equip Tool Model
    local existingTool = char:FindFirstChild("EquippedToolModel")
    if existingTool then existingTool:Destroy() end
    
    local toolId = data.EquippedTool or 1
    local toolCfg = GameConfig.Tools[toolId]
    if toolCfg then
        local toolTemplate = toolsFolder:FindFirstChild(toolCfg.ModelName)
        if toolTemplate then
            local toolClone = toolTemplate:Clone()
            toolClone.Name = "EquippedToolModel"
            
            for _, part in ipairs(toolClone:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                    part.Massless = true
                end
            end
            
            local handle = toolClone.PrimaryPart or toolClone:FindFirstChild("Handle")
            if handle then
                if toolId <= 3 then
                    -- Handheld cutters
                    handle.CFrame = rightHand.CFrame * CFrame.new(0, -0.6, -0.2) * CFrame.Angles(math.rad(-90), 0, 0)
                    local weld = Instance.new("WeldConstraint")
                    weld.Part0 = rightHand
                    weld.Part1 = handle
                    weld.Parent = handle
                else
                    -- Push / Heavy mowers
                    handle.CFrame = torso.CFrame * CFrame.new(0, -0.5, -2.5)
                    local weld = Instance.new("WeldConstraint")
                    weld.Part0 = torso
                    weld.Part1 = handle
                    weld.Parent = handle
                end
            end
            toolClone.Parent = char
        end
    end
    
    -- 3. Update Walkspeed
    self:UpdateSpeed(player, data)
end

function EquipmentService:UpdateSpeed(player, data)
    local char = player.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    
    local speedLvl = data.Upgrades and data.Upgrades.MovementSpeed or 0
    local baseSpeed = 16
    local bonusSpeed = speedLvl * 2
    
    -- Pet speed bonuses
    local petBonus = 0
    if data.EquippedPets and data.Pets then
        for _, uId in ipairs(data.EquippedPets) do
            for _, p in ipairs(data.Pets) do
                if p.UniqueId == uId then
                    local pCfg = GameConfig.Pets[p.Id]
                    if pCfg and pCfg.SpeedBonus then
                        petBonus = petBonus + pCfg.SpeedBonus
                    end
                end
            end
        end
    end
    
    hum.WalkSpeed = math.floor((baseSpeed + bonusSpeed) * (1 + petBonus))
end

return EquipmentService
