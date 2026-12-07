<p align="center"><img src="assets/CodexOfBattle-logo-400.png" alt="Codex of Battle" width="200"></p>

# Codex of Battle

**The warrior's codex for WoW Forever: your best-in-slot gear and exactly where to get it.**

Codex of Battle is a lightweight, in-game BiS reference built only for warriors: **Protection**, **Arms** and **Fury**.
Open the codex and see what you should be wearing, where it drops, and whether you already have it, without alt-tabbing to guides mid-dungeon.

## Features

- **By slot:** every recommended item per gear slot, ranked BiS / Great / Good / Option / Situational, with its exact source (boss and dungeon, quest, vendor, reputation, crafting, PvP rank, world drop).
- **By activity:** pick a dungeon or activity and see which of your BiS items come from there.
- **Gear sets:** complete loadouts side by side (Protection: Balanced, Offensive, Defensive, Budget; Arms and Fury: Pre-raid BiS).
- **Knows what you own:** items are marked Equipped, In bags or In bank; the header shows your current item, recommended enchants and tips.
- **Faction-aware:** Horde/Alliance counterparts are swapped automatically, items your faction can't get are hidden.
- **Tooltips:** hover any item to see whether it's BiS for your warrior, for which spec and set.
- **Dungeon entry hint:** a short chat line on entering a dungeon tells you how many BiS items drop there.
- **Light by design:** no combat processing or background scanning; data loads only when you open the window.

## Commands

| Command | What it does |
|---|---|
| `/codex` or `/cob` | Open or close the codex |
| `/codex here` | Show your BiS items from the current dungeon |
| `/codex prot` / `arms` / `fury` | Switch spec |
| `/codex notify` | Toggle the dungeon entry hint |
| `/codex tooltip` | Toggle BiS lines on item tooltips |
| `/codex reset` | Reset the window position |
| `/codex help` | List all commands |

Also available from the addon compartment (minimap addon button) and a key binding under *Key Bindings → AddOns → Codex of Battle*.
In the item list, **Shift-click** links an item in chat and **Ctrl-click** previews it in the dressing room.

## Installation

Download the latest release zip and extract the `CodexOfBattle` folder into
`World of Warcraft\_forever_\Interface\AddOns\`.

## Repository layout

| Path | What |
|---|---|
| `CodexOfBattle/` | The addon itself (this is what goes into `Interface\AddOns`) |
| `tools/deploy.ps1` | Copies the addon into a local game install for testing |
| `tools/package.ps1` | Builds `dist/CodexOfBattle-<version>.zip` from the version in the `.toc` |
| `assets/` | Logos |
| `docs/` | Store page text |

## Roadmap

- Raid phases (Tier 1 and beyond) as content releases
- Enchants and consumables for each spec
- More warrior knowledge from Wowhead, Icy Veins and the warrior class Discord

## Sources & credits

Gear rankings and recommendations come from the warrior community's well-known guides, primarily **Wowhead** (WoW Forever warrior BiS guides) and **Icy Veins**. Thanks to their authors; Codex of Battle simply brings that knowledge into the game.

*Codex of Battle is a fan-made addon and is not affiliated with or endorsed by Wowhead, Icy Veins or Blizzard Entertainment.*

Found a wrong drop source or a missing item? [Open an issue](https://github.com/Farathon/CodexOfBattle/issues).

## License

[MIT](LICENSE)
