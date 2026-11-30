local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GameConfig = require(ReplicatedStorage.Config.GameConfig)

local AssetBuilderService = {}

local function createPart(name, size, color, material, parent)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.Color = color
    p.Material = material or Enum.Material.SmoothPlastic
    p.TopSurface = Enum.SurfaceType.Smooth
    p.BottomSurface = Enum.SurfaceType.Smooth
    p.CanCollide = false
    p.Anchored = false
    p.CastShadow = true
    p.Parent = parent
    return p
end

local function weldParts(part0, part1, c0)
    local w = Instance.new("WeldConstraint")
    w.Part0 = part0
    w.Part1 = part1
    if c0 then
        part1.CFrame = part0.CFrame * c0
    end
    w.Parent = part0
    return w
end

function AssetBuilderService:BuildTools(toolsFolder)
    -- 1. Scissors
    do
        local m = Instance.new("Model")
        m.Name = "Scissors"
        local handle = createPart("Handle", Vector3.new(0.3, 1.2, 0.3), Color3.fromRGB(180, 180, 190), Enum.Material.Metal, m)
        local blade1 = createPart("BladeL", Vector3.new(0.1, 1.4, 0.4), Color3.fromRGB(220, 220, 230), Enum.Material.Metal, m)
        local blade2 = createPart("BladeR", Vector3.new(0.1, 1.4, 0.4), Color3.fromRGB(220, 220, 230), Enum.Material.Metal, m)
        local ring = createPart("Ring", Vector3.new(0.5, 0.4, 0.2), Color3.fromRGB(210, 50, 50), Enum.Material.Plastic, m)
        weldParts(handle, blade1, CFrame.new(-0.1, 0.9, 0) * CFrame.Angles(0, 0, math.rad(-10)))
        weldParts(handle, blade2, CFrame.new(0.1, 0.9, 0) * CFrame.Angles(0, 0, math.rad(10)))
        weldParts(handle, ring, CFrame.new(0, -0.6, 0))
        m.PrimaryPart = handle
        m.Parent = toolsFolder
    end

    -- 2. Shears
    do
        local m = Instance.new("Model")
        m.Name = "Shears"
        local handle = createPart("Handle", Vector3.new(0.4, 1.4, 0.4), Color3.fromRGB(200, 70, 60), Enum.Material.SmoothPlastic, m)
        local grip = createPart("Grip", Vector3.new(0.5, 0.8, 0.5), Color3.fromRGB(40, 40, 40), Enum.Material.Rubber, m)
        local cutter = createPart("CutterHead", Vector3.new(0.2, 1.8, 0.6), Color3.fromRGB(230, 230, 240), Enum.Material.DiamondPlate, m)
        weldParts(handle, grip, CFrame.new(0, -0.4, 0))
        weldParts(handle, cutter, CFrame.new(0, 1.2, 0))
        m.PrimaryPart = handle
        m.Parent = toolsFolder
    end

    -- 3. Sickle
    do
        local m = Instance.new("Model")
        m.Name = "Sickle"
        local handle = createPart("Handle", Vector3.new(0.35, 1.6, 0.35), Color3.fromRGB(120, 75, 40), Enum.Material.Wood, m)
        local curvedBlade = createPart("Blade", Vector3.new(0.2, 1.6, 1.2), Color3.fromRGB(200, 210, 230), Enum.Material.Metal, m)
        local tip = createPart("Tip", Vector3.new(0.15, 0.5, 0.5), Color3.fromRGB(220, 225, 240), Enum.Material.Neon, m)
        weldParts(handle, curvedBlade, CFrame.new(0, 1.0, 0.4) * CFrame.Angles(math.rad(25), 0, 0))
        weldParts(curvedBlade, tip, CFrame.new(0, 0.8, 0.5))
        m.PrimaryPart = handle
        m.Parent = toolsFolder
    end

    -- 4. PushMower
    do
        local m = Instance.new("Model")
        m.Name = "PushMower"
        local handle = createPart("Handle", Vector3.new(2.4, 0.3, 0.3), Color3.fromRGB(50, 50, 50), Enum.Material.Metal, m)
        local shaftL = createPart("ShaftL", Vector3.new(0.2, 3.2, 0.2), Color3.fromRGB(70, 70, 70), Enum.Material.Metal, m)
        local shaftR = createPart("ShaftR", Vector3.new(0.2, 3.2, 0.2), Color3.fromRGB(70, 70, 70), Enum.Material.Metal, m)
        local deck = createPart("Deck", Vector3.new(2.8, 1.2, 2.4), Color3.fromRGB(50, 150, 230), Enum.Material.Metal, m)
        local wheelL = createPart("WheelL", Vector3.new(0.4, 1.2, 1.2), Color3.fromRGB(30, 30, 30), Enum.Material.Rubber, m)
        local wheelR = createPart("WheelR", Vector3.new(0.4, 1.2, 1.2), Color3.fromRGB(30, 30, 30), Enum.Material.Rubber, m)
        weldParts(handle, shaftL, CFrame.new(-1.1, -1.4, -0.6) * CFrame.Angles(math.rad(-25), 0, 0))
        weldParts(handle, shaftR, CFrame.new(1.1, -1.4, -0.6) * CFrame.Angles(math.rad(-25), 0, 0))
        weldParts(handle, deck, CFrame.new(0, -2.6, -1.8))
        weldParts(deck, wheelL, CFrame.new(-1.5, 0, 0))
        weldParts(deck, wheelR, CFrame.new(1.5, 0, 0))
        m.PrimaryPart = handle
        m.Parent = toolsFolder
    end

    -- 5. ElectricMower
    do
        local m = Instance.new("Model")
        m.Name = "ElectricMower"
        local handle = createPart("Handle", Vector3.new(2.4, 0.3, 0.3), Color3.fromRGB(40, 40, 40), Enum.Material.Rubber, m)
        local deck = createPart("Deck", Vector3.new(3.0, 1.4, 2.6), Color3.fromRGB(50, 210, 110), Enum.Material.SmoothPlastic, m)
        local battery = createPart("BatteryCore", Vector3.new(1.4, 0.8, 1.2), Color3.fromRGB(80, 240, 255), Enum.Material.Neon, m)
        weldParts(handle, deck, CFrame.new(0, -2.5, -2.0))
        weldParts(deck, battery, CFrame.new(0, 0.8, 0))
        m.PrimaryPart = handle
        m.Parent = toolsFolder
    end

    -- 6. GasMower
    do
        local m = Instance.new("Model")
        m.Name = "GasMower"
        local handle = createPart("Handle", Vector3.new(2.4, 0.3, 0.3), Color3.fromRGB(30, 30, 30), Enum.Material.Metal, m)
        local deck = createPart("Deck", Vector3.new(3.2, 1.5, 2.8), Color3.fromRGB(240, 130, 30), Enum.Material.Metal, m)
        local engine = createPart("Engine", Vector3.new(1.6, 1.2, 1.4), Color3.fromRGB(50, 50, 55), Enum.Material.DiamondPlate, m)
        local exhaust = createPart("Exhaust", Vector3.new(0.4, 0.8, 0.4), Color3.fromRGB(160, 160, 160), Enum.Material.Metal, m)
        weldParts(handle, deck, CFrame.new(0, -2.5, -2.2))
        weldParts(deck, engine, CFrame.new(0, 0.9, 0.2))
        weldParts(engine, exhaust, CFrame.new(0.7, 0.6, -0.4))
        m.PrimaryPart = handle
        m.Parent = toolsFolder
    end

    -- 7. RidingMower
    do
        local m = Instance.new("Model")
        m.Name = "RidingMower"
        local handle = createPart("Handle", Vector3.new(1.2, 1.2, 0.4), Color3.fromRGB(30, 30, 30), Enum.Material.Rubber, m)
        local body = createPart("Chassis", Vector3.new(3.8, 2.0, 4.6), Color3.fromRGB(220, 50, 50), Enum.Material.SmoothPlastic, m)
        local seat = createPart("Seat", Vector3.new(1.8, 1.2, 1.8), Color3.fromRGB(40, 40, 45), Enum.Material.Fabric, m)
        local hood = createPart("Hood", Vector3.new(3.0, 1.4, 2.4), Color3.fromRGB(240, 70, 70), Enum.Material.Metal, m)
        weldParts(handle, body, CFrame.new(0, -1.0, -1.5))
        weldParts(body, seat, CFrame.new(0, 1.2, -0.6))
        weldParts(body, hood, CFrame.new(0, 1.0, 1.8))
        m.PrimaryPart = handle
        m.Parent = toolsFolder
    end

    -- 8. ZeroTurnMower
    do
        local m = Instance.new("Model")
        m.Name = "ZeroTurnMower"
        local handle = createPart("Handle", Vector3.new(2.0, 0.4, 0.4), Color3.fromRGB(40, 40, 40), Enum.Material.Rubber, m)
        local body = createPart("Chassis", Vector3.new(4.2, 2.2, 4.8), Color3.fromRGB(255, 210, 20), Enum.Material.DiamondPlate, m)
        local deck = createPart("TripleDeck", Vector3.new(5.2, 0.8, 2.6), Color3.fromRGB(30, 30, 30), Enum.Material.Metal, m)
        weldParts(handle, body, CFrame.new(0, -1.0, -1.6))
        weldParts(body, deck, CFrame.new(0, -0.8, 1.8))
        m.PrimaryPart = handle
        m.Parent = toolsFolder
    end

    -- 9. IndustrialMower
    do
        local m = Instance.new("Model")
        m.Name = "IndustrialMower"
        local handle = createPart("Handle", Vector3.new(2.4, 0.4, 0.4), Color3.fromRGB(40, 40, 45), Enum.Material.Metal, m)
        local body = createPart("TurbineBody", Vector3.new(4.8, 2.4, 5.2), Color3.fromRGB(140, 60, 210), Enum.Material.Metal, m)
        local drums = createPart("RotaryDrums", Vector3.new(5.6, 1.6, 2.2), Color3.fromRGB(210, 210, 230), Enum.Material.DiamondPlate, m)
        weldParts(handle, body, CFrame.new(0, -1.2, -1.8))
        weldParts(body, drums, CFrame.new(0, -0.6, 2.2))
        m.PrimaryPart = handle
        m.Parent = toolsFolder
    end

    -- 10. UltimateMachine
    do
        local m = Instance.new("Model")
        m.Name = "UltimateMachine"
        local handle = createPart("Handle", Vector3.new(2.4, 0.4, 0.4), Color3.fromRGB(30, 30, 40), Enum.Material.Neon, m)
        local core = createPart("CosmicCore", Vector3.new(5.0, 2.5, 5.5), Color3.fromRGB(40, 230, 255), Enum.Material.Glass, m)
        local ring = createPart("PlasmaRing", Vector3.new(6.2, 0.4, 6.2), Color3.fromRGB(120, 255, 240), Enum.Material.Neon, m)
        local energyBeam = createPart("EnergyEmitter", Vector3.new(2.0, 0.8, 2.0), Color3.fromRGB(255, 255, 255), Enum.Material.Neon, m)
        weldParts(handle, core, CFrame.new(0, -1.2, -2.0))
        weldParts(core, ring, CFrame.new(0, 0, 0))
        weldParts(core, energyBeam, CFrame.new(0, 1.2, 0))
        m.PrimaryPart = handle
        m.Parent = toolsFolder
    end
