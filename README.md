<p align="center"><img src="docs/icon.png" width="96" alt="icon"></p>

# Aurore Shaders

**Light and realistic shaders for Minecraft, made for modest PCs** (8 GB of RAM, older Intel or Ryzen CPU, entry-level graphics card). Real sun shadows, orange sunsets, waving water and plants, and warm torch light, while keeping a smooth frame rate.

![Aurore Shaders at sunset](docs/2-sunset.png)

- **Needs:** [Iris](https://modrinth.com/mod/iris) (with Sodium) on Fabric or NeoForge
- **Tested on:** Minecraft 26.4 (Iris 1.12.4); made for every version Iris supports from 1.20
- **3 profiles:** Low, Medium (default) and High: pick Low if your PC struggles

📥 **Download:** [Modrinth](https://modrinth.com/shader/aurore-shaders)
🎬 **Video:** [YouTube](https://youtu.be/HzsAw2pL8qc)
📖 **Wiki:** [How to install and set it up](https://github.com/luciencard/aurore-shaders/wiki)
🐞 **Bugs / ideas:** [Issues](https://github.com/luciencard/aurore-shaders/issues)

## Features
- Soft shadows from the sun and the moon, with a fast filter
- Sky with a deep blue color, orange and pink sunsets, sunrise, and a starry night
- Water with waves, sky reflections and darker deep water
- Distance fog, rain mist, underwater and lava fog
- Leaves, grass, flowers and crops that move in the wind
- **Realistic lights:** torches, lanterns, campfires, fire, glowstone, lava, redstone and soul torches give a warm (or blue, or red) flickering light
- **Held light:** holding a torch, a lantern, a lava bucket or any light in your hand lights up the area around you, without placing it
- Light blocks and lava glow
- Every effect can be turned off in the shader options (English and French)

## Install
1. Install [Fabric](https://fabricmc.net) (or NeoForge), [Sodium](https://modrinth.com/mod/sodium) and [Iris](https://modrinth.com/mod/iris).
2. Put the `aurore-shaders-<version>.zip` file (do not unzip it) in the `shaderpacks` folder of your Minecraft folder.
3. In game: **Options → Video Settings → Shader Packs**, choose **Aurore Shaders**, then **Apply**.

## Performance tips
- If the game is slow, choose the **Low** profile in the shader options (smaller shadow map, shorter shadow distance).
- A render distance of 8 to 12 chunks is a good choice on an 8 GB PC.
- Shadows cost the most: set *Shadow softness* to *Sharp*, *Shadow detail* to 1024 and the shadow distance to 64.

---

## 🇫🇷 En français

**Des shaders légers et réalistes pour Minecraft, faits pour les PC modestes** (8 Go de RAM, processeur Intel ou Ryzen ancien, petite carte graphique). Vraies ombres du soleil, couchers de soleil orange, eau et plantes qui bougent, lumière chaude des torches, tout en gardant le jeu fluide.

- **Il faut :** [Iris](https://modrinth.com/mod/iris) (avec Sodium) sur Fabric ou NeoForge
- **Lumières réalistes :** torches, lanternes, feux de camp, feu, glowstone, lave, torches de redstone et des âmes éclairent avec une lumière qui vacille
- **Torche en main :** tenir une torche (ou une lanterne, un seau de lave...) éclaire autour de toi, sans la poser
- **3 profils :** Bas, Moyen et Haut. Prends *Bas* si ton PC rame.

**Installation :** mets le fichier `.zip` (sans le décompresser) dans le dossier `shaderpacks`, puis **Options → Paramètres vidéo → Packs de shaders → Aurore Shaders**.

## License
[MIT](LICENSE)
