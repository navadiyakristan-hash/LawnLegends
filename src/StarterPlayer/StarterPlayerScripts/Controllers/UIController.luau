local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local GameConfig = require(ReplicatedStorage.Config.GameConfig)
local FormatNumber = require(ReplicatedStorage.Modules.FormatNumber)
local SoundManager = require(ReplicatedStorage.Modules.SoundManager)
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local UIController = {}
local player = nil
local pGui = nil
local activeModal = nil
local modals = {}
local refreshFunctions = {}
local hudElements = {}

-- Styling constants
local COLOR_BG = Color3.fromRGB(24, 28, 36)
local COLOR_CARD = Color3.fromRGB(34, 40, 52)
local COLOR_CARD_LIGHT = Color3.fromRGB(44, 52, 68)
local COLOR_ACCENT = Color3.fromRGB(80, 215, 90)
local COLOR_GOLD = Color3.fromRGB(255, 215, 30)
local COLOR_BLUE = Color3.fromRGB(60, 160, 240)
local COLOR_PURPLE = Color3.fromRGB(170, 70, 240)
local COLOR_RED = Color3.fromRGB(240, 70, 70)

local function roundCorner(gui, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 10)
    c.Parent = gui
    return c
end

local function addStroke(gui, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color or Color3.fromRGB(60, 70, 85)
    s.Thickness = thickness or 1.5
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = gui
    return s
end

local function clearCards(scroll)
    for _, c in ipairs(scroll:GetChildren()) do
        if not c:IsA("UILayout") and not c:IsA("UIGridStyleLayout") then
            c:Destroy()
        end
    end
end

function UIController:Init(DataController, ToolController)
    self.DataController = DataController
    self.ToolController = ToolController
    
    player = Players.LocalPlayer or Players:GetPlayers()[1]
    if player then
        pGui = player:WaitForChild("PlayerGui")
    end
    
    if pGui then
        self:BuildGUI()
    end
    
    DataController:OnDataChanged(function(data)
        self:UpdateHUD(data)
        self:RefreshActiveModal(data)
    end)
    
    remotes.ShowNotification.OnClientEvent:Connect(function(text, color)
        self:ShowToast(text, color)
    end)
    
    remotes.PlayWorldSound.OnClientEvent:Connect(function(sName)
        SoundManager.Play(sName)
    end)
    
    self:SetupKioskDetection()
end

function UIController:BuildGUI()
    if not pGui then return end
    local old = pGui:FindFirstChild("LawnLegendsGui")
    if old then old:Destroy() end
    
    local sg = Instance.new("ScreenGui")
    sg.Name = "LawnLegendsGui"
    sg.ResetOnSpawn = false
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    sg.Parent = pGui
    self.ScreenGui = sg
    
    self:BuildTopBar(sg)
    self:BuildBottomHUD(sg)
    self:BuildSideMenu(sg)
    self:BuildModals(sg)
    self:BuildToastContainer(sg)
    self:BuildMobileCutButton(sg)
end

function UIController:BuildTopBar(parent)
    local topFrame = Instance.new("Frame")
    topFrame.Name = "TopBar"
    topFrame.Size = UDim2.new(0, 480, 0, 52)
    topFrame.Position = UDim2.new(0.5, -240, 0, 14)
    topFrame.BackgroundColor3 = COLOR_BG
    topFrame.BorderSizePixel = 0
    roundCorner(topFrame, 14)
    addStroke(topFrame, Color3.fromRGB(50, 60, 75), 2)
    topFrame.Parent = parent
    
    local uiLayout = Instance.new("UIListLayout")
    uiLayout.FillDirection = Enum.FillDirection.Horizontal
    uiLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    uiLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    uiLayout.Padding = UDim.new(0, 12)
    uiLayout.Parent = topFrame
    
    -- Coins
    local coinCard = Instance.new("Frame")
    coinCard.Size = UDim2.new(0, 140, 0, 38)
    coinCard.BackgroundColor3 = COLOR_CARD
    roundCorner(coinCard, 8)
    coinCard.Parent = topFrame
    
    local cIcon = Instance.new("TextLabel")
    cIcon.Size = UDim2.new(0, 34, 1, 0)
    cIcon.BackgroundTransparency = 1
    cIcon.Text = "💰"
    cIcon.TextSize = 20
    cIcon.Parent = coinCard
    
    local cVal = Instance.new("TextLabel")
    cVal.Name = "Value"
    cVal.Size = UDim2.new(1, -38, 1, 0)
    cVal.Position = UDim2.new(0, 36, 0, 0)
    cVal.BackgroundTransparency = 1
    cVal.Text = "0"
    cVal.TextColor3 = COLOR_GOLD
    cVal.Font = Enum.Font.FredokaOne
    cVal.TextScaled = true
    cVal.TextXAlignment = Enum.TextXAlignment.Left
    cVal.Parent = coinCard
    hudElements.Coins = cVal
    
    -- Grass
    local grassCard = Instance.new("Frame")
    grassCard.Size = UDim2.new(0, 140, 0, 38)
    grassCard.BackgroundColor3 = COLOR_CARD
    roundCorner(grassCard, 8)
    grassCard.Parent = topFrame
    
    local gIcon = Instance.new("TextLabel")
    gIcon.Size = UDim2.new(0, 34, 1, 0)
    gIcon.BackgroundTransparency = 1
    gIcon.Text = "🌱"
    gIcon.TextSize = 20
    gIcon.Parent = grassCard
    
    local gVal = Instance.new("TextLabel")
    gVal.Name = "Value"
    gVal.Size = UDim2.new(1, -38, 1, 0)
    gVal.Position = UDim2.new(0, 36, 0, 0)
    gVal.BackgroundTransparency = 1
    gVal.Text = "0"
    gVal.TextColor3 = COLOR_ACCENT
    gVal.Font = Enum.Font.FredokaOne
    gVal.TextScaled = true
    gVal.TextXAlignment = Enum.TextXAlignment.Left
    gVal.Parent = grassCard
    hudElements.Grass = gVal
    
    -- Rebirths
    local rebCard = Instance.new("Frame")
    rebCard.Size = UDim2.new(0, 140, 0, 38)
    rebCard.BackgroundColor3 = COLOR_CARD
    roundCorner(rebCard, 8)
    rebCard.Parent = topFrame
    
    local rIcon = Instance.new("TextLabel")
    rIcon.Size = UDim2.new(0, 34, 1, 0)
    rIcon.BackgroundTransparency = 1
    rIcon.Text = "👑"
    rIcon.TextSize = 20
    rIcon.Parent = rebCard
    
    local rVal = Instance.new("TextLabel")
    rVal.Name = "Value"
    rVal.Size = UDim2.new(1, -38, 1, 0)
    rVal.Position = UDim2.new(0, 36, 0, 0)
    rVal.BackgroundTransparency = 1
    rVal.Text = "Rebirth 0"
    rVal.TextColor3 = COLOR_PURPLE
    rVal.Font = Enum.Font.FredokaOne
    rVal.TextScaled = true
    rVal.TextXAlignment = Enum.TextXAlignment.Left
    rVal.Parent = rebCard
    hudElements.Rebirths = rVal
end

function UIController:BuildBottomHUD(parent)
    local botFrame = Instance.new("Frame")
    botFrame.Name = "BottomHUD"
    botFrame.Size = UDim2.new(0, 380, 0, 68)
    botFrame.Position = UDim2.new(0.5, -190, 1, -84)
    botFrame.BackgroundColor3 = COLOR_BG
    roundCorner(botFrame, 14)
    addStroke(botFrame, Color3.fromRGB(50, 60, 75), 2)
    botFrame.Parent = parent
    
    local toolLbl = Instance.new("TextLabel")
    toolLbl.Name = "ToolName"
    toolLbl.Size = UDim2.new(1, -20, 0, 20)
    toolLbl.Position = UDim2.new(0, 10, 0, 6)
    toolLbl.BackgroundTransparency = 1
    toolLbl.Text = "Equipped: Basic Scissors"
    toolLbl.TextColor3 = Color3.fromRGB(200, 210, 230)
    toolLbl.Font = Enum.Font.GothamBold
    toolLbl.TextScaled = true
    toolLbl.Parent = botFrame
    hudElements.ToolLabel = toolLbl
    
    local barBg = Instance.new("Frame")
    barBg.Name = "BarBg"
    barBg.Size = UDim2.new(1, -20, 0, 26)
    barBg.Position = UDim2.new(0, 10, 0, 32)
    barBg.BackgroundColor3 = COLOR_CARD
    roundCorner(barBg, 6)
    barBg.Parent = botFrame
    
    local barFill = Instance.new("Frame")
    barFill.Name = "Fill"
    barFill.Size = UDim2.new(0, 0, 1, 0)
    barFill.BackgroundColor3 = COLOR_ACCENT
    roundCorner(barFill, 6)
    barFill.Parent = barBg
    hudElements.CapacityFill = barFill
    
    local capText = Instance.new("TextLabel")
    capText.Name = "CapText"
    capText.Size = UDim2.new(1, 0, 1, 0)
    capText.BackgroundTransparency = 1
    capText.Text = "🎒 0 / 25 Grass"
    capText.TextColor3 = Color3.fromRGB(255, 255, 255)
    capText.Font = Enum.Font.FredokaOne
    capText.TextScaled = true
    capText.TextStrokeTransparency = 0.2
    capText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    capText.Parent = barBg
    hudElements.CapacityText = capText
end

function UIController:BuildMobileCutButton(parent)
    local btn = Instance.new("TextButton")
    btn.Name = "MobileCutBtn"
    btn.Size = UDim2.new(0, 80, 0, 80)
    btn.Position = UDim2.new(1, -95, 1, -170)
    btn.BackgroundColor3 = COLOR_ACCENT
    roundCorner(btn, 40)
    addStroke(btn, Color3.fromRGB(255, 255, 255), 3)
    
    btn.Text = "✂️\nCUT"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.FredokaOne
    btn.TextScaled = true
    btn.Parent = parent
    
    btn.MouseButton1Down:Connect(function()
        self.ToolController:TriggerCutManual()
    end)
end

function UIController:BuildSideMenu(parent)
    local sideFrame = Instance.new("Frame")
    sideFrame.Name = "SideMenu"
    sideFrame.Size = UDim2.new(0, 60, 0, 360)
    sideFrame.Position = UDim2.new(0, 14, 0.5, -180)
    sideFrame.BackgroundTransparency = 1
    sideFrame.Parent = parent
    
    local layout = Instance.new("UIListLayout")
    layout.FillDirection = Enum.FillDirection.Vertical
    layout.Padding = UDim.new(0, 8)
    layout.Parent = sideFrame
    
    local buttons = {
        { Id = "Shop", Icon = "🛒", Color = COLOR_BLUE, Tip = "Shop" },
        { Id = "Upgrades", Icon = "⚡", Color = COLOR_ACCENT, Tip = "Upgrades" },
        { Id = "Quests", Icon = "📋", Color = COLOR_GOLD, Tip = "Quests" },
        { Id = "Pets", Icon = "🐾", Color = Color3.fromRGB(255, 150, 40), Tip = "Pets" },
        { Id = "Daily", Icon = "🎁", Color = COLOR_PURPLE, Tip = "Daily Rewards" },
        { Id = "Rebirth", Icon = "🔮", Color = Color3.fromRGB(230, 80, 220), Tip = "Rebirth" },
        { Id = "Teleport", Icon = "🗺️", Color = Color3.fromRGB(50, 220, 220), Tip = "Teleport" }
    }
    
    for _, btnData in ipairs(buttons) do
        local b = Instance.new("TextButton")
        b.Name = btnData.Id .. "Btn"
        b.Size = UDim2.new(0, 52, 0, 44)
        b.BackgroundColor3 = COLOR_BG
        roundCorner(b, 10)
        addStroke(b, btnData.Color, 2)
        
        b.Text = btnData.Icon
        b.TextSize = 22
        b.TextColor3 = btnData.Color
        b.Parent = sideFrame
        
        b.MouseButton1Click:Connect(function()
            SoundManager.Play("ButtonClick")
            self:ToggleModal(btnData.Id)
        end)
    end
end

function UIController:BuildModals(parent)
    local modalContainer = Instance.new("Frame")
    modalContainer.Name = "ModalContainer"
    modalContainer.Size = UDim2.new(1, 0, 1, 0)
    modalContainer.BackgroundTransparency = 1
    modalContainer.Parent = parent
    self.ModalContainer = modalContainer
    
    self:CreateShopModal(modalContainer)
    self:CreateUpgradeModal(modalContainer)
    self:CreateQuestModal(modalContainer)
    self:CreatePetModal(modalContainer)
    self:CreateDailyModal(modalContainer)
    self:CreateRebirthModal(modalContainer)
    self:CreateTeleportModal(modalContainer)
end

local function makeBaseModal(parent, titleText, sizeX, sizeY)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(0, sizeX or 560, 0, sizeY or 440)
    f.Position = UDim2.new(0.5, -(sizeX or 560)/2, 0.5, -(sizeY or 440)/2)
    f.BackgroundColor3 = COLOR_BG
    f.Visible = false
    roundCorner(f, 16)
    addStroke(f, Color3.fromRGB(70, 85, 110), 2.5)
    f.Parent = parent
    
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -60, 0, 42)
    title.Position = UDim2.new(0, 18, 0, 8)
    title.BackgroundTransparency = 1
    title.Text = titleText
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Font = Enum.Font.FredokaOne
    title.TextScaled = true
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = f
    
    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 32, 0, 32)
    closeBtn.Position = UDim2.new(1, -44, 0, 12)
    closeBtn.BackgroundColor3 = COLOR_RED
    roundCorner(closeBtn, 8)
    closeBtn.Text = "✕"
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.Font = Enum.Font.FredokaOne
    closeBtn.TextSize = 18
    closeBtn.Parent = f
    
    return f, closeBtn
