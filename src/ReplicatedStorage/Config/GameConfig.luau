local GameConfig = {}

-- Tools progression
GameConfig.Tools = {
    [1] = {
        Id = 1,
        Name = "Basic Scissors",
        Power = 1,
        Cooldown = 0.55,
        Range = 9,
        Cost = 0,
        Description = "Precision cutting for beginner lawn legends.",
        Color = Color3.fromRGB(200, 200, 200),
        ModelName = "Scissors"
    },
    [2] = {
        Id = 2,
        Name = "Garden Shears",
        Power = 2,
        Cooldown = 0.48,
        Range = 10,
        Cost = 150,
        Description = "Snips through tall blades with double the efficiency.",
        Color = Color3.fromRGB(220, 100, 80),
        ModelName = "Shears"
    },
    [3] = {
        Id = 3,
        Name = "Grass Sickle",
        Power = 5,
        Cooldown = 0.42,
        Range = 12,
        Cost = 600,
        Description = "Curved steel sweeps clean swathes of green.",
        Color = Color3.fromRGB(180, 180, 210),
        ModelName = "Sickle"
    },
    [4] = {
        Id = 4,
        Name = "Manual Push Mower",
        Power = 12,
        Cooldown = 0.38,
        Range = 14,
        Cost = 2500,
        Description = "Spins blades as you push, mowing down rows at once.",
        Color = Color3.fromRGB(70, 160, 220),
        ModelName = "PushMower"
    },
    [5] = {
        Id = 5,
        Name = "Electric Mower",
        Power = 28,
        Cooldown = 0.32,
        Range = 16,
        Cost = 9000,
        Description = "High-RPM brushless motor shreds grass effortlessly.",
        Color = Color3.fromRGB(80, 220, 120),
        ModelName = "ElectricMower"
    },
    [6] = {
        Id = 6,
        Name = "Gas-Powered Mower",
        Power = 65,
        Cooldown = 0.28,
        Range = 19,
        Cost = 30000,
        Description = "Roaring engine delivers industrial lawn-clearing power.",
        Color = Color3.fromRGB(240, 130, 40),
        ModelName = "GasMower"
    },
    [7] = {
        Id = 7,
        Name = "Riding Lawn Mower",
        Power = 150,
        Cooldown = 0.24,
        Range = 22,
        Cost = 100000,
        Description = "Sit in comfort while mulching huge swathes of land.",
        Color = Color3.fromRGB(230, 60, 60),
        ModelName = "RidingMower"
    },
    [8] = {
        Id = 8,
        Name = "Zero-Turn Pro Mower",
        Power = 350,
        Cooldown = 0.20,
        Range = 26,
        Cost = 350000,
        Description = "Zero radius turning for surgical, hyper-fast harvesting.",
        Color = Color3.fromRGB(255, 215, 0),
        ModelName = "ZeroTurnMower"
    },
    [9] = {
        Id = 9,
        Name = "Industrial Harvester",
        Power = 800,
        Cooldown = 0.16,
        Range = 30,
        Cost = 1200000,
        Description = "Massive titanium rotary drums vacuum up entire fields.",
        Color = Color3.fromRGB(150, 70, 220),
        ModelName = "IndustrialMower"
    },
    [10] = {
        Id = 10,
        Name = "Ultimate Lawn Machine",
        Power = 2000,
        Cooldown = 0.12,
        Range = 36,
        Cost = 5000000,
        Description = "Cosmic anti-matter blades disintegrate grass at lightspeed.",
        Color = Color3.fromRGB(60, 240, 255),
        ModelName = "UltimateMachine"
    }
}

-- Backpacks progression
GameConfig.Backpacks = {
    [1] = {
        Id = 1,
        Name = "Small Starter Bag",
        Capacity = 25,
        Cost = 0,
        Description = "A light canvas pouch for starter cuttings.",
        Color = Color3.fromRGB(160, 120, 80)
    },
    [2] = {
        Id = 2,
        Name = "Garden Backpack",
        Capacity = 75,
        Cost = 120,
        Description = "Sturdy straps with triple the grass storage.",
        Color = Color3.fromRGB(90, 170, 90)
    },
    [3] = {
        Id = 3,
        Name = "Collector Backpack",
        Capacity = 200,
        Cost = 500,
        Description = "Reinforced side pockets for high-capacity collection.",
        Color = Color3.fromRGB(70, 130, 210)
    },
    [4] = {
        Id = 4,
        Name = "Large Grass Bag",
        Capacity = 500,
        Cost = 1800,
        Description = "Heavy-duty canvas woven to hold massive bundles.",
        Color = Color3.fromRGB(210, 150, 60)
    },
    [5] = {
        Id = 5,
        Name = "Professional Backpack",
        Capacity = 1200,
        Cost = 6500,
        Description = "Hydraulic compression unit packs tons into one bag.",
        Color = Color3.fromRGB(220, 70, 70)
    },
    [6] = {
        Id = 6,
        Name = "Industrial Grass Container",
        Capacity = 3000,
        Cost = 25000,
        Description = "Pressurized titanium canister for commercial jobs.",
        Color = Color3.fromRGB(140, 70, 200)
    },
    [7] = {
        Id = 7,
        Name = "Mega Grass Tank",
        Capacity = 7500,
        Cost = 100000,
        Description = "Hyper-dense quantum storage holds a whole forest.",
        Color = Color3.fromRGB(255, 180, 20)
    },
    [8] = {
        Id = 8,
        Name = "Ultimate Grass Storage",
        Capacity = 20000,
        Cost = 450000,
        Description = "Bottomless pocket dimension of infinite grass.",
        Color = Color3.fromRGB(40, 230, 230)
    }
}

