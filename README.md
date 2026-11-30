# 🌱 LAWN LEGENDS: GRASS TO CASH

A complete, high-fidelity, multiplayer Roblox simulator experience built from scratch. Cut grass, fill your backpack, sell at the central market, upgrade equipment, unlock 6 themed biomes, hatch pets, complete quests, and rebirth to become the ultimate lawn legend!

[![Lawn Legends Banner](media/game_banner.svg)](media/GAME_SHOWCASE_AND_TRAILER.md)

---

## 🎮 PLAY IMMEDIATELY (ONE-CLICK LAUNCH)

The complete game is bundled and compiled into a standalone place file:
- **Playable Place File**: [`LawnLegends.rbxlx`](file:///E:/Roblox/LawnLegends.rbxlx)
- **Direct Studio Launch**: Double-click `LawnLegends.rbxlx` on Windows or select **File > Open from File...** inside Roblox Studio.
- **Rojo Build**: Run `rojo build -o LawnLegends.rbxlx` or `rojo serve` to sync live code changes!

---

## 🎬 MEDIA, TRAILER & SHOWCASE

- **Trailer & Video Storyboard**: See [`media/GAME_SHOWCASE_AND_TRAILER.md`](file:///E:/Roblox/media/GAME_SHOWCASE_AND_TRAILER.md) for the 60-second official video trailer script, shot-by-shot timestamps, YouTube/TikTok SEO tags, and audio cues.
- **Master Asset Catalog**: See [`media/ASSETS_AND_AUDIO_CATALOG.md`](file:///E:/Roblox/media/ASSETS_AND_AUDIO_CATALOG.md) for full specs on all 10 tools, 8 backpacks, 5 companion pets, 6 biomes, 12 audio tracks/SFX, and 300+ grass clumps.
- **Game Icon**: [`media/game_icon.svg`](file:///E:/Roblox/media/game_icon.svg) (512x512 high-resolution icon)
- **Game Banner**: [`media/game_banner.svg`](file:///E:/Roblox/media/game_banner.svg) (1920x1080 promotional wallpaper)

---

## 🕹️ CORE GAMEPLAY LOOP

1. **Spawn in the Hub**: Arrive at the Cobblestone Plaza equipped with Starter Scissors and a Starter Backpack (25 Grass Capacity).
2. **Cut Grass**: Target nearby grass clumps. Grass shrinks smoothly, awards cut grass units, emits leaf particles and floating text, and regrows automatically over time.
3. **Backpack Fill Feedback**: Backpack storage updates dynamically with color-coded fill bars and sound feedback; collection stops when full.
4. **Sell Station**: Step onto the glowing Sell Station pad in the Hub to cash in your harvest for coins with floating `+X Coins` popups!
5. **Shop & Upgrades**:
   - Buy from 10 tiers of cutting equipment (from scissors to the Ultimate Lawn Machine).
   - Upgrade across 8 backpack tiers (from 25 up to 20,000 capacity).
   - Purchase 5 permanent stat upgrades: Movement Speed, Backpack Capacity, Cutting Speed, Cutting Power, and Cutting Range.
6. **Biomes & Zones**: Unlock 6 distinct themed zones with unique grass varieties (Normal, Thick, Golden, Magical Rainbow) and higher harvest multipliers.
7. **Hatch & Equip Pets**: Hatch rare pets (Rabbit, Garden Cat, Golden Bee, Grass Dragon, Magical Deer) with passive coin and grass multipliers that orbit your character.
8. **Quests & Daily Rewards**: 7-day login streak rewards + dynamic quest tracking for cuts, earnings, and upgrades.
9. **Rebirth Prestige**: Reset coins and basic tools to earn Rebirth Points and permanent global multipliers!

---

## 🗺️ PROCEDURAL WORLD & MAP ARCHITECTURE

The entire world is built dynamically on startup by `MapService.luau` and anchored in `Workspace.Map`:

### Central Hub Plaza
- **Cobblestone Plaza**: 160x160 stud central plaza with slate stone curbs, decorative lanterns, and planter boxes.
- **SpawnLocation**: Centered at `(0, 1.5, -35)` with team neutral spawn and glowing welcoming billboard.
- **Centerpiece Fountain**: Multi-tiered marble fountain topped with a rotating golden Grass Trophy and ambient water glass.
- **Grass Selling Station**: 18x18 stud glowing circular neon pad with continuous upward light beams and particle bursts.
- **7 Interactive Kiosks**:
  - `Tool Shop` (`KioskTag = "Shop"`) – Red awning kiosk with tools display & ProximityPrompt.
  - `Backpack Shop` (`KioskTag = "Shop"`) – Blue awning kiosk with backpack display & ProximityPrompt.
  - `Stat Upgrades` (`KioskTag = "Upgrades"`) – Emerald green kiosk with upgrade console & ProximityPrompt.
  - `Pet Eggs` (`KioskTag = "Pets"`) – Royal purple & gold kiosk with floating golden egg display & ProximityPrompt.
  - `Quest Board` (`KioskTag = "Quests"`) – Rustic wooden billboard with parchment posters & ProximityPrompt.
  - `Daily Rewards Pedestal` (`KioskTag = "Daily"`) – Golden treasure chest display & ProximityPrompt.
  - `Rebirth Shrine` (`KioskTag = "Rebirth"`) – Obsidian & neon cyan crystalline obelisk & ProximityPrompt.
- **Live 3D In-World Leaderboards**:
  - `Leaderboard_Grass`: Real-time ranking of top grass cut with SurfaceGui display.
  - `Leaderboard_Coins`: Real-time ranking of top coin earners with SurfaceGui display.
- **Interactive NPCs**:
  - `Gardener Bob`: Tool specialist with custom stylized model & ProximityPrompt.
  - `Farmer Joe`: Seed & zone guru with custom stylized model & ProximityPrompt.
  - `Manager Chloe`: Upgrades director with custom stylized model & ProximityPrompt.

### 6 Themed Biomes
| Zone | Name | Cost | Center Position | Theme & Grass Varieties | Multipliers |
|---|---|---|---|---|---|
| **1** | **Starter Garden** | Free | `(0, 0, 75)` | Soft green meadow, oak trees, fences, Normal Grass | 1x |
| **2** | **Countryside Fields** | 500 Coins | `(250, 0, 0)` | Windmills with rotating blades, wheat stalks, hay bales | 2.5x |
| **3** | **Tropical Garden** | 5,000 Coins | `(-250, 0, 0)` | Amber sand dunes, acacia trees, layered sandstone cliffs | 6x |
| **4** | **Royal Gardens** | 25,000 Coins | `(0, 0, 320)` | Deep slate turf, glowing bioluminescent mushrooms, weeping willows | 15x |
| **5** | **Industrial Grounds** | 100,000 Coins | `(300, 0, 320)` | Violet marble platform, giant amethyst crystal spires | 40x |
| **6** | **Magical Grassland** | 500,000 Coins | `(-300, 0, 320)` | Deep space neon obsidian, floating meteoroids, rainbow star grass | 100x |

---

## ⚡ 16 CORE & GAMEPLAY SERVICES

Located in `src/ServerScriptService/Services`:
1. `NetworkService`: Auto-initializes all 16 RemoteEvents and RemoteFunctions in `ReplicatedStorage.Remotes`.
2. `AssetBuilderService`: Procedurally synthesizes all 10 3D Tools, 8 Backpacks, and 5 Companion Pets in `ReplicatedStorage.Assets`.
3. `MapService`: Builds the Hub, 6 Biomes, and 300+ interactive grass clumps in `Workspace.Map`.
4. `AtmosphereService`: Configures realistic lighting, bloom, sun rays, color grading, and stylized skybox.
5. `DataService`: Manages player profiles with automatic DataStore persistence and session caching.
6. `EquipmentService`: Handles dynamic equipping, welds, and character speed updates.
7. `GrassService`: Manages grass cutting calculations, backpack limits, respawn timers, and rare grass events.
8. `SellingService`: Handles grass-to-coin conversions and floating popup rewards.
9. `ShopService`: Validates purchases for tools, backpacks, and equipment.
10. `UpgradeService`: Manages 5 character stat upgrades (Speed, Capacity, Cutting Speed, Power, Range).
11. `ZoneService`: Manages zone gating, coin unlocking, and fast-travel ReturnPads.
12. `PetService`: Controls egg hatching RNG, pet inventory, and stat multiplier attachments.
13. `DailyRewardService`: Tracks 7-day login streaks and consecutive reward claims.
14. `QuestService`: Generates dynamic harvest and coin earning objectives.
15. `RebirthService`: Handles prestige progression, stat resets, and permanent multiplier buffs.
16. `LeaderboardService`: Continuously computes and renders global leaderboard rankings on 3D in-game displays.