end

function UIController:CreateShopModal(parent)
    local m, close = makeBaseModal(parent, "🛒 EQUIPMENT SHOP", 620, 480)
    modals.Shop = m
    close.MouseButton1Click:Connect(function() self:CloseModal() end)
    
    local tabTools = Instance.new("TextButton")
    tabTools.Size = UDim2.new(0, 140, 0, 34)
    tabTools.Position = UDim2.new(0, 20, 0, 52)
    tabTools.BackgroundColor3 = COLOR_BLUE
    roundCorner(tabTools, 6)
    tabTools.Text = "🛠️ TOOLS"
    tabTools.TextColor3 = Color3.fromRGB(255, 255, 255)
    tabTools.Font = Enum.Font.FredokaOne
    tabTools.TextSize = 16
    tabTools.Parent = m
    
    local tabBags = Instance.new("TextButton")
    tabBags.Size = UDim2.new(0, 140, 0, 34)
    tabBags.Position = UDim2.new(0, 170, 0, 52)
    tabBags.BackgroundColor3 = COLOR_CARD
    roundCorner(tabBags, 6)
    tabBags.Text = "🎒 BACKPACKS"
    tabBags.TextColor3 = Color3.fromRGB(200, 200, 200)
    tabBags.Font = Enum.Font.FredokaOne
    tabBags.TextSize = 16
    tabBags.Parent = m
    
    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, -40, 1, -104)
    scroll.Position = UDim2.new(0, 20, 0, 94)
    scroll.BackgroundTransparency = 1
    scroll.ScrollBarThickness = 6
    scroll.CanvasSize = UDim2.new(0, 0, 0, 680)
    scroll.Parent = m
    
    local uiGrid = Instance.new("UIGridLayout")
    uiGrid.CellSize = UDim2.new(0, 175, 0, 160)
    uiGrid.CellPadding = UDim2.new(0, 14, 0, 14)
    uiGrid.Parent = scroll
    
    local currentTab = "Tools"
    
    local function populate()
        clearCards(scroll)
        local data = self.DataController:GetData()
        if not data then return end
        
        if currentTab == "Tools" then
            for id = 1, #GameConfig.Tools do
                local cfg = GameConfig.Tools[id]
                local isOwned = (data.OwnedTools and data.OwnedTools[tostring(id)]) == true
                local isEquipped = (data.EquippedTool == id)
                
                local card = Instance.new("Frame")
                card.BackgroundColor3 = COLOR_CARD
                roundCorner(card, 10)
                addStroke(card, isEquipped and COLOR_ACCENT or (isOwned and COLOR_BLUE or Color3.fromRGB(60, 70, 85)), isEquipped and 2 or 1)
                
                local name = Instance.new("TextLabel")
                name.Size = UDim2.new(1, -10, 0, 26)
                name.Position = UDim2.new(0, 5, 0, 6)
                name.BackgroundTransparency = 1
                name.Text = cfg.Name
                name.TextColor3 = Color3.fromRGB(255, 255, 255)
                name.Font = Enum.Font.FredokaOne
                name.TextScaled = true
                name.Parent = card
                
                local stats = Instance.new("TextLabel")
                stats.Size = UDim2.new(1, -10, 0, 48)
                stats.Position = UDim2.new(0, 5, 0, 36)
                stats.BackgroundTransparency = 1
                stats.Text = "Power: " .. tostring(cfg.Power) .. "\nCooldown: " .. tostring(cfg.Cooldown) .. "s\nRange: " .. tostring(cfg.Range)
                stats.TextColor3 = Color3.fromRGB(180, 200, 220)
                stats.Font = Enum.Font.GothamMedium
                stats.TextSize = 13
                stats.Parent = card
                
                local actBtn = Instance.new("TextButton")
                actBtn.Size = UDim2.new(1, -16, 0, 34)
                actBtn.Position = UDim2.new(0, 8, 1, -42)
                roundCorner(actBtn, 6)
                actBtn.Font = Enum.Font.FredokaOne
                actBtn.TextScaled = true
                
                if isEquipped then
                    actBtn.BackgroundColor3 = Color3.fromRGB(60, 70, 80)
                    actBtn.Text = "EQUIPPED"
                    actBtn.TextColor3 = COLOR_ACCENT
                elseif isOwned then
                    actBtn.BackgroundColor3 = COLOR_BLUE
                    actBtn.Text = "EQUIP"
                    actBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                    actBtn.MouseButton1Click:Connect(function()
                        SoundManager.Play("ButtonClick")
                        remotes.EquipToolRequest:FireServer(id)
                    end)
                else
                    actBtn.BackgroundColor3 = COLOR_GOLD
                    actBtn.Text = "BUY " .. FormatNumber.Format(cfg.Cost)
                    actBtn.TextColor3 = Color3.fromRGB(20, 20, 20)
                    actBtn.MouseButton1Click:Connect(function()
                        SoundManager.Play("ButtonClick")
                        remotes.BuyToolRequest:FireServer(id)
                    end)
                end
                actBtn.Parent = card
                card.Parent = scroll
            end
        else
            for id = 1, #GameConfig.Backpacks do
                local cfg = GameConfig.Backpacks[id]
                local isOwned = (data.OwnedBackpacks and data.OwnedBackpacks[tostring(id)]) == true
                local isEquipped = (data.EquippedBackpack == id)
                
                local card = Instance.new("Frame")
                card.BackgroundColor3 = COLOR_CARD
                roundCorner(card, 10)
                addStroke(card, isEquipped and COLOR_ACCENT or (isOwned and COLOR_BLUE or Color3.fromRGB(60, 70, 85)), isEquipped and 2 or 1)
                
                local name = Instance.new("TextLabel")
                name.Size = UDim2.new(1, -10, 0, 26)
                name.Position = UDim2.new(0, 5, 0, 6)
                name.BackgroundTransparency = 1
                name.Text = cfg.Name
                name.TextColor3 = Color3.fromRGB(255, 255, 255)
                name.Font = Enum.Font.FredokaOne
                name.TextScaled = true
                name.Parent = card
                
                local stats = Instance.new("TextLabel")
                stats.Size = UDim2.new(1, -10, 0, 48)
                stats.Position = UDim2.new(0, 5, 0, 36)
                stats.BackgroundTransparency = 1
                stats.Text = "Capacity: " .. FormatNumber.Format(cfg.Capacity) .. "\nGrass Storage"
                stats.TextColor3 = Color3.fromRGB(180, 200, 220)
                stats.Font = Enum.Font.GothamMedium
                stats.TextSize = 14
                stats.Parent = card
                
                local actBtn = Instance.new("TextButton")
                actBtn.Size = UDim2.new(1, -16, 0, 34)
                actBtn.Position = UDim2.new(0, 8, 1, -42)
                roundCorner(actBtn, 6)
                actBtn.Font = Enum.Font.FredokaOne
                actBtn.TextScaled = true
                
                if isEquipped then
                    actBtn.BackgroundColor3 = Color3.fromRGB(60, 70, 80)
                    actBtn.Text = "EQUIPPED"
                    actBtn.TextColor3 = COLOR_ACCENT
                elseif isOwned then
                    actBtn.BackgroundColor3 = COLOR_BLUE
                    actBtn.Text = "EQUIP"
                    actBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                    actBtn.MouseButton1Click:Connect(function()
                        SoundManager.Play("ButtonClick")
                        remotes.EquipBackpackRequest:FireServer(id)
                    end)
                else
                    actBtn.BackgroundColor3 = COLOR_GOLD
                    actBtn.Text = "BUY " .. FormatNumber.Format(cfg.Cost)
                    actBtn.TextColor3 = Color3.fromRGB(20, 20, 20)
                    actBtn.MouseButton1Click:Connect(function()
                        SoundManager.Play("ButtonClick")
                        remotes.BuyBackpackRequest:FireServer(id)
                    end)
                end
                actBtn.Parent = card
                card.Parent = scroll
            end
        end
    end
    
    tabTools.MouseButton1Click:Connect(function()
        currentTab = "Tools"
        tabTools.BackgroundColor3 = COLOR_BLUE
        tabBags.BackgroundColor3 = COLOR_CARD
        populate()
    end)
    tabBags.MouseButton1Click:Connect(function()
        currentTab = "Backpacks"
        tabBags.BackgroundColor3 = COLOR_BLUE
        tabTools.BackgroundColor3 = COLOR_CARD
        populate()
    end)
    
    refreshFunctions.Shop = populate
