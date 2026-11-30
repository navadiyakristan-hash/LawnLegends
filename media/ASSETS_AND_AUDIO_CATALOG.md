# 📦 LAWN LEGENDS: ASSETS, MAP & AUDIO MASTER CATALOG

This document lists every 3D model, map structure, audio track, sound effect, and visual asset included in **Lawn Legends: Grass to Cash**.

---

## ✂️ 1. 3D TOOLS & EQUIPMENT (10 TIERS)

All 3D tool models are procedurally synthesized with custom handles, blades, bodies, and welds in `ReplicatedStorage.Assets.Tools`:

| ID | Tool Name | Model Name | Power | Cooldown | Range | Price | Material & Visual Details |
| :---: | :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| **1** | Basic Scissors | `Scissors` | 1 | 0.55s | 9 studs | Free | Chrome steel dual-blades with red plastic finger loops. |
| **2** | Garden Shears | `Shears` | 2 | 0.48s | 10 studs | 150 Coins | Heavy-duty red grips with diamond plate carbon cutters. |
| **3** | Grass Sickle | `Sickle` | 5 | 0.42s | 12 studs | 600 Coins | Polished oak wooden handle with curved silver neon blade. |
| **4** | Manual Push Mower | `PushMower` | 12 | 0.38s | 14 studs | 2,500 Coins | Dual steel shafts, cyan cutting deck, rubber side wheels. |
| **5** | Electric Mower | `ElectricMower` | 28 | 0.32s | 16 studs | 9,000 Coins | Lime green aerodynamic chassis, glowing blue lithium battery core. |
| **6** | Gas-Powered Mower | `GasMower` | 65 | 0.28s | 19 studs | 30,000 Coins | Industrial safety orange deck, cast-iron engine block, chrome exhaust. |
| **7** | Riding Lawn Mower | `RidingMower` | 150 | 0.24s | 22 studs | 100,000 Coins | Red sports tractor chassis, cushioned black seat, front grill. |
| **8** | Zero-Turn Pro Mower | `ZeroTurnMower` | 350 | 0.20s | 26 studs | 350,000 Coins | Gold diamond-plate body, dual steering levers, triple-blade deck. |
| **9** | Industrial Harvester | `IndustrialMower` | 800 | 0.16s | 30 studs | 1,200,000 Coins | Titanium purple body, dual rotating harvester drums, turbine vents. |
| **10** | Ultimate Lawn Machine | `UltimateMachine` | 2,000 | 0.12s | 36 studs | 5,000,000 Coins | Anti-gravity cosmic crystal core, levitating cyan plasma rings. |

---

## 🎒 2. 3D BACKPACKS & CONTAINERS (8 TIERS)

All backpacks attach dynamically to the player's upper torso with welds in `ReplicatedStorage.Assets.Backpacks`:

| Tier | Name | Capacity | Cost | Visual Appearance |
| :---: | :--- | :---: | :---: | :--- |
| **1** | Small Starter Bag | 25 | Free | Rustic brown leather pouch with shoulder straps. |
| **2** | Garden Backpack | 75 | 120 Coins | Sturdy forest-green canvas backpack with buckle fasteners. |
| **3** | Collector Backpack | 200 | 500 Coins | Cobalt-blue reinforced explorer pack with side pockets. |
| **4** | Large Grass Bag | 500 | 1,800 Coins | Heavy-duty golden canvas woven sack with rope bindings. |
| **5** | Professional Backpack | 1,200 | 6,500 Coins | Crimson red hydraulic compression pack with pressure gauge. |
| **6** | Industrial Container | 3,000 | 25,000 Coins | Deep purple titanium pressurized canister with neon indicator light. |
| **7** | Mega Grass Tank | 7,500 | 100,000 Coins | Golden yellow hyper-dense canister with dual rotating energy bands. |
| **8** | Ultimate Grass Storage | 20,000 | 450,000 Coins | Glowing cyan quantum singularity core with infinite vortex aura. |

---

## 🐾 3. 3D COMPANION PETS (5 PETS)

Pets follow the player in an orbit path via `PetClientController` and award passive harvest and coin multipliers:

