local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GameConfig = require(ReplicatedStorage.Config.GameConfig)

local MapService = {}

local function createAnchoredPart(name, size, cframe, color, material, parent, canCollide)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.CFrame = cframe
    p.Color = color
    p.Material = material or Enum.Material.SmoothPlastic
    p.Anchored = true
    p.CanCollide = (canCollide ~= false)
    p.TopSurface = Enum.SurfaceType.Smooth
    p.BottomSurface = Enum.SurfaceType.Smooth
    p.Parent = parent
    return p
end

function MapService:BuildHub(hubModel)
    -- 1. Main Plaza Baseplate
    local plaza = createAnchoredPart("PlazaBase", Vector3.new(160, 3, 160), CFrame.new(0, 0, 0), Color3.fromRGB(175, 180, 185), Enum.Material.Cobblestone, hubModel, true)
    
    -- Curbs / Borders
    createAnchoredPart("CurbN", Vector3.new(164, 4, 4), CFrame.new(0, 1, -80), Color3.fromRGB(110, 115, 120), Enum.Material.Slate, hubModel, true)
    createAnchoredPart("CurbS", Vector3.new(164, 4, 4), CFrame.new(0, 1, 80), Color3.fromRGB(110, 115, 120), Enum.Material.Slate, hubModel, true)
    createAnchoredPart("CurbW", Vector3.new(4, 4, 160), CFrame.new(-80, 1, 0), Color3.fromRGB(110, 115, 120), Enum.Material.Slate, hubModel, true)
    createAnchoredPart("CurbE", Vector3.new(4, 4, 160), CFrame.new(80, 1, 0), Color3.fromRGB(110, 115, 120), Enum.Material.Slate, hubModel, true)

    -- 2. SpawnLocation
    local spawn = Instance.new("SpawnLocation")
    spawn.Name = "SpawnLocation"
    spawn.Size = Vector3.new(12, 1, 12)
    spawn.CFrame = CFrame.new(0, 1.6, -35)
    spawn.Color = Color3.fromRGB(240, 240, 245)
    spawn.Material = Enum.Material.Marble
    spawn.Anchored = true
    spawn.Neutral = true
    spawn.Duration = 0
    spawn.Parent = hubModel

    local spawnBb = Instance.new("BillboardGui")
    spawnBb.Size = UDim2.new(0, 260, 0, 60)
    spawnBb.StudsOffset = Vector3.new(0, 4, 0)
    spawnBb.AlwaysOnTop = true
    local spawnLbl = Instance.new("TextLabel")
    spawnLbl.Size = UDim2.new(1, 0, 1, 0)
    spawnLbl.BackgroundTransparency = 1
    spawnLbl.Text = "🌱 LAWN LEGENDS HUB 🌱\nEquip shears, cut grass & sell!"
    spawnLbl.TextColor3 = Color3.fromRGB(80, 255, 120)
    spawnLbl.TextStrokeTransparency = 0.2
    spawnLbl.Font = Enum.Font.FredokaOne
    spawnLbl.TextSize = 18
    spawnLbl.Parent = spawnBb
    spawnBb.Parent = spawn

    -- 3. SellStationPad
    local sellPad = createAnchoredPart("SellStationPad", Vector3.new(18, 1.2, 18), CFrame.new(0, 1.6, 0), Color3.fromRGB(40, 240, 130), Enum.Material.Neon, hubModel, true)
    local ring = createAnchoredPart("SellRing", Vector3.new(20, 0.4, 20), CFrame.new(0, 1.8, 0), Color3.fromRGB(255, 230, 80), Enum.Material.Neon, hubModel, false)
    
    local sellLight = Instance.new("PointLight")
    sellLight.Color = Color3.fromRGB(80, 255, 140)
    sellLight.Range = 25
    sellLight.Brightness = 3
    sellLight.Parent = sellPad

    local sellAtt = Instance.new("Attachment")
    sellAtt.Parent = sellPad
    local sellEmitter = Instance.new("ParticleEmitter")
    sellEmitter.Rate = 20
    sellEmitter.Speed = NumberRange.new(6, 12)
    sellEmitter.Lifetime = NumberRange.new(1, 2)
    sellEmitter.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2), NumberSequenceKeypoint.new(1, 0)})
    sellEmitter.Color = ColorSequence.new(Color3.fromRGB(255, 220, 50), Color3.fromRGB(50, 255, 120))
    sellEmitter.Parent = sellAtt

    local sellBb = Instance.new("BillboardGui")
    sellBb.Size = UDim2.new(0, 240, 0, 60)
    sellBb.StudsOffset = Vector3.new(0, 5, 0)
    sellBb.AlwaysOnTop = true
    local sellTxt = Instance.new("TextLabel")
    sellTxt.Size = UDim2.new(1, 0, 1, 0)
    sellTxt.BackgroundTransparency = 1
    sellTxt.Text = "💰 SELL STATION 💰\nStep Here to Convert Grass to Coins!"
    sellTxt.TextColor3 = Color3.fromRGB(255, 235, 60)
    sellTxt.TextStrokeTransparency = 0.2
    sellTxt.Font = Enum.Font.FredokaOne
    sellTxt.TextSize = 18
    sellTxt.Parent = sellBb
    sellBb.Parent = sellPad

    -- 4. Centerpiece Fountain
    local fBase = createAnchoredPart("FountainBase", Vector3.new(24, 2, 24), CFrame.new(0, 1.6, -75), Color3.fromRGB(230, 230, 235), Enum.Material.Marble, hubModel, true)
    local fTier = createAnchoredPart("FountainTier2", Vector3.new(14, 4, 14), CFrame.new(0, 3.6, -75), Color3.fromRGB(210, 210, 220), Enum.Material.Marble, hubModel, true)
    local water = createAnchoredPart("FountainWater", Vector3.new(22, 1, 22), CFrame.new(0, 2.2, -75), Color3.fromRGB(60, 180, 245), Enum.Material.Glass, hubModel, false)
    water.Transparency = 0.3
    
    local trophy = createAnchoredPart("GrassTrophy", Vector3.new(4, 6, 4), CFrame.new(0, 8.5, -75), Color3.fromRGB(255, 215, 30), Enum.Material.Neon, hubModel, false)
    local trophyLight = Instance.new("PointLight")
    trophyLight.Color = Color3.fromRGB(255, 220, 80)
    trophyLight.Range = 22
    trophyLight.Brightness = 2.5
    trophyLight.Parent = trophy

    -- 5. Kiosks Setup
    local kiosksData = {
        {
            Name = "ToolShopKiosk",
            Tag = "Shop",
            Pos = Vector3.new(-45, 1.6, -15),
            Color = Color3.fromRGB(220, 60, 60),
            Title = "✂️ TOOL SHOP",
            Subtitle = "Buy faster shears & industrial mowers!"
        },
        {
            Name = "BackpackShopKiosk",
            Tag = "Shop",
            Pos = Vector3.new(-45, 1.6, 20),
            Color = Color3.fromRGB(60, 140, 230),
            Title = "🎒 BACKPACK SHOP",
            Subtitle = "Expand your grass carrying capacity!"
        },
        {
            Name = "UpgradeKiosk",
            Tag = "Upgrades",
            Pos = Vector3.new(45, 1.6, -15),
            Color = Color3.fromRGB(50, 210, 120),
            Title = "⚡ STAT UPGRADES",
            Subtitle = "Speed, Power, and Range boosts!"
        },
        {
            Name = "PetEggKiosk",
            Tag = "Pets",
            Pos = Vector3.new(45, 1.6, 20),
            Color = Color3.fromRGB(180, 80, 230),
            Title = "🥚 PET EGGS",
            Subtitle = "Hatch rare pets for multipliers!"
        },
        {
            Name = "QuestBoard",
            Tag = "Quests",
            Pos = Vector3.new(-25, 1.6, -55),
            Color = Color3.fromRGB(150, 100, 60),
            Title = "📜 QUEST BOARD",
            Subtitle = "Complete jobs for bonus rewards!"
        },
        {
            Name = "DailyRewardPedestal",
            Tag = "Daily",
            Pos = Vector3.new(25, 1.6, -55),
            Color = Color3.fromRGB(255, 195, 40),
            Title = "🎁 DAILY REWARDS",
            Subtitle = "Claim daily login bonus streak!"
        },
        {
            Name = "RebirthShrine",
            Tag = "Rebirth",
            Pos = Vector3.new(0, 1.6, 60),
            Color = Color3.fromRGB(40, 230, 240),
            Title = "🌌 REBIRTH SHRINE",
            Subtitle = "Prestige for permanent global boosts!"
        }
    }

    for _, kd in ipairs(kiosksData) do
        local km = Instance.new("Model")
        km.Name = kd.Name
        km.Parent = hubModel

        -- Building structure
        local counter = createAnchoredPart("Counter", Vector3.new(10, 4, 6), CFrame.new(kd.Pos + Vector3.new(0, 2, 0)), kd.Color, Enum.Material.SmoothPlastic, km, true)
        local roof = createAnchoredPart("Roof", Vector3.new(12, 1.5, 8), CFrame.new(kd.Pos + Vector3.new(0, 6, 0)), Color3.fromRGB(245, 245, 245), Enum.Material.Fabric, km, true)
        
        -- Trigger part (UIController detects this!)
        local trig = createAnchoredPart("Trigger", Vector3.new(10, 4, 8), CFrame.new(kd.Pos + Vector3.new(0, 2, 0)), kd.Color, Enum.Material.SmoothPlastic, km, false)
        trig.Transparency = 1
        trig:SetAttribute("KioskTag", kd.Tag)

        -- ProximityPrompt for immediate E-key interact
        local prompt = Instance.new("ProximityPrompt")
        prompt.ActionText = "Open " .. kd.Tag
        prompt.ObjectText = kd.Title
        prompt.KeyboardKeyCode = Enum.KeyCode.E
        prompt.HoldDuration = 0
        prompt.MaxActivationDistance = 12
        prompt.RequiresLineOfSight = false
        prompt.Parent = trig

        -- Floating Sign
        local sign = createAnchoredPart("Sign", Vector3.new(8, 2, 0.4), CFrame.new(kd.Pos + Vector3.new(0, 7.5, 0)), Color3.fromRGB(30, 35, 40), Enum.Material.Metal, km, false)
        local signBb = Instance.new("BillboardGui")
        signBb.Size = UDim2.new(0, 200, 0, 50)
        signBb.StudsOffset = Vector3.new(0, 1.5, 0)
        signBb.AlwaysOnTop = true
        local signLbl = Instance.new("TextLabel")
        signLbl.Size = UDim2.new(1, 0, 1, 0)
        signLbl.BackgroundTransparency = 1
        signLbl.Text = kd.Title .. "\n" .. kd.Subtitle
        signLbl.TextColor3 = kd.Color
        signLbl.TextStrokeTransparency = 0.2
        signLbl.Font = Enum.Font.FredokaOne
        signLbl.TextSize = 14
        signLbl.Parent = signBb
        signBb.Parent = sign
    end

    -- 6. Leaderboard Stands
    local function buildLeaderboard(boardName, titleText, pos, icon)
        local bm = Instance.new("Model")
        bm.Name = boardName
        bm.Parent = hubModel

        local frame = createAnchoredPart("Frame", Vector3.new(14, 18, 2), CFrame.new(pos + Vector3.new(0, 9, 0)), Color3.fromRGB(40, 45, 55), Enum.Material.Metal, bm, true)
        local screen = createAnchoredPart("Screen", Vector3.new(12.5, 16.5, 0.2), CFrame.new(pos + Vector3.new(0, 9, -1.0)), Color3.fromRGB(20, 24, 32), Enum.Material.SmoothPlastic, bm, false)

        local sg = Instance.new("SurfaceGui")
        sg.Name = "LeaderboardGui"
        sg.Face = Enum.NormalId.Front
        sg.CanvasSize = Vector2.new(600, 800)
        sg.AlwaysOnTop = false
        sg.Parent = screen

        local header = Instance.new("TextLabel")
        header.Size = UDim2.new(1, 0, 0, 90)
        header.BackgroundColor3 = Color3.fromRGB(30, 38, 50)
        header.Text = icon .. " " .. titleText
        header.TextColor3 = Color3.fromRGB(255, 215, 40)
        header.Font = Enum.Font.FredokaOne
        header.TextSize = 34
        header.Parent = sg

        local listFrame = Instance.new("Frame")
        listFrame.Name = "LeaderList"
        listFrame.Size = UDim2.new(1, -20, 1, -110)
        listFrame.Position = UDim2.new(0, 10, 0, 100)
        listFrame.BackgroundTransparency = 1
        listFrame.Parent = sg

        local layout = Instance.new("UIListLayout")
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Padding = UDim.new(0, 10)
        layout.Parent = listFrame

        return bm
    end

    buildLeaderboard("Leaderboard_Grass", "TOP LAWN CUTTERS", Vector3.new(-20, 1.6, 38), "🌱")
    buildLeaderboard("Leaderboard_Coins", "RICHEST LAWN LEGENDS", Vector3.new(20, 1.6, 38), "💰")

    -- 7. NPCs with Stylized Rigs
    local function buildNPC(npcName, pos, questId, titleText)
        local npc = Instance.new("Model")
        npc.Name = npcName
        npc.Parent = hubModel

        local torso = createAnchoredPart("Torso", Vector3.new(2, 2, 1), CFrame.new(pos + Vector3.new(0, 3, 0)), Color3.fromRGB(70, 120, 180), Enum.Material.Fabric, npc, true)
        local head = createAnchoredPart("Head", Vector3.new(1.2, 1.2, 1.2), CFrame.new(pos + Vector3.new(0, 4.6, 0)), Color3.fromRGB(255, 215, 175), Enum.Material.SmoothPlastic, npc, true)
        local hat = createAnchoredPart("Hat", Vector3.new(2.2, 0.4, 2.2), CFrame.new(pos + Vector3.new(0, 5.4, 0)), Color3.fromRGB(180, 140, 70), Enum.Material.Wood, npc, false)

        local hum = Instance.new("Humanoid")
        hum.MaxHealth = 100
        hum.Health = 100
        hum.Parent = npc

        local prompt = Instance.new("ProximityPrompt")
        prompt.ActionText = "Talk"
        prompt.ObjectText = titleText
        prompt.MaxActivationDistance = 10
        prompt:SetAttribute("QuestId", questId)
        prompt.Parent = torso

        local bb = Instance.new("BillboardGui")
        bb.Size = UDim2.new(0, 160, 0, 40)
        bb.StudsOffset = Vector3.new(0, 3.5, 0)
        bb.AlwaysOnTop = true
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = "💬 " .. titleText
        lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
        lbl.TextStrokeTransparency = 0.2
        lbl.Font = Enum.Font.FredokaOne
        lbl.TextSize = 15
        lbl.Parent = bb
        bb.Parent = head

        npc.PrimaryPart = torso
    end

    buildNPC("Gardener Bob", Vector3.new(-40, 1.6, -10), "DailyCuts", "Gardener Bob")
    buildNPC("Farmer Joe", Vector3.new(-25, 1.6, -50), "EarnCoins", "Farmer Joe")
    buildNPC("Manager Chloe", Vector3.new(40, 1.6, -10), "UpgradeAny", "Manager Chloe")
