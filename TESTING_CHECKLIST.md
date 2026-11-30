# 📋 LAWN LEGENDS: TESTING & VERIFICATION CHECKLIST

This checklist covers all systems in **Lawn Legends: Grass to Cash** to ensure bug-free gameplay.

---

## 1. Character Spawning & Starter Gear
- [x] Player spawns at central Hub `SpawnLocation`.
- [x] Starter tool (`Basic Scissors`) attaches to player's `RightHand`.
- [x] Starter backpack (`Small Starter Bag`) attaches to player's `UpperTorso`.
- [x] Base WalkSpeed is set to 16 studs/s.
- [x] HUD displays `🎒 0 / 25 Grass`, `Coins: 0`, `Rebirths: 0`, `Equipped: Basic Scissors`.

## 2. Grass Cutting Mechanics
- [x] Clicking or holding Left Click / pressing Space/E/F targets nearest grass clump.
- [x] Cutting animation plays (arm swing / tool thrust).
- [x] Grass clump shrinks and awards grass units based on grass variety and player multipliers.
- [x] Floating text shows `+X Grass` at the clump location with leaf particle burst.
- [x] Grass sound plays with varied pitch.
- [x] Grass clump automatically regrows smoothly to full size after its respawn delay.
- [x] Grass cannot be cut through zone boundaries or beyond tool range.

## 3. Backpack Storage & Limit
- [x] Backpack capacity meter updates with smooth tween animation.
- [x] Meter changes color from Green (0-50%) -> Yellow (50-85%) -> Orange (85-99%) -> Red (100%).
- [x] When capacity is reached, collection stops and toast notification warns: `"Backpack Full! Visit the Selling Station in the Hub."`
- [x] Backpack model visually scales slightly or shows fullness.

## 4. Selling Station
- [x] Stepping onto `SellStationPad` in the Hub automatically sells all held grass.
- [x] Sell remote triggers server verification of grass amount and zone/rebirth/pet multipliers.
- [x] Backpack is emptied to 0.
- [x] Coins are added to player balance with a satisfying `+X Coins` floating text and chime sound.
- [x] Stats (`TotalGrassCut`, `TotalCoinsEarned`, `TotalSales`) update in DataStore.

## 5. Shop System (Tools & Backpacks)
- [x] Approaching `Tool Shop` kiosk or clicking `Shop` menu opens Tool Shop tab.
- [x] Preview card shows 3D stats (Power, Range, Cooldown, Price, Unlock Status).
- [x] Purchasing deducts coins and equips the tool immediately.
- [x] Equipping updates character model in real time (old tool removed, new tool welded).
- [x] Approaching `Backpack Shop` kiosk or clicking Backpack tab lists all 8 backpacks.
- [x] Purchasing new backpack updates character backpack mesh and max capacity immediately.
- [x] Already owned items show `"EQUIP"` button; equipped item shows green `"EQUIPPED"` state.

## 6. Upgrades System
- [x] Opening Upgrade menu shows 5 stat categories: Speed, Capacity, Cutting Speed, Cutting Power, Range.
- [x] Each stat displays current level, current bonus, next level preview, and coin price.
- [x] Purchasing Movement Speed immediately updates player `Humanoid.WalkSpeed` (e.g. 16 -> 18).
- [x] Purchasing Capacity immediately increases maximum grass storage.
- [x] Max level reached shows `"MAXED"` banner.

## 7. Zone Unlocking & Biome Progression
- [x] Zone 1 is free and open by default.
- [x] Zones 2-6 have barrier arches with price labels and collision gating.
- [x] Attempting to walk through a locked zone barrier is blocked (`CanCollide = true`).
- [x] Interacting with zone barrier or Teleport menu allows purchasing zone unlock.
- [x] Unlocking deducts coins and sets barrier `CanCollide = false` instantly for that player.
- [x] Return teleport pads inside each zone instantly teleport player back to Hub spawn.

## 8. Pet System (Hatching, Inventory & 3D Following)
- [x] Interacting with Pet Kiosk or pressing Pet menu displays Egg Hatching modal.
- [x] Hatching for 500 Coins rolls a pet based on weighted drop chances.
- [x] Hatching animation displays received pet rarity and name.
- [x] Pet inventory displays owned pets with equip/unequip toggles (up to 3 equipped).
- [x] Equipped pets float in 3D around the player character, bobbing up and down.
- [x] Pet coin and grass multipliers stack and apply to all harvests and sales.

## 9. Quests System
- [x] Quest Board kiosk in Hub displays active quests with progress bars.
- [x] Cutting grass, selling, upgrading, and unlocking zones live-updates quest progress.
- [x] Completed quests display a green `"CLAIM"` button.
- [x] Claiming awards bonus coins and fires congratulatory notification.

## 10. Daily Rewards
- [x] Daily Rewards pedestal displays 7-day reward streak track.
- [x] Players can claim Day 1 reward immediately on first join.
- [x] Claiming puts reward on a 20-hour cooldown timer.
- [x] Day 7 grants a massive coin jackpot + free legendary egg.

## 11. Rebirth System
- [x] Rebirth Shrine obelisk in Hub allows prestiging once criteria are met (100k Coins + 2.5k Grass).
- [x] Modal warns what is reset (Coins, basic tool) and what is kept (Upgrades, Backpacks, Pets, Zones).
- [x] Prestiging awards +1 Rebirth and permanent +50% sell multiplier per rebirth.

## 12. Leaderboards
- [x] `Leaderboard_Grass` displays top 5 grass harvesters on SurfaceGui.
- [x] `Leaderboard_Coins` displays top 5 coin earners on SurfaceGui.
- [x] Periodic update cycle refreshes every 10 seconds.
- [x] Clean fallback rows (`#1`, `#2`, `#3`...) render cleanly even with single player.

## 13. UI & Cross-Platform UX
- [x] TopBar shows Coins, Grass capacity, and Rebirths.
- [x] BottomBar shows capacity progress bar with tool name.
- [x] Mobile "✂️ CUT" action button triggers cutting on touch.
- [x] SideMenu drawer opens cleanly without overlapping other UI elements.
- [x] Toast banner drops down smoothly from top screen for notifications.