-- Character upgrades
GameConfig.Upgrades = {
    MovementSpeed = {
        Id = "MovementSpeed",
        Name = "Movement Speed",
        MaxLevel = 10,
        BaseCost = 80,
        CostMultiplier = 1.7,
        BaseValue = 16,
        Increment = 2,
        Unit = " Studs/s",
        Description = "Sprint faster across the vast lawns."
    },
    BackpackCapacity = {
        Id = "BackpackCapacity",
        Name = "Extra Capacity",
        MaxLevel = 15,
        BaseCost = 120,
        CostMultiplier = 1.6,
        BaseValue = 0,
        Increment = 20, -- % bonus to base backpack
        Unit = "%",
        Description = "Expand total grass storage capacity."
    },
    CuttingSpeed = {
        Id = "CuttingSpeed",
        Name = "Cutting Speed",
        MaxLevel = 10,
        BaseCost = 150,
        CostMultiplier = 1.75,
        BaseValue = 0,
        Increment = 5, -- % reduction in cooldown
        Unit = "% Faster",
        Description = "Decrease tool swing and mow cooldown."
    },
    CuttingPower = {
        Id = "CuttingPower",
        Name = "Cutting Power",
        MaxLevel = 10,
        BaseCost = 180,
        CostMultiplier = 1.8,
        BaseValue = 0,
        Increment = 25, -- % bonus grass per cut
        Unit = "% More",
        Description = "Harvest additional grass with each stroke."
    },
    CuttingRange = {
        Id = "CuttingRange",
        Name = "Cutting Range",
        MaxLevel = 8,
        BaseCost = 250,
        CostMultiplier = 1.85,
        BaseValue = 0,
        Increment = 15, -- % range expansion
        Unit = "% Range",
        Description = "Widen your harvesting aura."
    }
}

-- Zones progression
GameConfig.Zones = {
    [1] = {
        Id = 1,
        Key = "Zone1",
        Name = "Starter Garden",
        Cost = 0,
        ValueMultiplier = 1,
        RespawnTime = 3.5,
        ThemeColor = Color3.fromRGB(95, 195, 80),
        GrassColor = Color3.fromRGB(85, 175, 70),
        GatePosition = Vector3.new(0, 0, 0),
        CenterPosition = Vector3.new(0, 0, 75)
    },
    [2] = {
        Id = 2,
        Key = "Zone2",
        Name = "Countryside Fields",
        Cost = 500,
        ValueMultiplier = 2.5,
        RespawnTime = 4.0,
        ThemeColor = Color3.fromRGB(220, 180, 60),
        GrassColor = Color3.fromRGB(170, 200, 60),
        GatePosition = Vector3.new(150, 0, 0),
        CenterPosition = Vector3.new(250, 0, 0)
    },
    [3] = {
        Id = 3,
        Key = "Zone3",
        Name = "Tropical Garden",
        Cost = 5000,
        ValueMultiplier = 6,
        RespawnTime = 4.5,
        ThemeColor = Color3.fromRGB(40, 210, 160),
        GrassColor = Color3.fromRGB(30, 185, 130),
        GatePosition = Vector3.new(-150, 0, 0),
        CenterPosition = Vector3.new(-250, 0, 0)
    },
    [4] = {
        Id = 4,
        Key = "Zone4",
        Name = "Royal Gardens",
        Cost = 25000,
        ValueMultiplier = 15,
        RespawnTime = 5.0,
        ThemeColor = Color3.fromRGB(160, 90, 230),
        GrassColor = Color3.fromRGB(130, 70, 190),
        GatePosition = Vector3.new(0, 0, 220),
        CenterPosition = Vector3.new(0, 0, 320)
    },
    [5] = {
        Id = 5,
        Key = "Zone5",
        Name = "Industrial Grounds",
        Cost = 100000,
        ValueMultiplier = 40,
        RespawnTime = 5.5,
        ThemeColor = Color3.fromRGB(240, 140, 40),
        GrassColor = Color3.fromRGB(180, 130, 50),
        GatePosition = Vector3.new(200, 0, 220),
        CenterPosition = Vector3.new(300, 0, 320)
    },
    [6] = {
        Id = 6,
        Key = "Zone6",
        Name = "Magical Grassland",
        Cost = 500000,
        ValueMultiplier = 100,
        RespawnTime = 6.0,
        ThemeColor = Color3.fromRGB(60, 230, 255),
        GrassColor = Color3.fromRGB(50, 190, 240),
        GatePosition = Vector3.new(-200, 0, 220),
        CenterPosition = Vector3.new(-300, 0, 320)
    }
}

