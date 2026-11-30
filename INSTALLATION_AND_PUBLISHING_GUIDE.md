# 🚀 LAWN LEGENDS: INSTALLATION, TESTING & PUBLISHING GUIDE

This guide explains how to save, test, customize, and publish **Lawn Legends: Grass to Cash** to Roblox.

---

## 💾 1. SAVING IN ROBLOX STUDIO

Because this experience was generated inside a fresh Roblox Studio place, you must perform an initial save:

1. In Roblox Studio, click **File** in the top-left menu.
2. Select **Save to File...** (or press `Ctrl + S`) and choose a location on your computer (e.g. `LawnLegends.rbxl`).
3. Alternatively, click **File > Save to Roblox...** to save it directly into your Roblox cloud account.
4. Once saved the first time, all subsequent saves will execute automatically when pressing `Ctrl + S`.

---

## ▶️ 2. TESTING IN STUDIO

1. **Start Playtest**: Click the green **Play** button (or press `F5`) in the Home or Model tab in Roblox Studio.
2. **Verify Starter Gear**:
   - Confirm scissors appear in your character's right hand.
   - Confirm the starter backpack appears on your character's back.
   - Walk toward the green lawn in Zone 1.
3. **Test Grass Cutting**:
   - Click or hold down the Left Mouse Button (or press `Space`, `E`, or `F`).
   - Observe the nearest grass clump shrink, green leaf particles burst, and floating `+1 Grass` appear.
   - Check the bottom capacity bar filling up (`1 / 25`).
4. **Test Full Backpack**:
   - Cut until you reach `25 / 25`.
   - Notice the toast warning and that further cuts do not add grass.
5. **Test Selling**:
   - Walk back to the Hub center and step onto the glowing circular pad (`SellStationPad`).
   - Your backpack empties, coins are awarded, and `+25 Coins` floats over the pad.
6. **Test Shops & Upgrades**:
   - Open the **Shop** modal (press `1` or click the sidebar icon).
   - Purchase the `Garden Shears` once you have 150 Coins.
   - Open **Upgrades** and purchase a Movement Speed boost; notice your character immediately walks faster.
7. **Test Zones & Pets**:
   - Check Zone 2 barrier (`Countryside Fields`).
   - Unlock Zone 2 for 500 Coins; walk through the barrier.
   - Open **Pets**, hatch a mystery egg for 500 Coins, and equip your pet.

---

## 🌐 3. PUBLISHING TO ROBLOX

To make your game playable by friends and public players on Roblox:

1. Click **File > Publish to Roblox...** (or press `Alt + P`).
2. Fill in the game metadata:
   - **Name**: `Lawn Legends: Grass to Cash 🌱`
   - **Description**: `Cut grass, fill your backpack, sell for coins, unlock 6 amazing biomes, hatch rare pets, and rebirth to become the ultimate lawn legend!`
   - **Genre**: `All Genres` / `Simulator`
   - **Devices**: Check `Computer`, `Phone`, `Tablet`, `Console`.
3. Click **Create** or **Save**.
4. Go to **Home > Game Settings**:
   - Under **Security**: Enable **Allow Third Party Sales** (optional) and **Enable Studio Access to API Services** (this allows DataStores to persist test data in Studio).
   - Under **Permissions**: Set game access to **Public** or **Friends Only**.
5. Click **Save**.

---

## 🔄 4. WORKING LOCALLY WITH ROJO (OPTIONAL)

All Luau source code is saved in `src/` and mapped via `default.project.json`.

If you prefer editing files in VS Code / external editors:
1. Install [Rojo](https://rojo.space/).
2. Run in terminal:
   ```bash
   rojo serve
   ```
3. In Roblox Studio, open the Rojo plugin and click **Connect**.
4. Changes made in `src/` will sync live into Studio!

---

## ⚙️ 5. CUSTOMIZING & EXPANDING THE GAME

All gameplay parameters are centrally configured in:
`src/ReplicatedStorage/Config/GameConfig.luau`

- **Adjust Prices or Tool Multipliers**: Edit `GameConfig.Tools`.
- **Add New Backpacks**: Add entries to `GameConfig.Backpacks`.
- **Add New Pets or Rarity Drops**: Edit `GameConfig.Pets`.
- **Modify Quests**: Edit `GameConfig.Quests`.
- **Adjust Zone Prices & Grass Multipliers**: Edit `GameConfig.Zones` and `GameConfig.GrassVarieties`.
