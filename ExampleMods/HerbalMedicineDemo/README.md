# Herbal Medicine Demo

This small example mod shows modders how to give their own medicine the game's painkiller effect.

Version 1.0.0, made for Project Zomboid 42.23.0.

## Try it

1. Copy the folder `ExampleMods/HerbalMedicineDemo` from this repository into the folder `Zomboid/Workshop` in your user folder.
2. In the game's main menu, open Mods and turn on Herbal Medicine Demo. Then start a new game.
3. Wait a few seconds for the pain moodle. Your character starts with a scratched arm.
4. Right-click the Herbal Painkillers in your inventory and choose Take Pills. The moodle goes away within half a minute, and comes back after about 3 minutes.
5. Eat a Painkilling Herb to try a weaker painkiller. It works for half as long.

## How it works

Each item has an `OnEat` line that names a Lua function. The game calls this function when a character takes the item, and the function starts the painkiller effect.

| File in `Contents/mods/HerbalMedicineDemo/42/media` | What it does |
| --- | --- |
| `scripts/HerbalMedicine/items.txt` | Describes the two items |
| `lua/shared/Translate/EN/ItemName.json` | Names the two items |
| `lua/shared/HerbalMedicine/Painkillers.lua` | Holds the two `OnEat` functions |
| `lua/server/HerbalMedicine/DemoStart.lua` | Gives new characters the items and the scratch |

## Use it in your own mod

- **Copy three files:** take the items, their names and the `OnEat` functions, and change the names to your own. Leave out `DemoStart.lua`, which is only there for trying the demo.
- **Avoid `JustTookPill`:** this function of the game gives the painkiller effect only to an item named exactly `Pills`. It raises an error for a food. When an `OnEat` function calls it, the two call each other until the game stops them with an error.