end

function UIController:CreateUpgradeModal(parent)
    local m, close = makeBaseModal(parent, "⚡ CHARACTER UPGRADES", 580, 460)
    modals.Upgrades = m
    close.MouseButton1Click:Connect(function() self:CloseModal() end)
    
    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, -40, 1, -70)
    scroll.Position = UDim2.new(0, 20, 0, 56)
    scroll.BackgroundTransparency = 1
    scroll.ScrollBarThickness = 6
    scroll.CanvasSize = UDim2.new(0, 0, 0, 480)
    scroll.Parent = m
    
    local list = Instance.new("UIListLayout")
    list.Padding = UDim.new(0, 10)
    list.Parent = scroll
    
    local function populate()
        clearCards(scroll)
        local data = self.DataController:GetData()
        if not data then return end
        
        for upKey, upCfg in pairs(GameConfig.Upgrades) do
            local currentLvl = (data.Upgrades and data.Upgrades[upKey]) or 0
            local isMax = currentLvl >= upCfg.MaxLevel
            local cost = math.floor(upCfg.BaseCost * (upCfg.CostMultiplier ^ currentLvl))
            
            local row = Instance.new("Frame")
            row.Size = UDim2.new(1, -10, 0, 80)
            row.BackgroundColor3 = COLOR_CARD
            roundCorner(row, 10)
            addStroke(row, Color3.fromRGB(60, 70, 85), 1.5)
            
            local name = Instance.new("TextLabel")
            name.Size = UDim2.new(0.5, 0, 0, 28)
            name.Position = UDim2.new(0, 14, 0, 10)
            name.BackgroundTransparency = 1
            name.Text = upCfg.Name .. " (Lv. " .. tostring(currentLvl) .. "/" .. tostring(upCfg.MaxLevel) .. ")"
            name.TextColor3 = Color3.fromRGB(255, 255, 255)
            name.Font = Enum.Font.FredokaOne
            name.TextScaled = true
            name.TextXAlignment = Enum.TextXAlignment.Left
            name.Parent = row
            
            local desc = Instance.new("TextLabel")
            desc.Size = UDim2.new(0.55, 0, 0, 24)
            desc.Position = UDim2.new(0, 14, 0, 42)
            desc.BackgroundTransparency = 1
            desc.Text = "+" .. tostring(upCfg.Increment) .. upCfg.Unit .. " per level"
            desc.TextColor3 = COLOR_ACCENT
            desc.Font = Enum.Font.GothamMedium
            desc.TextSize = 14
            desc.TextXAlignment = Enum.TextXAlignment.Left
            desc.Parent = row
            
            local buyBtn = Instance.new("TextButton")
            buyBtn.Size = UDim2.new(0, 140, 0, 44)
            buyBtn.Position = UDim2.new(1, -154, 0.5, -22)
            roundCorner(buyBtn, 8)
            buyBtn.Font = Enum.Font.FredokaOne
            buyBtn.TextScaled = true
            
            if isMax then
                buyBtn.BackgroundColor3 = Color3.fromRGB(60, 70, 80)
                buyBtn.Text = "MAX LEVEL"
                buyBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
            else
                buyBtn.BackgroundColor3 = (data.Coins >= cost) and COLOR_ACCENT or Color3.fromRGB(80, 80, 90)
                buyBtn.Text = "UPGRADE\n" .. FormatNumber.Format(cost) .. " Coins"
                buyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                buyBtn.MouseButton1Click:Connect(function()
                    SoundManager.Play("ButtonClick")
                    remotes.BuyUpgradeRequest:FireServer(upKey)
                end)
            end
            buyBtn.Parent = row
            row.Parent = scroll
        end
    end
    
    refreshFunctions.Upgrades = populate