end

function AssetBuilderService:BuildBackpacks(backpacksFolder)
    local bpColors = {
        Color3.fromRGB(160, 120, 80),  -- 1. Starter
        Color3.fromRGB(90, 170, 90),   -- 2. Garden
        Color3.fromRGB(70, 130, 210),  -- 3. Collector
        Color3.fromRGB(210, 150, 60),  -- 4. Large
        Color3.fromRGB(220, 70, 70),   -- 5. Pro
        Color3.fromRGB(140, 70, 200),  -- 6. Industrial
        Color3.fromRGB(255, 180, 20),  -- 7. Mega Tank
        Color3.fromRGB(40, 230, 230)   -- 8. Ultimate
    }

    for i = 1, 8 do
        local m = Instance.new("Model")
        m.Name = "Backpack" .. tostring(i)
        
        local color = bpColors[i] or Color3.fromRGB(120, 120, 120)
        local main = createPart("Main", Vector3.new(1.5 + (i * 0.1), 1.8 + (i * 0.1), 1.0 + (i * 0.08)), color, i > 4 and Enum.Material.Metal or Enum.Material.Fabric, m)
        local strapL = createPart("StrapL", Vector3.new(0.2, 1.6, 0.2), Color3.fromRGB(40, 40, 40), Enum.Material.Fabric, m)
        local strapR = createPart("StrapR", Vector3.new(0.2, 1.6, 0.2), Color3.fromRGB(40, 40, 40), Enum.Material.Fabric, m)
        
        weldParts(main, strapL, CFrame.new(-0.6, 0, -0.5))
        weldParts(main, strapR, CFrame.new(0.6, 0, -0.5))
        
        if i >= 5 then
            -- Add high-tech neon tank canisters
            local canister = createPart("Canister", Vector3.new(0.8, 1.6, 0.8), Color3.fromRGB(255, 255, 255), Enum.Material.Neon, m)
            canister.Color = color
            weldParts(main, canister, CFrame.new(0, 0, 0.6))
        end
        
        m.PrimaryPart = main
        m.Parent = backpacksFolder
    end