end

function MapService:BuildZones(zonesFolder)
    for zoneId, zCfg in ipairs(GameConfig.Zones) do
        local zm = Instance.new("Model")
        zm.Name = zCfg.Key or ("Zone" .. tostring(zoneId))
        zm.Parent = zonesFolder

        -- 1. Main Themed Ground Platform
        local groundMat = Enum.Material.Grass
        if zoneId == 3 then groundMat = Enum.Material.Sand end
        if zoneId == 4 then groundMat = Enum.Material.Slate end
        if zoneId == 5 then groundMat = Enum.Material.Marble end
        if zoneId == 6 then groundMat = Enum.Material.Neon end

        local platform = createAnchoredPart("GroundPlatform", Vector3.new(180, 3, 180), CFrame.new(zCfg.CenterPosition), zCfg.GrassColor, groundMat, zm, true)

        -- 2. Barrier Forcefield Gate
        local barrier = createAnchoredPart("Barrier", Vector3.new(28, 16, 2), CFrame.new(zCfg.GatePosition + Vector3.new(0, 8, 0)), zCfg.ThemeColor, Enum.Material.ForceField, zm, (zCfg.Cost > 0))
        barrier:SetAttribute("ZoneId", zoneId)
        barrier.Transparency = (zCfg.Cost > 0 and 0.45 or 0.95)

        local barrierBb = Instance.new("BillboardGui")
        barrierBb.Size = UDim2.new(0, 240, 0, 60)
        barrierBb.StudsOffset = Vector3.new(0, 8, 0)
        barrierBb.AlwaysOnTop = true
        local barrierLbl = Instance.new("TextLabel")
        barrierLbl.Size = UDim2.new(1, 0, 1, 0)
        barrierLbl.BackgroundTransparency = 1
        if zCfg.Cost > 0 then
            barrierLbl.Text = "🔒 " .. zCfg.Name .. "\nUnlock: " .. tostring(zCfg.Cost) .. " Coins"
            barrierLbl.TextColor3 = Color3.fromRGB(255, 215, 60)
        else
            barrierLbl.Text = "🌟 " .. zCfg.Name .. " (Starter Area)"
            barrierLbl.TextColor3 = Color3.fromRGB(100, 255, 140)
        end
        barrierLbl.TextStrokeTransparency = 0.2
        barrierLbl.Font = Enum.Font.FredokaOne
        barrierLbl.TextSize = 16
        barrierLbl.Parent = barrierBb
        barrierBb.Parent = barrier

        if zCfg.Cost > 0 then
            local prompt = Instance.new("ProximityPrompt")
            prompt.ActionText = "Unlock for " .. tostring(zCfg.Cost) .. " Coins"
            prompt.ObjectText = zCfg.Name
            prompt.MaxActivationDistance = 14
            prompt.Parent = barrier
        end

        -- 3. ReturnPad
        local returnPad = createAnchoredPart("ReturnPad", Vector3.new(10, 1, 10), CFrame.new(zCfg.CenterPosition + Vector3.new(0, 1.6, -70)), Color3.fromRGB(240, 70, 210), Enum.Material.Neon, zm, true)
        local returnBb = Instance.new("BillboardGui")
        returnBb.Size = UDim2.new(0, 180, 0, 40)
        returnBb.StudsOffset = Vector3.new(0, 4, 0)
        returnBb.AlwaysOnTop = true
        local returnLbl = Instance.new("TextLabel")
        returnLbl.Size = UDim2.new(1, 0, 1, 0)
        returnLbl.BackgroundTransparency = 1
        returnLbl.Text = "🏠 RETURN TO HUB"
        returnLbl.TextColor3 = Color3.fromRGB(255, 230, 250)
        returnLbl.TextStrokeTransparency = 0.2
        returnLbl.Font = Enum.Font.FredokaOne
        returnLbl.TextSize = 15
        returnLbl.Parent = returnBb
        returnBb.Parent = returnPad

        -- 4. Thematic scenery
        for propIdx = 1, 6 do
            local angle = (propIdx / 6) * math.pi * 2
            local propPos = zCfg.CenterPosition + Vector3.new(math.cos(angle) * 75, 1.5, math.sin(angle) * 75)
            
            if zoneId == 1 or zoneId == 2 then
                -- Trees / wind markers
                local trunk = createAnchoredPart("Trunk", Vector3.new(2, 10, 2), CFrame.new(propPos + Vector3.new(0, 5, 0)), Color3.fromRGB(110, 70, 40), Enum.Material.Wood, zm, true)
                local leaves = createAnchoredPart("Leaves", Vector3.new(8, 8, 8), CFrame.new(propPos + Vector3.new(0, 12, 0)), zCfg.ThemeColor, Enum.Material.Grass, zm, true)
            elseif zoneId == 3 then
                -- Savanna rocks
                createAnchoredPart("Rock", Vector3.new(10, 8, 10), CFrame.new(propPos + Vector3.new(0, 4, 0)), Color3.fromRGB(180, 120, 70), Enum.Material.Slate, zm, true)
            elseif zoneId == 4 then
                -- Glowing mushrooms
                local stem = createAnchoredPart("MushroomStem", Vector3.new(2, 8, 2), CFrame.new(propPos + Vector3.new(0, 4, 0)), Color3.fromRGB(230, 230, 240), Enum.Material.SmoothPlastic, zm, true)
                local cap = createAnchoredPart("MushroomCap", Vector3.new(10, 3, 10), CFrame.new(propPos + Vector3.new(0, 9, 0)), Color3.fromRGB(80, 220, 255), Enum.Material.Neon, zm, true)
            elseif zoneId == 5 then
                -- Giant amethyst crystals
                createAnchoredPart("CrystalSpike", Vector3.new(4, 16, 4), CFrame.new(propPos + Vector3.new(0, 8, 0)) * CFrame.Angles(0, math.rad(propIdx * 30), math.rad(15)), Color3.fromRGB(210, 90, 255), Enum.Material.Neon, zm, true)
            else
                -- Cosmic Nebula asteroids
                createAnchoredPart("Asteroid", Vector3.new(8, 8, 8), CFrame.new(propPos + Vector3.new(0, 14, 0)), Color3.fromRGB(50, 230, 255), Enum.Material.Neon, zm, true)
            end
        end
    end