end

function UIController:CreateQuestModal(parent)
    local m, close = makeBaseModal(parent, "📋 DAILY QUESTS & CONTRACTS", 580, 460)
    modals.Quests = m
    close.MouseButton1Click:Connect(function() self:CloseModal() end)
    
    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, -40, 1, -70)
    scroll.Position = UDim2.new(0, 20, 0, 56)
    scroll.BackgroundTransparency = 1
    scroll.ScrollBarThickness = 6
    scroll.CanvasSize = UDim2.new(0, 0, 0, 560)
    scroll.Parent = m
    
    local list = Instance.new("UIListLayout")
    list.Padding = UDim.new(0, 10)
    list.Parent = scroll
    
    local function populate()
        clearCards(scroll)
        local data = self.DataController:GetData()
        if not data then return end
        
        for qId = 1, #GameConfig.Quests do
            local qCfg = GameConfig.Quests[qId]
            local sId = tostring(qId)
            local qState = data.Quests and data.Quests[sId] or { Progress = 0, Completed = false, Claimed = false }
            
            local row = Instance.new("Frame")
            row.Size = UDim2.new(1, -10, 0, 76)
            row.BackgroundColor3 = COLOR_CARD
            roundCorner(row, 10)
            addStroke(row, qState.Completed and COLOR_GOLD or Color3.fromRGB(60, 70, 85), 1.5)
            
            local title = Instance.new("TextLabel")
            title.Size = UDim2.new(0.6, 0, 0, 24)
            title.Position = UDim2.new(0, 14, 0, 8)
            title.BackgroundTransparency = 1
            title.Text = qCfg.Title .. " - " .. qCfg.Description
            title.TextColor3 = Color3.fromRGB(255, 255, 255)
            title.Font = Enum.Font.FredokaOne
            title.TextScaled = true
            title.TextXAlignment = Enum.TextXAlignment.Left
            title.Parent = row
            
            local prog = Instance.new("TextLabel")
            prog.Size = UDim2.new(0.6, 0, 0, 20)
            prog.Position = UDim2.new(0, 14, 0, 36)
            prog.BackgroundTransparency = 1
            prog.Text = "Progress: " .. tostring(math.min(qState.Progress or 0, qCfg.Target)) .. " / " .. tostring(qCfg.Target) .. " • Reward: " .. tostring(qCfg.RewardCoins) .. " Coins"
            prog.TextColor3 = COLOR_GOLD
            prog.Font = Enum.Font.GothamBold
            prog.TextSize = 13
            prog.TextXAlignment = Enum.TextXAlignment.Left
            prog.Parent = row
            
            local claimBtn = Instance.new("TextButton")
            claimBtn.Size = UDim2.new(0, 130, 0, 42)
            claimBtn.Position = UDim2.new(1, -144, 0.5, -21)
            roundCorner(claimBtn, 8)
            claimBtn.Font = Enum.Font.FredokaOne
            claimBtn.TextScaled = true
            
            if qState.Claimed then
                claimBtn.BackgroundColor3 = Color3.fromRGB(50, 60, 70)
                claimBtn.Text = "CLAIMED ✓"
                claimBtn.TextColor3 = Color3.fromRGB(150, 150, 150)
            elseif qState.Completed then
                claimBtn.BackgroundColor3 = COLOR_ACCENT
                claimBtn.Text = "CLAIM REWARD"
                claimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                claimBtn.MouseButton1Click:Connect(function()
                    SoundManager.Play("ButtonClick")
                    remotes.ClaimQuestRequest:FireServer(qId)
                end)
            else
                claimBtn.BackgroundColor3 = Color3.fromRGB(60, 65, 75)
                claimBtn.Text = "IN PROGRESS"
                claimBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
            end
            claimBtn.Parent = row
            row.Parent = scroll
        end
    end
    refreshFunctions.Quests = populate
