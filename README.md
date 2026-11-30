# 🌱 LAWN LEGENDS: GRASS TO CASH

A complete, high-fidelity, multiplayer Roblox simulator experience built from scratch. Cut grass, fill your backpack, sell at the central market, upgrade equipment, unlock 6 themed biomes, hatch pets, complete quests, and rebirth to become the ultimate lawn legend!

---

## 🎮 CORE GAMEPLAY LOOP

1. **Spawn in the Hub**: Arrive at the Cobblestone Plaza equipped with Starter Scissors and a Starter Backpack (25 Grass Capacity).
2. **Cut Grass**: Target nearby grass clumps. Grass shrinks, awards cut grass units, emits leaf particles and floating text, and regrows automatically over time.
3. **Backpack Fill Feedback**: Backpack storage updates dynamically with color-coded fill bars and sound feedback; collection stops when full.
4. **Sell Station**: Step onto the glowing Sell Station pad in the Hub to cash in your harvest for coins with floating `+X Coins` popups!
5. **Shop & Upgrades**:
   - Buy from 10 tiers of cutting equipment (from scissors to the Ultimate Lawn Machine).
   - Upgrade across 8 backpack tiers (from 25 up to 10,000 capacity).
   - Purchase 5 permanent stat upgrades: Movement Speed, Backpack Capacity, Cutting Speed, Cutting Power, and Cutting Range.
6. **Biomes & Zones**: Unlock 6 distinct themed zones with unique grass varieties (Normal, Thick, Golden, Magical Rainbow) and higher harvest multipliers.
7. **Hatch & Equip Pets**: Hatch rare pets (Rabbit, Garden Cat, Golden Bee, Grass Dragon, Magical Deer) with passive coin and grass multipliers that orbit your character.
8. **Quests & Daily Rewards**: 7-day login streak rewards + dynamic quest tracking for cuts, earnings, and upgrades.
9. **Rebirth Prestige**: Reset coins and basic tools to earn Rebirth Points and permanent global multipliers!

---

## 🗺️ WORLD & MAP ARCHITECTURE

The entire world is built procedurally and anchored in `Workspace.Map`:

### Central Hub
- **Cobblestone Plaza**: 160x160 stud central plaza with stone curbs, lampposts, and decorative planters.
- **SpawnLocation**: Centered with welcome billboard.
- **Centerpiece Fountain**: Multi-tiered marble fountain topped with a rotating golden Grass Trophy.
- **Grass Selling Station**: 18x18 stud glowing circular selling pad with continuous neon beam effects and particle emitters.
- **Interactive Kiosks**:
  - `Tool Shop` (Red awning kiosk with tools display)
  - `Backpack Shop` (Blue awning kiosk with backpack display)
  - `Stat Upgrades` (Emerald green kiosk with upgrade console)
  - `Pet Eggs` (Purple & Gold kiosk with floating golden egg display)
  - `Quest Board` (Rustic wooden billboard with parchment posters)
  - `Daily Rewards Pedestal` (Golden treasure chest display)
  - `Rebirth Shrine` (Obsidian & neon cyan crystalline obelisk)
- **Live Leaderboards**:
  - `Leaderboard_Grass`: Real-time ranking of top grass cut.
  - `Leaderboard_Coins`: Real-time ranking of top coin earners.
- **NPCs**:
  - `Gardener Bob`: Tool specialist with custom stylized model & proximity prompt.
  - `Farmer Joe`: Seed & zone guru with custom stylized model & proximity prompt.
  - `Manager Chloe`: Upgrades director with custom stylized model & proximity prompt.