| Pet Name | Rarity | Chance | Multipliers | 3D Visual Appearance |
| :--- | :---: | :---: | :---: | :--- |
| **Rabbit** | Common | 50% | +15% Coins, +10% Capacity | Soft white bunny with pink inner ears and fluffy tail. |
| **Garden Cat** | Uncommon | 30% | +35% Coins, +25% Grass | Calico orange & white kitty with pointed ears and curved tail. |
| **Golden Bee** | Rare | 14% | +80% Coins, +60% Grass | Black & gold striped bee with translucent glass wings and stinger. |
| **Grass Dragon** | Epic | 5% | +180% Coins, +120% Grass | Emerald green winged dragon with golden horns and leaf particles. |
| **Magical Deer** | Legendary | 1% | +400% Coins, +300% Grass | Luminescent violet stag with cyan crystal antlers and starry halo. |

---

## 🗺️ 4. THEMED MAP BIOMES (6 ZONES)

| Zone | Name | Center Position | Cost | Multiplier | Scenery & Environment Props |
| :---: | :--- | :---: | :---: | :---: | :--- |
| **1** | Starter Garden | `(0, 0, 75)` | Free | 1x | Oak trees, flower clusters, wooden fences, lush meadow. |
| **2** | Countryside Fields | `(250, 0, 0)` | 500 | 2.5x | Windmill towers with rotating blades, wheat stalks, hay bales. |
| **3** | Tropical Garden | `(-250, 0, 0)` | 5,000 | 6x | Amber sand dunes, acacia trees, layered sandstone mesa cliffs. |
| **4** | Royal Gardens | `(0, 0, 320)` | 25,000 | 15x | Bioluminescent mushrooms with glowing caps, weeping willow trees. |
| **5** | Industrial Grounds | `(300, 0, 320)` | 100,000 | 40x | Deep violet marble platforms, giant amethyst crystal spires. |
| **6** | Magical Grassland | `(-300, 0, 320)` | 500,000 | 100x | Deep space neon obsidian, floating meteoroids, cosmic rainbow auras. |

---

## 🎵 5. AUDIO & SOUND DESIGN (12 TRACKS & SFX)

Managed centrally through `ReplicatedStorage.Modules.SoundManager`:

| Sound Name | Audio ID / Path | Volume | Trigger Event / Use Case |
| :--- | :--- | :---: | :--- |
| `BackgroundMusic` | `rbxassetid://1843404009` | 0.25 (Looped) | Peaceful, uplifting simulator background melody. |
| `CutGrass` | `rbxasset://sounds/action_swipe.mp3` | 0.50 | Standard grass blade cut swish (modulated ±5% pitch). |
| `CutGrass2` | `rbxasset://sounds/action_swipe.mp3` | 0.50 | Alternate cut swish for variety. |
| `CutHeavy` | `rbxasset://sounds/action_swipe.mp3` | 0.60 | Heavy industrial mower blade whoosh. |
| `SellChime` | `rbxasset://sounds/electronicpingshort.wav` | 0.55 | Stepping onto the central Hub Sell Pad. |
| `BuyUpgrade` | `rbxasset://sounds/button_press.mp3` | 0.50 | Purchasing a stat boost or new equipment in Shop. |
| `DailyReward` | `rbxasset://sounds/bell.wav` | 0.65 | Claiming the 7-day daily login streak chest. |
| `QuestComplete` | `rbxasset://sounds/bell.wav` | 0.70 | Completing a harvest or coin quest goal. |
| `HatchEgg` | `rbxasset://sounds/electronicpingshort.wav` | 0.60 | Egg cracking and revealing a companion pet. |
| `RebirthFanfare` | `rbxasset://sounds/victory.mp3` | 0.75 | Prestiging at the Rebirth Shrine. |
| `UnlockZone` | `rbxasset://sounds/bell.wav` | 0.65 | Paying coins to shatter a zone barrier. |
| `ButtonClick` | `rbxasset://sounds/button_press.mp3` | 0.40 | Clicking any UI modal, tab, or menu button. |