end

function UIController:CreatePetModal(parent)
    local m, close = makeBaseModal(parent, "🐾 PET COLLECTION & EGGS", 600, 460)
    modals.Pets = m
    close.MouseButton1Click:Connect(function() self:CloseModal() end)
    
    local hatchFrame = Instance.new("Frame")
    hatchFrame.Size = UDim2.new(1, -40, 0, 70)
    hatchFrame.Position = UDim2.new(0, 20, 0, 52)
    hatchFrame.BackgroundColor3 = COLOR_CARD
    roundCorner(hatchFrame, 10)
    addStroke(hatchFrame, COLOR_GOLD, 2)
    hatchFrame.Parent = m
    
    local hTitle = Instance.new("TextLabel")
    hTitle.Size = UDim2.new(0.65, 0, 0, 30)
    hTitle.Position = UDim2.new(0, 14, 0, 8)
    hTitle.BackgroundTransparency = 1
    hTitle.Text = "🥚 Starter Pet Egg"
    hTitle.TextColor3 = COLOR_GOLD
    hTitle.Font = Enum.Font.FredokaOne
    hTitle.TextScaled = true
    hTitle.TextXAlignment = Enum.TextXAlignment.Left
    hTitle.Parent = hatchFrame
    
    local hOdds = Instance.new("TextLabel")
    hOdds.Size = UDim2.new(0.65, 0, 0, 22)
    hOdds.Position = UDim2.new(0, 14, 0, 38)
    hOdds.BackgroundTransparency = 1
    hOdds.Text = "Rabbit (50%) • Cat (30%) • Bee (14%) • Dragon (5%) • Deer (1%)"
    hOdds.TextColor3 = Color3.fromRGB(180, 190, 205)
    hOdds.Font = Enum.Font.GothamMedium
    hOdds.TextSize = 12
    hOdds.TextXAlignment = Enum.TextXAlignment.Left
    hOdds.Parent = hatchFrame
    
    local hatchBtn = Instance.new("TextButton")
    hatchBtn.Size = UDim2.new(0, 140, 0, 46)
    hatchBtn.Position = UDim2.new(1, -154, 0.5, -23)
    hatchBtn.BackgroundColor3 = COLOR_GOLD
    roundCorner(hatchBtn, 8)
    hatchBtn.Text = "HATCH\n1,000 Coins"
    hatchBtn.TextColor3 = Color3.fromRGB(20, 20, 20)
    hatchBtn.Font = Enum.Font.FredokaOne
    hatchBtn.TextScaled = true
    hatchBtn.Parent = hatchFrame
    hatchBtn.MouseButton1Click:Connect(function()
        SoundManager.Play("ButtonClick")
        remotes.HatchEggRequest:FireServer()
    end)
    
    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, -40, 1, -145)
    scroll.Position = UDim2.new(0, 20, 0, 132)
    scroll.BackgroundTransparency = 1
    scroll.ScrollBarThickness = 6
    scroll.CanvasSize = UDim2.new(0, 0, 0, 400)
    scroll.Parent = m
    
    local grid = Instance.new("UIGridLayout")
    grid.CellSize = UDim2.new(0, 168, 0, 140)
    grid.CellPadding = UDim2.new(0, 14, 0, 14)
    grid.Parent = scroll
    
    local function populate()
        clearCards(scroll)
        local data = self.DataController:GetData()
        if not data then return end
        
        local pets = data.Pets or {}
        local equipped = data.EquippedPets or {}
        
        if #pets == 0 then
            local empty = Instance.new("TextLabel")
            empty.Size = UDim2.new(1, 0, 0, 60)
            empty.BackgroundTransparency = 1
            empty.Text = "No pets owned yet! Hatch your first egg above."
            empty.TextColor3 = Color3.fromRGB(160, 170, 185)
            empty.Font = Enum.Font.FredokaOne
            empty.TextSize = 16
            empty.Parent = scroll
            return
        end
        
        for _, pet in ipairs(pets) do
            local cfg = GameConfig.Pets[pet.Id]
            if cfg then
                local isEq = false
                for _, eqId in ipairs(equipped) do
                    if eqId == pet.UniqueId then
                        isEq = true
                        break
                    end
                end
                
                local card = Instance.new("Frame")
                card.BackgroundColor3 = COLOR_CARD
                roundCorner(card, 10)
                addStroke(card, isEq and COLOR_ACCENT or Color3.fromRGB(60, 70, 85), isEq and 2 or 1)
                
                local name = Instance.new("TextLabel")
                name.Size = UDim2.new(1, -10, 0, 24)
                name.Position = UDim2.new(0, 5, 0, 6)
                name.BackgroundTransparency = 1
                name.Text = cfg.Name
                name.TextColor3 = Color3.fromRGB(255, 255, 255)
                name.Font = Enum.Font.FredokaOne
                name.TextScaled = true
                name.Parent = card
                
                local bonus = Instance.new("TextLabel")
                bonus.Size = UDim2.new(1, -10, 0, 38)
                bonus.Position = UDim2.new(0, 5, 0, 32)
                bonus.BackgroundTransparency = 1
                bonus.Text = "+" .. tostring(math.floor(cfg.CoinBonus * 100)) .. "% Coins\n+" .. tostring(math.floor(cfg.SpeedBonus * 100)) .. "% Speed"
                bonus.TextColor3 = COLOR_ACCENT
                bonus.Font = Enum.Font.GothamBold
                bonus.TextSize = 13
                bonus.Parent = card
                
                local eqBtn = Instance.new("TextButton")
                eqBtn.Size = UDim2.new(1, -16, 0, 32)
                eqBtn.Position = UDim2.new(0, 8, 1, -40)
                roundCorner(eqBtn, 6)
                eqBtn.Font = Enum.Font.FredokaOne
                eqBtn.TextScaled = true
                
                if isEq then
                    eqBtn.BackgroundColor3 = COLOR_RED
                    eqBtn.Text = "UNEQUIP"
                    eqBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                    eqBtn.MouseButton1Click:Connect(function()
                        SoundManager.Play("ButtonClick")
                        remotes.UnequipPetRequest:FireServer(pet.UniqueId)
                    end)
                else
                    eqBtn.BackgroundColor3 = COLOR_BLUE
                    eqBtn.Text = "EQUIP"
                    eqBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                    eqBtn.MouseButton1Click:Connect(function()
                        SoundManager.Play("ButtonClick")
                        remotes.EquipPetRequest:FireServer(pet.UniqueId)
                    end)
                end
                eqBtn.Parent = card
                card.Parent = scroll
            end
        end
    end
    refreshFunctions.Pets = populate
