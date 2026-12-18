<img width="1270" height="865" alt="Screenshot 2026-12-16 193302" src="https://github.com/user-attachments/assets/367da181-22c9-4d88-a7a2-5ac06b55a278" />

# Tsunagari 繋がり

*A pixel-art platformer with a visual-novel story, set in a hidden mountain kingdom of ancient Japan.*

Princess **Hinata** has been promised to the son of the Dragon Kingdom, a man she has never met. She swears she'll run away before she marries him, and the next morning her room is empty. **Kaito**, the youngest knight of the palace guard, sets out through the forest and into a ruined tower to find her.

*Tsunagari* (繋がり) means "connection" or "bond".

---

## ✨ Features

- **Visual-novel story scenes.** Hand-drawn character art, a typewriter text effect, the speaking character highlighted, background changes, fade transitions, and Japanese translations alongside the English text.
- **Two platformer levels:**
  - **Level 1: The Forest Village.** A long run past village houses, pine forests, a lake with a rope bridge, a tree house and floating sky islands.
  - **Level 2: The Ruined Tower.** A dark, broken stone tower you climb floor by floor to reach the trapped princess.
- **Ladders** you can climb up and down, and grab in mid-air.
- **Combat.** Swing your sword to defeat enemies.
- **Enemies:** boars, snails and bees, each patrolling its own route.
- **Moving platforms**, plus water, pits and enemies that send you back to the start.
- **Coins to collect**, hidden on scaffolds, over gaps and up ladders.
- **A speedrun timer** that starts on your first move, so every death costs you time.
- **A reunion ending.** Find Hinata at the top of the tower for the final story scene.
- **Background music** that plays quietly throughout the game.
- **Parallax backgrounds**: sky, mountains and two layers of pine forest scrolling at different speeds.

## 🎮 Controls

| Action | Keys |
|---|---|
| Move | **A / D** or **← / →** |
| Jump | **Space** |
| Climb ladders | **W / S** or **↑ / ↓** |
| Attack | **K** or **Enter** |
| Next line (story) | **Space**, **Enter** or **click** |

## 🗺️ Game flow

**Main Menu → Story → Level 1 → Level 2 → Reunion → Ending → Main Menu**

## ▶️ How to run

1. Install **[Godot 4.7](https://godotengine.org/download)** (standard version).
2. Clone or download this repository.
3. Open Godot, click **Import**, and select the `project.godot` file.
4. Press **F5** to play.

The project uses the **GL Compatibility** renderer, so it runs on most computers, including older ones.

## 🛠️ Built with

- **[Godot Engine 4.7](https://godotengine.org/)**, the game engine
- **GDScript**, Godot's scripting language
- Godot features used: TileMap, Parallax2D, AnimatedSprite2D, Area2D collision, CharacterBody2D physics, Tweens, autoload singletons, and Control nodes for the UI
- **[Godot Super-Wakatime](https://github.com/BudzioT/Godot_Super-Wakatime)** by Bartosz Budnik and Fox Ellison-Taylor, for tracking development time for [Hack Club](https://hackclub.com/)
- **Claude (Anthropic)**, an AI assistant that helped with parts of the level layouts and scripts

## 📁 Project structure

```
scenes/    Levels, story scenes, menu, player, enemies, ladders, platforms
scripts/   GDScript for gameplay, story and UI
sprites/   Pixel art, tilesets and story artwork
sounds/    Sound effects and background music
music/     Extra music
fonts/     Pixel fonts
```

## 🙏 Credits

### Art
- **Original character art and story artwork:** Hinata, Kaito, the reunion scene and the title art. *Drawn by me.*
- **[Legacy Fantasy – High Forest](https://anokolisa.itch.io/sidescroller-pixelart-sprites-asset-pack-forest-16x16)** by **Anokolisa**: forest tiles, buildings, trees, rocks, backgrounds, boar, snail and bee enemies.
- **[Fantasy Knight – Free Pixelart Animated Character](https://aamatniekss.itch.io/fantasy-knight-free-pixelart-animated-character)** by **aamatniekss**: Kaito's in-game animations (idle, run, jump, climb, attack and death).
- **[Brackeys' Platformer Bundle](https://brackeysgames.itch.io/brackeys-platformer-bundle)** (CC0), repackaged by Brackeys from:
  - **analogStudios_**: [knight](https://analogstudios.itch.io/camelot), [slime](https://analogstudios.itch.io/dungeonsprites), [platforms and coin](https://analogstudios.itch.io/four-seasons-platformer-sprites)
  - **RottingPixels**: [world tileset and fruit](https://rottingpixels.itch.io/four-seasons-platformer-tileset-16x16free)

### Music
- **"Sakuya" by [PeriTune](https://peritune.com/)**, downloaded from [Chosic](https://www.chosic.com/). Main background music.
- **"Time for Adventure"** by Brackeys and Sofia Thirslund, from Brackeys' Platformer Bundle (CC0).

### Sound effects
- Coin, jump, hurt, power-up and other sounds by Brackeys and Asbjørn Thirslund, from Brackeys' Platformer Bundle (CC0).

### Fonts
- **Pixel Operator** by Jayvee Enaguas (HarvettFox96), included in Brackeys' Platformer Bundle (CC0).

---

Made with ❤️ for Hack Club by **TAIYAKI GAMES**.