### 6 Themed Zones
| Zone | Name | Cost | Theme & Grass Varieties | Multipliers |
|---|---|---|---|---|
| **1** | **Starter Garden** | Free | Green manicured lawn, picket fences, Normal Grass (1x) | 1x Coins / 1x Grass |
| **2** | **Countryside Fields** | 500 Coins | Golden-green meadows, hay bales, Thick Grass (2x) | 2x Coins / 1.5x Grass |
| **3** | **Tropical Garden** | 5,000 Coins | Emerald palms, exotic florals, Exotic Grass (3x) | 3x Coins / 2x Grass |
| **4** | **Royal Gardens** | 25,000 Coins | Indigo manicured hedge mazes, marble columns, Premium Blue Grass (5x) | 5x Coins / 3x Grass |
| **5** | **Industrial Grounds** | 100,000 Coins | Heavy asphalt turf, hazard stripes, Industrial Turf (8x) | 8x Coins / 4x Grass |
| **6** | **Magical Grassland** | 500,000 Coins | Cosmic floating crystal ruins, neon cyan Rainbow Grass (15x) | 15x Coins / 6x Grass |

*Each zone features an unlock barrier arch with coin price display, collision gating, and a fast-travel return pad back to the Hub.*

---

## ✂️ EQUIPMENT & PROGRESSION

### 10 Cutting Tools (`ReplicatedStorage.Assets.Tools`)
1. **Basic Scissors** (Starter / Free) – 1 Power, 10 Range, 0.4s Cooldown
2. **Garden Shears** (150 Coins) – 2 Power, 11 Range, 0.35s Cooldown
3. **Grass Sickle** (600 Coins) – 4 Power, 12 Range, 0.3s Cooldown
4. **Manual Push Mower** (2,500 Coins) – 8 Power, 14 Range, 0.25s Cooldown
5. **Electric Lawn Mower** (10,000 Coins) – 16 Power, 16 Range, 0.22s Cooldown
6. **Gas-Powered Mower** (40,000 Coins) – 35 Power, 18 Range, 0.18s Cooldown
7. **Riding Lawn Mower** (150,000 Coins) – 75 Power, 22 Range, 0.15s Cooldown
8. **Professional Zero-Turn** (600,000 Coins) – 160 Power, 26 Range, 0.12s Cooldown
9. **Industrial Mower** (2,500,000 Coins) – 350 Power, 30 Range, 0.1s Cooldown
10. **Ultimate Lawn Machine** (10,000,000 Coins) – 800 Power, 36 Range, 0.08s Cooldown

### 8 Backpacks (`ReplicatedStorage.Assets.Backpacks`)
1. **Small Starter Bag** – 25 Capacity (Starter)
2. **Garden Backpack** – 75 Capacity (100 Coins)
3. **Collector Backpack** – 200 Capacity (450 Coins)
4. **Large Grass Bag** – 500 Capacity (1,800 Coins)
5. **Professional Backpack** – 1,200 Capacity (7,500 Coins)
6. **Industrial Grass Container** – 3,000 Capacity (30,000 Coins)
7. **Mega Grass Tank** – 7,500 Capacity (120,000 Coins)
8. **Ultimate Grass Storage** – 20,000 Capacity (500,000 Coins)

### Dedicated Upgrades Shop
- **Movement Speed**: Increases base walkspeed from 16 up to 32 studs/sec.
- **Backpack Capacity**: Adds flat bonus capacity to any equipped backpack.
- **Cutting Speed**: Reduces tool swing cooldown by up to 45%.
- **Cutting Power**: Adds bonus grass collection multiplier per cut.
- **Cutting Range**: Increases effective cutting radius by up to +15 studs.

---

## 🐾 PETS SYSTEM (`ReplicatedStorage.Assets.Pets`)
Hatch mystery eggs at the Pet Kiosk (500 Coins):
- **Rabbit** (Common, 45%): +0.15x Coins, +0.1x Grass
- **Garden Cat** (Uncommon, 30%): +0.35x Coins, +0.25x Grass
- **Golden Bee** (Rare, 15%): +0.75x Coins, +0.5x Grass
- **Grass Dragon** (Epic, 8%): +1.5x Coins, +1.0x Grass
- **Magical Deer** (Legendary, 2%): +3.0x Coins, +2.5x Grass

Equip up to 3 pets simultaneously. Equipped pets float, bob, and orbit smoothly behind the player's character with gentle spring physics.

---

## 🏆 RETENTION & REPLAYABILITY