-- Grass varieties
GameConfig.GrassVarieties = {
    Normal = {
        Name = "Normal Grass",
        Multiplier = 1,
        Weight = 75,
        ColorMod = Color3.fromRGB(0, 0, 0),
        Particle = false
    },
    Thick = {
        Name = "Thick Grass",
        Multiplier = 2,
        Weight = 16,
        ColorMod = Color3.fromRGB(20, -20, -10),
        Particle = false
    },
    Golden = {
        Name = "Golden Grass",
        Multiplier = 6,
        Weight = 7,
        ColorOverride = Color3.fromRGB(255, 215, 30),
        Particle = "GoldSparkles",
        Announce = false
    },
    Magical = {
        Name = "Rainbow Grass",
        Multiplier = 20,
        Weight = 2,
        ColorOverride = Color3.fromRGB(255, 80, 230),
        Particle = "RainbowGlow",
        Announce = true
    }
}

-- Pets system
GameConfig.Pets = {
    Rabbit = {
        Id = "Rabbit",
        Name = "Little Rabbit",
        Rarity = "Common",
        Chance = 50,
        CoinBonus = 0.20,
        SpeedBonus = 0.10,
        CapacityBonus = 0,
        Color = Color3.fromRGB(240, 230, 220)
    },
    GardenCat = {
        Id = "GardenCat",
        Name = "Garden Cat",
        Rarity = "Uncommon",
        Chance = 30,
        CoinBonus = 0.40,
        SpeedBonus = 0.15,
        CapacityBonus = 0.10,
        Color = Color3.fromRGB(230, 160, 80)
    },
    GoldenBee = {
        Id = "GoldenBee",
        Name = "Golden Bee",
        Rarity = "Rare",
        Chance = 14,
        CoinBonus = 0.75,
        SpeedBonus = 0.20,
        CapacityBonus = 0.25,
        Color = Color3.fromRGB(255, 210, 40)
    },
    GrassDragon = {
        Id = "GrassDragon",
        Name = "Grass Dragon",
        Rarity = "Epic",
        Chance = 5,
        CoinBonus = 1.50,
        SpeedBonus = 0.30,
        CapacityBonus = 0.50,
        Color = Color3.fromRGB(60, 220, 110)
    },
    MagicalDeer = {
        Id = "MagicalDeer",
        Name = "Magical Deer",
        Rarity = "Legendary",
        Chance = 1,
        CoinBonus = 3.00,
        SpeedBonus = 0.50,
        CapacityBonus = 1.00,
        Color = Color3.fromRGB(180, 100, 255)
    }
}

GameConfig.EggCost = 1000
GameConfig.MaxEquippedPets = 3

-- Quests
GameConfig.Quests = {
    [1] = {
        Id = 1,
        Title = "First Harvest",
        Description = "Cut 50 pieces of grass",
        Type = "CutGrass",
        Target = 50,
        RewardCoins = 350
    },
    [2] = {
        Id = 2,
        Title = "Yard Master",
        Description = "Cut 250 pieces of grass",
        Type = "CutGrass",
        Target = 250,
        RewardCoins = 1500
    },
    [3] = {
        Id = 3,
        Title = "Cash in the Bag",
        Description = "Sell collected grass 5 times",
        Type = "SellTimes",
        Target = 5,
        RewardCoins = 800
    },
    [4] = {
        Id = 4,
        Title = "Golden Sight",
        Description = "Cut 3 Golden Grass patches",
        Type = "CutGolden",
        Target = 3,
        RewardCoins = 4000
    },
    [5] = {
        Id = 5,
        Title = "Upgraded Lawn Care",
        Description = "Purchase 3 character upgrades",
        Type = "BuyUpgrades",
        Target = 3,
        RewardCoins = 2500
    },
    [6] = {
        Id = 6,
        Title = "Big Earner",
        Description = "Accumulate 10,000 total coins earned",
        Type = "TotalCoins",
        Target = 10000,
        RewardCoins = 6000
    }
}

-- Daily Rewards (7-day track)
GameConfig.DailyRewards = {
    [1] = { Day = 1, Coins = 500, Pet = nil },
    [2] = { Day = 2, Coins = 1500, Pet = nil },
    [3] = { Day = 3, Coins = 4000, Pet = nil },
    [4] = { Day = 4, Coins = 10000, Pet = nil },
    [5] = { Day = 5, Coins = 25000, Pet = nil },
    [6] = { Day = 6, Coins = 75000, Pet = nil },
    [7] = { Day = 7, Coins = 250000, Pet = "Rabbit" }
}

-- Rebirth configuration
GameConfig.Rebirth = {
    BaseCost = 100000,
    CostMultiplier = 2.5,
    MultiplierPerRebirth = 1.0, -- +100% per rebirth (Rebirth 1 = 2x, Rebirth 2 = 3x)
    RebirthPointPerLevel = 1
}

return GameConfig