end

function UIController:CreateDailyModal(parent)
    local m, close = makeBaseModal(parent, "🎁 7-DAY LOGIN REWARDS", 580, 420)
    modals.Daily = m
    close.MouseButton1Click:Connect(function() self:CloseModal() end)
    
    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, -40, 0, 240)
    scroll.Position = UDim2.new(0, 20, 0, 60)
    scroll.BackgroundTransparency = 1
    scroll.ScrollBarThickness = 6
    scroll.CanvasSize = UDim2.new(0, 720, 0, 0)
    scroll.Parent = m
    
    local list = Instance.new("UIListLayout")
    list.FillDirection = Enum.FillDirection.Horizontal
    list.Padding = UDim.new(0, 10)
    list.Parent = scroll
    
    local claimBtn = Instance.new("TextButton")
    claimBtn.Size = UDim2.new(0, 240, 0, 50)
    claimBtn.Position = UDim2.new(0.5, -120, 1, -70)
    claimBtn.BackgroundColor3 = COLOR_ACCENT
    roundCorner(claimBtn, 10)
    claimBtn.Text = "CLAIM REWARD"
    claimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    claimBtn.Font = Enum.Font.FredokaOne
    claimBtn.TextScaled = true
    claimBtn.Parent = m
    claimBtn.MouseButton1Click:Connect(function()
        SoundManager.Play("ButtonClick")
        remotes.ClaimDailyRewardRequest:FireServer()
    end)
    
    local function populate()
        clearCards(scroll)
        local data = self.DataController:GetData()
        if not data then return end
        
        local streak = (data.DailyRewards and data.DailyRewards.Streak) or 0
        
        for day = 1, 7 do
            local rCfg = GameConfig.DailyRewards[day]
            local card = Instance.new("Frame")
            card.Size = UDim2.new(0, 92, 0, 200)
            card.BackgroundColor3 = COLOR_CARD
            roundCorner(card, 8)
            addStroke(card, (day == streak + 1) and COLOR_GOLD or Color3.fromRGB(60, 70, 85), (day == streak + 1) and 2 or 1)
            
            local dLbl = Instance.new("TextLabel")
            dLbl.Size = UDim2.new(1, 0, 0, 28)
            dLbl.BackgroundTransparency = 1
            dLbl.Text = "DAY " .. tostring(day)
            dLbl.TextColor3 = (day == streak + 1) and COLOR_GOLD or Color3.fromRGB(255, 255, 255)
            dLbl.Font = Enum.Font.FredokaOne
            dLbl.TextScaled = true
            dLbl.Parent = card
            
            local icon = Instance.new("TextLabel")
            icon.Size = UDim2.new(1, 0, 0, 60)
            icon.Position = UDim2.new(0, 0, 0, 35)
            icon.BackgroundTransparency = 1
            icon.Text = (day == 7) and "🐰" or "💰"
            icon.TextSize = 36
            icon.Parent = card
            
            local rew = Instance.new("TextLabel")
            rew.Size = UDim2.new(1, -6, 0, 48)
            rew.Position = UDim2.new(0, 3, 0, 100)
            rew.BackgroundTransparency = 1
            rew.Text = (day == 7) and ("+" .. FormatNumber.Format(rCfg.Coins) .. "\n+Pet!") or ("+" .. FormatNumber.Format(rCfg.Coins))
            rew.TextColor3 = COLOR_ACCENT
            rew.Font = Enum.Font.FredokaOne
            rew.TextScaled = true
            rew.Parent = card
            
            card.Parent = scroll
        end
    end
    refreshFunctions.Daily = populate