end

function MapService:BuildGrassFields(grassFieldsFolder)
    local totalClumpCount = 0

    for zoneId, zCfg in ipairs(GameConfig.Zones) do
        local zFolder = Instance.new("Folder")
        zFolder.Name = zCfg.Key or ("Zone" .. tostring(zoneId))
        zFolder.Parent = grassFieldsFolder

        -- 50 clumps per zone = 300 interactive clumps!
        local rows = 7
        local cols = 7
        local spacing = 18

        for r = 1, rows do
            for c = 1, cols do
                totalClumpCount = totalClumpCount + 1
                local cid = totalClumpCount

                local offsetX = (c - (cols / 2)) * spacing + (math.random(-3, 3))
                local offsetZ = (r - (rows / 2)) * spacing + (math.random(-3, 3))
                local clumpCenter = zCfg.CenterPosition + Vector3.new(offsetX, 1.5, offsetZ)

                -- Variety roll
                local varietyName = "Normal"
                local roll = math.random(1, 100)
                if zoneId == 1 then
                    varietyName = (roll <= 80) and "Normal" or "Thick"
                elseif zoneId == 2 then
                    varietyName = (roll <= 60) and "Normal" or ((roll <= 90) and "Thick" or "Golden")
                elseif zoneId == 3 then
                    varietyName = (roll <= 40) and "Normal" or ((roll <= 80) and "Thick" or "Golden")
                elseif zoneId == 4 then
                    varietyName = (roll <= 30) and "Thick" or ((roll <= 85) and "Golden" or "Magical")
                elseif zoneId == 5 then
                    varietyName = (roll <= 20) and "Thick" or ((roll <= 75) and "Golden" or "Magical")
                else
                    varietyName = (roll <= 50) and "Golden" or "Magical"
                end

                local vCfg = GameConfig.GrassVarieties[varietyName]
                local baseColor = vCfg.ColorOverride or zCfg.GrassColor
                local maxHp = (zoneId * 2) * (vCfg.Multiplier or 1)

                local cm = Instance.new("Model")
                cm.Name = "Clump_" .. tostring(cid)
                cm:SetAttribute("ClumpId", cid)
                cm:SetAttribute("ZoneId", zoneId)
                cm:SetAttribute("Variety", varietyName)
                cm:SetAttribute("Health", maxHp)
                cm:SetAttribute("MaxHealth", maxHp)

                -- Root part (PrimaryPart)
                local root = createAnchoredPart("Root", Vector3.new(1.2, 0.4, 1.2), CFrame.new(clumpCenter), baseColor, Enum.Material.Grass, cm, false)
                root.Transparency = 1
                cm.PrimaryPart = root

                -- 4-5 stylized blades
                for bladeIdx = 1, 4 do
                    local ang = (bladeIdx / 4) * math.pi * 2
                    local tilt = math.rad(math.random(15, 30))
                    local bSize = Vector3.new(0.3, math.random(25, 45) / 10, 0.6)
                    local bladeMat = (varietyName == "Golden" or varietyName == "Magical") and Enum.Material.Neon or Enum.Material.Grass
                    
                    local blade = createAnchoredPart("Blade" .. bladeIdx, bSize, CFrame.new(clumpCenter + Vector3.new(math.cos(ang) * 0.4, bSize.Y / 2, math.sin(ang) * 0.4)) * CFrame.Angles(0, ang, tilt), baseColor, bladeMat, cm, false)
                end

                -- Particle emitter for rare grass
                if varietyName == "Golden" or varietyName == "Magical" then
                    local att = Instance.new("Attachment")
                    att.Parent = root
                    local pe = Instance.new("ParticleEmitter")
                    pe.Rate = 5
                    pe.Speed = NumberRange.new(2, 4)
                    pe.Lifetime = NumberRange.new(1, 2)
                    pe.Color = ColorSequence.new(baseColor)
                    pe.Parent = att
                end

                cm.Parent = zFolder
            end
        end
    end
end

function MapService:Init()
    local map = Workspace:FindFirstChild("Map")
    if not map then
        map = Instance.new("Folder")
        map.Name = "Map"
        map.Parent = Workspace
    end

    local hub = map:FindFirstChild("Hub")
    if not hub then
        hub = Instance.new("Model")
        hub.Name = "Hub"
        hub.Parent = map
        self:BuildHub(hub)
    end

    local zones = map:FindFirstChild("Zones")
    if not zones then
        zones = Instance.new("Folder")
        zones.Name = "Zones"
        zones.Parent = map
        self:BuildZones(zones)
    end

    local grassFields = map:FindFirstChild("GrassFields")
    if not grassFields then
        grassFields = Instance.new("Folder")
        grassFields.Name = "GrassFields"
        grassFields.Parent = map
        self:BuildGrassFields(grassFields)
    end

    print("[MapService] Complete Lawn Legends World (Hub, 6 Themed Biomes, 300+ Grass Clumps) built successfully!")
end

return MapService
