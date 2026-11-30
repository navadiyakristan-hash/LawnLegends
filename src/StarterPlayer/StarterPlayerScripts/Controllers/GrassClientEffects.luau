local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remotes = ReplicatedStorage:WaitForChild("Remotes")
local player = Players.LocalPlayer

local GrassClientEffects = {}
local clumpCache = {}

function GrassClientEffects:Init()
    local grassFolder = Workspace:WaitForChild("Map"):WaitForChild("GrassFields")
    for _, zFolder in ipairs(grassFolder:GetChildren()) do
        for _, clump in ipairs(zFolder:GetChildren()) do
            local cid = clump:GetAttribute("ClumpId")
            if cid then
                clumpCache[cid] = clump
            end
        end
    end
    
    remotes.GrassCutEffect.OnClientEvent:Connect(function(clumpId, amount, variety, cutter)
        self:OnGrassEffect(clumpId, amount, variety, cutter)
    end)
end

function GrassClientEffects:OnGrassEffect(clumpId, amount, variety, cutter)
    local clump = clumpCache[clumpId]
    if not clump then return end
    
    local blade1 = clump:FindFirstChild("Blade1")
    local blade2 = clump:FindFirstChild("Blade2")
    local origH = clump:GetAttribute("BladeHeight") or 3.0
    
    if variety == "Regrow" then
        -- Regrow animation
        if blade1 then
            local t = TweenService:Create(blade1, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Size = Vector3.new(0.6, origH, 1.8)
            })
            t:Play()
        end
        if blade2 then
            local t = TweenService:Create(blade2, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Size = Vector3.new(0.6, origH * 0.9, 1.8)
            })
            t:Play()
        end
    else
        -- Cut animation
        if blade1 then
            local t = TweenService:Create(blade1, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Size = Vector3.new(0.6, 0.15, 1.8)
            })
            t:Play()
        end
        if blade2 then
            local t = TweenService:Create(blade2, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Size = Vector3.new(0.6, 0.15, 1.8)
            })
            t:Play()
        end
        
        -- Spawn floating text for local player
        if cutter == player and amount > 0 and clump.PrimaryPart then
            local bb = Instance.new("BillboardGui")
            bb.Size = UDim2.new(0, 140, 0, 40)
            bb.StudsOffset = Vector3.new(0, 2, 0)
            bb.AlwaysOnTop = true
            
            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(1, 0, 1, 0)
            lbl.BackgroundTransparency = 1
            lbl.Font = Enum.Font.FredokaOne
            lbl.TextScaled = true
            lbl.TextStrokeTransparency = 0
            lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            lbl.Text = "+" .. tostring(amount) .. " Grass"
            
            if variety == "Golden" then
                lbl.TextColor3 = Color3.fromRGB(255, 215, 0)
                lbl.Text = "✨ +" .. tostring(amount) .. " GOLDEN!"
            elseif variety == "Magical" then
                lbl.TextColor3 = Color3.fromRGB(255, 80, 240)
                lbl.Text = "🌈 +" .. tostring(amount) .. " RAINBOW!"
            else
                lbl.TextColor3 = Color3.fromRGB(120, 255, 120)
            end
            
            lbl.Parent = bb
            bb.Parent = clump.PrimaryPart
            
            local startOffset = bb.StudsOffset
            local tweenOffset = TweenService:Create(bb, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                StudsOffset = startOffset + Vector3.new(0, 2.5, 0)
            })
            local tweenFade = TweenService:Create(lbl, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                TextTransparency = 1,
                TextStrokeTransparency = 1
            })
            tweenOffset:Play()
            tweenFade:Play()
            
            task.delay(0.75, function()
                bb:Destroy()
            end)
        end
    end
end

return GrassClientEffects
