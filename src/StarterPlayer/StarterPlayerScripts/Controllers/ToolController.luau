local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local GameConfig = require(ReplicatedStorage.Config.GameConfig)
local SoundManager = require(ReplicatedStorage.Modules.SoundManager)
local DataController = require(script.Parent:WaitForChild("DataController"))
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local ToolController = {}
local player = Players.LocalPlayer
local isHoldingCut = false
local lastCutTime = 0

function ToolController:Init()
    player = Players.LocalPlayer or Players:GetPlayers()[1]
    
    -- Mouse / touch input
    UserInputService.InputBegan:Connect(function(input, gpe)
        if gpe then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isHoldingCut = true
            self:TryCut()
        elseif input.KeyCode == Enum.KeyCode.F or input.KeyCode == Enum.KeyCode.E or input.KeyCode == Enum.KeyCode.Space then
            isHoldingCut = true
            self:TryCut()
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input, gpe)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isHoldingCut = false
        elseif input.KeyCode == Enum.KeyCode.F or input.KeyCode == Enum.KeyCode.E or input.KeyCode == Enum.KeyCode.Space then
            isHoldingCut = false
        end
    end)
    
    -- Continuous auto-cut loop when holding
    task.spawn(function()
        while true do
            task.wait(0.05)
            if isHoldingCut then
                self:TryCut()
            end
        end
    end)
end

function ToolController:TriggerCutManual()
    self:TryCut()
end

function ToolController:TryCut()
    if not player then player = Players.LocalPlayer end
    local char = player and player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    
    local data = DataController:GetData()
    if not data then return end
    
    local toolCfg = GameConfig.Tools[data.EquippedTool or 1]
    if not toolCfg then return end
    
    -- Cooldown check
    local speedLvl = (data.Upgrades and data.Upgrades.CuttingSpeed) or 0
    local speedReduction = math.clamp(speedLvl * 0.05, 0, 0.5)
    local cooldown = toolCfg.Cooldown * (1 - speedReduction)
    
    local now = os.clock()
    if (now - lastCutTime) < cooldown then return end
    
    -- Capacity check
    local maxCap = DataController:GetMaxCapacity()
    if data.Grass >= maxCap then
        remotes.ShowNotification:FireClient(player, "Backpack Full! Visit the Selling Station!", Color3.fromRGB(255, 80, 80))
        return
    end
    
    -- Find closest available grass clump
    local rangeLvl = (data.Upgrades and data.Upgrades.CuttingRange) or 0
    local maxRange = toolCfg.Range * (1 + rangeLvl * 0.15)
    
    local bestClump = nil
    local bestDist = maxRange + 1
    
    local grassFolder = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("GrassFields")
    if not grassFolder then return end
    
    for _, zFolder in ipairs(grassFolder:GetChildren()) do
        for _, clump in ipairs(zFolder:GetChildren()) do
            if clump:GetAttribute("IsAvailable") == true and clump.PrimaryPart then
                local dist = (hrp.Position - clump.PrimaryPart.Position).Magnitude
                if dist <= maxRange and dist < bestDist then
                    bestDist = dist
                    bestClump = clump
                end
            end
        end
    end
    
    if not bestClump then return end
    lastCutTime = now
    
    -- Play character animation
    self:PlayCutAnimation(char, data.EquippedTool or 1)
    
    -- Play sound
    if (data.EquippedTool or 1) <= 3 then
        SoundManager.Play("CutGrass")
    else
        SoundManager.Play("CutHeavy")
    end
    
    -- Fire server
    local clumpId = bestClump:GetAttribute("ClumpId")
    if clumpId then
        remotes.CutGrassRequest:FireServer(clumpId)
    end
end

function ToolController:PlayCutAnimation(char, toolId)
    local toolModel = char:FindFirstChild("EquippedToolModel")
    if toolModel and toolModel.PrimaryPart then
        local originalCFrame = toolModel.PrimaryPart.CFrame
        local tweenInfo = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, true)
        
        local targetCFrame
        if toolId <= 3 then
            targetCFrame = originalCFrame * CFrame.Angles(0, 0, math.rad(-25))
        else
            targetCFrame = originalCFrame * CFrame.new(0, -0.2, -0.6)
        end
        
        local tween = TweenService:Create(toolModel.PrimaryPart, tweenInfo, { CFrame = targetCFrame })
        tween:Play()
    end
end

return ToolController