end

function UIController:CreateRebirthModal(parent)
    local m, close = makeBaseModal(parent, "🔮 REBIRTH SHRINE", 540, 420)
    modals.Rebirth = m
    close.MouseButton1Click:Connect(function() self:CloseModal() end)
    
    local desc = Instance.new("TextLabel")
    desc.Size = UDim2.new(1, -40, 0, 60)
    desc.Position = UDim2.new(0, 20, 0, 56)
    desc.BackgroundTransparency = 1
    desc.Text = "Sacrifice your coins and tools to achieve eternal prestige!\nEach Rebirth grants a permanent +100% Coin Multiplier."
    desc.TextColor3 = Color3.fromRGB(220, 210, 240)
    desc.Font = Enum.Font.FredokaOne
    desc.TextScaled = true
    desc.Parent = m
    
    local infoCard = Instance.new("Frame")
    infoCard.Size = UDim2.new(1, -40, 0, 150)
    infoCard.Position = UDim2.new(0, 20, 0, 126)
    infoCard.BackgroundColor3 = COLOR_CARD
    roundCorner(infoCard, 10)
    addStroke(infoCard, COLOR_PURPLE, 2)
    infoCard.Parent = m
    
    local statLbl = Instance.new("TextLabel")
    statLbl.Name = "Stats"
    statLbl.Size = UDim2.new(1, -20, 1, -20)
    statLbl.Position = UDim2.new(0, 10, 0, 10)
    statLbl.BackgroundTransparency = 1
    statLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    statLbl.Font = Enum.Font.FredokaOne
    statLbl.TextScaled = true
    statLbl.Parent = infoCard
    
    local rebBtn = Instance.new("TextButton")
    rebBtn.Size = UDim2.new(0, 260, 0, 52)
    rebBtn.Position = UDim2.new(0.5, -130, 1, -72)
    rebBtn.BackgroundColor3 = COLOR_PURPLE
    roundCorner(rebBtn, 10)
    rebBtn.Text = "REBIRTH NOW"
    rebBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    rebBtn.Font = Enum.Font.FredokaOne
    rebBtn.TextScaled = true
    rebBtn.Parent = m
    rebBtn.MouseButton1Click:Connect(function()
        SoundManager.Play("ButtonClick")
        remotes.RebirthRequest:FireServer()
    end)
    
    local function populate()
        local data = self.DataController:GetData()
        if not data then return end
        local r = data.Rebirths or 0
        local cost = math.floor(GameConfig.Rebirth.BaseCost * (GameConfig.Rebirth.CostMultiplier ^ r))
        
        statLbl.Text = string.format("Current Rebirth: %d\nCurrent Coin Multiplier: %dx\n\nNext Rebirth Cost: %s Coins\nNext Multiplier: %dx", r, 1 + r, FormatNumber.Format(cost), 2 + r)
        
        if data.Coins >= cost then
            rebBtn.BackgroundColor3 = COLOR_PURPLE
            rebBtn.Text = "REBIRTH NOW"
        else
            rebBtn.BackgroundColor3 = Color3.fromRGB(70, 60, 80)
            rebBtn.Text = "NEED " .. FormatNumber.Format(cost) .. " COINS"
        end
    end
    refreshFunctions.Rebirth = populate
end