### 1. Daily Login Rewards (7-Day Streak)
- Day 1: 500 Coins
- Day 2: 1,500 Coins
- Day 3: 4,000 Coins
- Day 4: 10,000 Coins
- Day 5: 25,000 Coins
- Day 6: 60,000 Coins
- Day 7: 150,000 Coins + Free Legendary Pet Egg!
*(20-hour reset cooldown with timer display)*

### 2. Quests System
- First Trim: Cut 50 Grass (+250 Coins)
- Market Day: Sell 100 Grass (+350 Coins)
- Yard Master: Cut 300 Grass (+1,000 Coins)
- Expansion: Unlock Zone 2 (+1,500 Coins)
- Tool Collector: Own 3 different tools (+2,000 Coins)
- Big Spender: Earn 5,000 Total Coins (+2,500 Coins)
- Speed Demon: Upgrade Speed 3 times (+3,000 Coins)
- Grass Mogul: Cut 1,000 Grass (+5,000 Coins)

### 3. Rebirth Prestige System
- Requirement: 100,000 Coins + 2,500 Total Grass Cut.
- Resets: Current Coins (back to 0), equipped tool (back to Starter Scissors).
- Retains: All unlocked Zones, Backpacks, Pets, and Permanent Upgrades!
- Awards: +1 Rebirth count, +1 Rebirth Point, +50% Permanent Sell Multiplier per rebirth.

---

## 💻 CODEBASE ARCHITECTURE

Clean client-server separation with complete server-side authority:

```
ReplicatedStorage/
├── Config/
│   └── GameConfig.luau               -- Complete game balance, tools, backpacks, pets, quests, zones
├── Modules/
│   ├── FormatNumber.luau             -- K/M/B/T number formatting
│   └── SoundManager.luau             -- Universal Roblox asset audio player
├── Remotes/                          -- RemoteEvents & RemoteFunctions
└── Assets/
    ├── Tools/ (10 models)            -- Welded 3D tool models
    ├── Backpacks/ (8 models)         -- Welded 3D backpack models
    └── Pets/ (5 models)              -- Welded 3D pet models

ServerScriptService/
├── ServerMain.server.luau            -- Master server lifecycle bootstrap
└── Services/
    ├── DataService.luau              -- DataStore with mock fallback & autosave
    ├── EquipmentService.luau         -- Tool & backpack physical attachment + walkspeed
    ├── GrassService.luau             -- Range validation, grass cutting & regrowth loop
    ├── SellingService.luau           -- Sell pad triggers, multiplier calculations & coin rewards
    ├── ShopService.luau              -- Tool & backpack purchases and equipping
    ├── UpgradeService.luau           -- Stat upgrades verification & balance
    ├── ZoneService.luau              -- Zone unlocking and barrier gating
    ├── PetService.luau               -- Weighted egg hatching & inventory
    ├── DailyRewardService.luau       -- 7-day reward streak & timer
    ├── QuestService.luau             -- Dynamic quest tracking & claiming
    ├── RebirthService.luau           -- Prestige verification & perk application
    └── LeaderboardService.luau       -- Real-time surface leaderboards

StarterPlayer/StarterPlayerScripts/
├── ClientMain.client.luau            -- Client controller initialization & barrier collision
└── Controllers/
    ├── DataController.luau           -- Local state cache & server sync
    ├── ToolController.luau           -- Auto-cut holding, target finding & swing animations
    ├── GrassClientEffects.luau       -- Smooth shrink/regrow animations, particles & floaters
    ├── PetClientController.luau      -- Dynamic 3D pet orbiting and bobbing
    └── UIController.luau             -- Complete multi-device HUD & 7 animated modals
```

---

## 📱 CONTROLS & COMPATIBILITY

- **PC**:
  - `Click` / `Hold Left Click`: Cut grass continuously.
  - `Space` / `E` / `F`: Alternative cutting keybinds.
  - `1-7`: Hotkeys to toggle menus.
  - `WASD` / `Arrow Keys`: Move character.
- **Mobile & Tablet**:
  - Large tactile **"✂️ CUT"** button on bottom-right screen with touch ripple effect.
  - Tap any grass clump to target and harvest.
  - Dedicated side-menu drawer buttons formatted for touch screens.
  - Scrolling frames with touch drag support.