end

function AssetBuilderService:BuildPets(petsFolder)
    -- 1. Rabbit
    do
        local m = Instance.new("Model")
        m.Name = "Rabbit"
        local body = createPart("Main", Vector3.new(1.4, 1.4, 1.4), Color3.fromRGB(245, 245, 250), Enum.Material.SmoothPlastic, m)
        local earL = createPart("EarL", Vector3.new(0.3, 1.2, 0.3), Color3.fromRGB(255, 200, 210), Enum.Material.SmoothPlastic, m)
        local earR = createPart("EarR", Vector3.new(0.3, 1.2, 0.3), Color3.fromRGB(255, 200, 210), Enum.Material.SmoothPlastic, m)
        local tail = createPart("Tail", Vector3.new(0.5, 0.5, 0.5), Color3.fromRGB(255, 255, 255), Enum.Material.SmoothPlastic, m)
        weldParts(body, earL, CFrame.new(-0.4, 1.0, 0))
        weldParts(body, earR, CFrame.new(0.4, 1.0, 0))
        weldParts(body, tail, CFrame.new(0, -0.4, -0.7))
        m.PrimaryPart = body
        m.Parent = petsFolder
    end

    -- 2. GardenCat
    do
        local m = Instance.new("Model")
        m.Name = "GardenCat"
        local body = createPart("Main", Vector3.new(1.4, 1.3, 1.5), Color3.fromRGB(240, 160, 60), Enum.Material.SmoothPlastic, m)
        local earL = createPart("EarL", Vector3.new(0.4, 0.5, 0.3), Color3.fromRGB(255, 120, 40), Enum.Material.SmoothPlastic, m)
        local earR = createPart("EarR", Vector3.new(0.4, 0.5, 0.3), Color3.fromRGB(255, 120, 40), Enum.Material.SmoothPlastic, m)
        local tail = createPart("Tail", Vector3.new(0.3, 1.0, 0.3), Color3.fromRGB(255, 255, 255), Enum.Material.SmoothPlastic, m)
        weldParts(body, earL, CFrame.new(-0.4, 0.8, 0.4))
        weldParts(body, earR, CFrame.new(0.4, 0.8, 0.4))
        weldParts(body, tail, CFrame.new(0, 0.4, -0.8) * CFrame.Angles(math.rad(45), 0, 0))
        m.PrimaryPart = body
        m.Parent = petsFolder
    end

    -- 3. GoldenBee
    do
        local m = Instance.new("Model")
        m.Name = "GoldenBee"
        local body = createPart("Main", Vector3.new(1.4, 1.3, 1.8), Color3.fromRGB(255, 215, 30), Enum.Material.Neon, m)
        local stripe = createPart("Stripe", Vector3.new(1.42, 1.32, 0.5), Color3.fromRGB(20, 20, 20), Enum.Material.SmoothPlastic, m)
        local wingL = createPart("WingL", Vector3.new(1.2, 0.1, 0.8), Color3.fromRGB(220, 240, 255), Enum.Material.Glass, m)
        wingL.Transparency = 0.3
        local wingR = createPart("WingR", Vector3.new(1.2, 0.1, 0.8), Color3.fromRGB(220, 240, 255), Enum.Material.Glass, m)
        wingR.Transparency = 0.3
        weldParts(body, stripe, CFrame.new(0, 0, 0))
        weldParts(body, wingL, CFrame.new(-0.9, 0.6, 0) * CFrame.Angles(0, 0, math.rad(-15)))
        weldParts(body, wingR, CFrame.new(0.9, 0.6, 0) * CFrame.Angles(0, 0, math.rad(15)))
        m.PrimaryPart = body
        m.Parent = petsFolder
    end

    -- 4. GrassDragon
    do
        local m = Instance.new("Model")
        m.Name = "GrassDragon"
        local body = createPart("Main", Vector3.new(1.8, 1.6, 2.4), Color3.fromRGB(50, 180, 80), Enum.Material.SmoothPlastic, m)
        local wingL = createPart("WingL", Vector3.new(2.0, 0.2, 1.4), Color3.fromRGB(80, 220, 110), Enum.Material.Neon, m)
        local wingR = createPart("WingR", Vector3.new(2.0, 0.2, 1.4), Color3.fromRGB(80, 220, 110), Enum.Material.Neon, m)
        local hornL = createPart("HornL", Vector3.new(0.3, 0.8, 0.3), Color3.fromRGB(255, 215, 40), Enum.Material.Metal, m)
        local hornR = createPart("HornR", Vector3.new(0.3, 0.8, 0.3), Color3.fromRGB(255, 215, 40), Enum.Material.Metal, m)
        weldParts(body, wingL, CFrame.new(-1.4, 0.8, 0) * CFrame.Angles(0, 0, math.rad(-25)))
        weldParts(body, wingR, CFrame.new(1.4, 0.8, 0) * CFrame.Angles(0, 0, math.rad(25)))
        weldParts(body, hornL, CFrame.new(-0.5, 1.0, 0.6) * CFrame.Angles(math.rad(-20), 0, 0))
        weldParts(body, hornR, CFrame.new(0.5, 1.0, 0.6) * CFrame.Angles(math.rad(-20), 0, 0))
        m.PrimaryPart = body
        m.Parent = petsFolder
    end

    -- 5. MagicalDeer
    do
        local m = Instance.new("Model")
        m.Name = "MagicalDeer"
        local body = createPart("Main", Vector3.new(1.6, 1.8, 2.2), Color3.fromRGB(150, 80, 240), Enum.Material.Neon, m)
        local antlerL = createPart("AntlerL", Vector3.new(0.3, 1.6, 0.8), Color3.fromRGB(60, 240, 255), Enum.Material.Neon, m)
        local antlerR = createPart("AntlerR", Vector3.new(0.3, 1.6, 0.8), Color3.fromRGB(60, 240, 255), Enum.Material.Neon, m)
        local halo = createPart("Halo", Vector3.new(1.8, 0.1, 1.8), Color3.fromRGB(255, 255, 255), Enum.Material.Neon, m)
        weldParts(body, antlerL, CFrame.new(-0.6, 1.3, 0.6) * CFrame.Angles(0, 0, math.rad(-15)))
        weldParts(body, antlerR, CFrame.new(0.6, 1.3, 0.6) * CFrame.Angles(0, 0, math.rad(15)))
        weldParts(body, halo, CFrame.new(0, 1.8, 0.4))
        m.PrimaryPart = body
        m.Parent = petsFolder
    end
end

function AssetBuilderService:Init()
    local assets = ReplicatedStorage:FindFirstChild("Assets")
    if not assets then
        assets = Instance.new("Folder")
        assets.Name = "Assets"
        assets.Parent = ReplicatedStorage
    end

    local toolsFolder = assets:FindFirstChild("Tools")
    if not toolsFolder then
        toolsFolder = Instance.new("Folder")
        toolsFolder.Name = "Tools"
        toolsFolder.Parent = assets
        self:BuildTools(toolsFolder)
    end

    local backpacksFolder = assets:FindFirstChild("Backpacks")
    if not backpacksFolder then
        backpacksFolder = Instance.new("Folder")
        backpacksFolder.Name = "Backpacks"
        backpacksFolder.Parent = assets
        self:BuildBackpacks(backpacksFolder)
    end

    local petsFolder = assets:FindFirstChild("Pets")
    if not petsFolder then
        petsFolder = Instance.new("Folder")
        petsFolder.Name = "Pets"
        petsFolder.Parent = assets
        self:BuildPets(petsFolder)
    end

    print("[AssetBuilderService] All 10 Tools, 8 Backpacks, and 5 Pets built successfully in ReplicatedStorage.Assets!")
end

return AssetBuilderService