function UIController:CreateTeleportModal(parent)
    local m, close = makeBaseModal(parent, "🗺️ FAST TRAVEL / TELEPORT", 560, 420)
    modals.Teleport = m
    close.MouseButton1Click:Connect(function() self:CloseModal() end)
    
    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, -40, 1, -70)
    scroll.Position = UDim2.new(0, 20, 0, 56)
    scroll.BackgroundTransparency = 1
    scroll.ScrollBarThickness = 6
    scroll.CanvasSize = UDim2.new(0, 0, 0, 460)
    scroll.Parent = m
    
    local list = Instance.new("UIListLayout")
    list.Padding = UDim.new(0, 8)
    list.Parent = scroll
    
    local function populate()
        clearCards(scroll)
        local data = self.DataController:GetData()
        if not data then return end
        
        local hubBtn = Instance.new("TextButton")
        hubBtn.Size = UDim2.new(1, -10, 0, 52)
        hubBtn.BackgroundColor3 = COLOR_CARD
        roundCorner(hubBtn, 8)
        addStroke(hubBtn, Color3.fromRGB(60, 70, 85), 1.5)
        hubBtn.Text = "🏠 CENTRAL HUB PLAZA"
        hubBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        hubBtn.Font = Enum.Font.FredokaOne
        hubBtn.TextSize = 16
        hubBtn.Parent = scroll
        hubBtn.MouseButton1Click:Connect(function()
            SoundManager.Play("ButtonClick")
            local char = player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                char.HumanoidRootPart.CFrame = CFrame.new(0, 4, -28)
            end
            self:CloseModal()
        end)
        
        for zId = 1, #GameConfig.Zones do
            local zCfg = GameConfig.Zones[zId]
            local isUnlocked = (data.UnlockedZones and (data.UnlockedZones[tostring(zId)] or data.UnlockedZones[zId])) == true
            
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, -10, 0, 52)
            btn.BackgroundColor3 = isUnlocked and COLOR_CARD or Color3.fromRGB(30, 32, 40)
            roundCorner(btn, 8)
            addStroke(btn, isUnlocked and zCfg.ThemeColor or Color3.fromRGB(50, 55, 65), 1.5)
            
            btn.Text = isUnlocked and (zCfg.Name .. " (Teleport)") or (zCfg.Name .. " 🔒 (Locked - " .. tostring(zCfg.Cost) .. "c)")
            btn.TextColor3 = isUnlocked and zCfg.ThemeColor or Color3.fromRGB(150, 150, 150)
            btn.Font = Enum.Font.FredokaOne
            btn.TextSize = 16
            btn.Parent = scroll
            
            btn.MouseButton1Click:Connect(function()
                SoundManager.Play("ButtonClick")
                if isUnlocked then
                    local char = player.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        char.HumanoidRootPart.CFrame = CFrame.new(zCfg.CenterPosition + Vector3.new(0, 4, 0))
                    end
                    self:CloseModal()
                else
                    remotes.UnlockZoneRequest:FireServer(zId)
                end
            end)
        end
    end
    refreshFunctions.Teleport = populate
end

function UIController:ToggleModal(modalName)
    if activeModal == modalName then
        self:CloseModal()
    else
        self:OpenModal(modalName)
    end
end

function UIController:OpenModal(modalName)
    self:CloseModal()
    local m = modals[modalName]
    if m then
        m.Visible = true
        activeModal = modalName
        local refresh = refreshFunctions[modalName]
        if refresh then refresh() end
    end
end

function UIController:CloseModal()
    if activeModal and modals[activeModal] then
        modals[activeModal].Visible = false
    end
    activeModal = nil
end

function UIController:RefreshActiveModal(data)
    if activeModal and refreshFunctions[activeModal] then
        refreshFunctions[activeModal]()
    end
end

function UIController:UpdateHUD(data)
    if not data then return end
    
    if hudElements.Coins then
        hudElements.Coins.Text = FormatNumber.FormatWithCommas(data.Coins or 0)
    end
    if hudElements.Grass then
        hudElements.Grass.Text = FormatNumber.Format(data.Grass or 0)
    end
    if hudElements.Rebirths then
        hudElements.Rebirths.Text = "Rebirth " .. tostring(data.Rebirths or 0)
    end
    
    local maxCap = self.DataController:GetMaxCapacity()
    local currentGrass = data.Grass or 0
    local pct = math.clamp(currentGrass / math.max(maxCap, 1), 0, 1)
    
    if hudElements.CapacityFill then
        hudElements.CapacityFill.Size = UDim2.new(pct, 0, 1, 0)
        hudElements.CapacityFill.BackgroundColor3 = (pct >= 0.9) and COLOR_RED or COLOR_ACCENT
    end
    
    if hudElements.CapacityText then
        hudElements.CapacityText.Text = string.format("🎒 %s / %s Grass", FormatNumber.Format(currentGrass), FormatNumber.Format(maxCap))
    end
    
    local toolCfg = GameConfig.Tools[data.EquippedTool or 1]
    if hudElements.ToolLabel and toolCfg then
        hudElements.ToolLabel.Text = "Equipped: " .. toolCfg.Name
    end
end

function UIController:BuildToastContainer(parent)
    local toast = Instance.new("Frame")
    toast.Name = "Toast"
    toast.Size = UDim2.new(0, 360, 0, 48)
    toast.Position = UDim2.new(0.5, -180, 0, -60)
    toast.BackgroundColor3 = COLOR_BG
    toast.Visible = false
    roundCorner(toast, 12)
    addStroke(toast, COLOR_ACCENT, 2)
    toast.Parent = parent
    
    local lbl = Instance.new("TextLabel")
    lbl.Name = "Text"
    lbl.Size = UDim2.new(1, -20, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.FredokaOne
    lbl.TextScaled = true
    lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    lbl.Parent = toast
    self.ToastFrame = toast
    self.ToastLabel = lbl
end

function UIController:ShowToast(text, color)
    if not self.ToastFrame then return end
    self.ToastLabel.Text = text
    self.ToastLabel.TextColor3 = color or Color3.fromRGB(255, 255, 255)
    self.ToastFrame.Visible = true
    self.ToastFrame.Position = UDim2.new(0.5, -180, 0, -60)
    
    local slideDown = TweenService:Create(self.ToastFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, -180, 0, 78)
    })
    slideDown:Play()
    
    task.delay(2.2, function()
        if self.ToastFrame and self.ToastFrame.Visible then
            local slideUp = TweenService:Create(self.ToastFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Position = UDim2.new(0.5, -180, 0, -60)
            })
            slideUp:Play()
            slideUp.Completed:Connect(function()
                self.ToastFrame.Visible = false
            end)
        end
    end)
end

function UIController:SetupKioskDetection()
    task.spawn(function()
        local hub = Workspace:WaitForChild("Map"):WaitForChild("Hub")
        while true do
            task.wait(0.5)
            if player and player.Character then
                local hrp = player.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    for _, model in ipairs(hub:GetChildren()) do
                        local trig = model:FindFirstChild("Trigger")
                        if trig then
                            local tag = trig:GetAttribute("KioskTag")
                            local dist = (hrp.Position - trig.Position).Magnitude
                            if dist < 6 and tag then
                                if activeModal ~= tag then
                                    self:OpenModal(tag)
                                end
                            end
                        end
                    end
                end
            end
        end
    end)
end

return UIController
