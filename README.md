<p align="center"><img src="assets/CodexOfBattle-logo-400.png" alt="Codex of Battle" width="200"></p>

# Codex of Battle

**Everything a WoW Forever warrior looks up, in one in-game window: best-in-slot gear and where it drops, consumables, enchants, talent builds and stat priorities - for Protection, Arms and Fury.**

Codex of Battle is the warrior's codex. It brings the community's trusted guides, **Wowhead** and **Icy Veins**, into the game and checks them against your own character: what you already wear, what's in your bags, which talents you've taken and how close you are to your hit and expertise caps. No alt-tabbing to guides mid-dungeon.

## Features

- **Sections:** tabs on the left of the window switch between **Gear**, **Consumables**, **Enchants**, **Talents** and **Stats** (Rotation and Sims are coming).
- **Two sources of truth:** switch between the **Wowhead** and **Icy Veins** guides with the logo in the window header. Each guide is shown the way it is written: its own ranks, category tags, gear sets and enchants.
- **By slot:** every recommended item per gear slot, ranked as the guide ranks it (BiS / Great / Good / … on Wowhead, BiS / Affordable BiS / Budget plus tags like *Balanced* or *Hit* on Icy Veins), with its exact source (boss and dungeon, quest, vendor, reputation, crafting, PvP rank, world drop).
- **Two gear phases:** **Phase 0 - Pre-BiS** and **Phase 1 - Hyjal Summit** (raid BiS from Hyjal Summit, Onyxia's Lair and Barrow Deeps; Wowhead only so far), one header button each.
- **By activity:** pick a raid, dungeon or activity and see which of your BiS items come from there.
- **Tier sets:** Tier 1 pieces show the raid token they come from (e.g. Corrupted Helm of the Harbinger from Onyxia) and the token quest; the token's tooltip shows the piece it turns into.
- **Gear sets:** complete loadouts side by side, with each set's own enchants where the guide lists them (Wowhead Protection: Balanced, Offensive, Defensive raid sets plus Balanced and Budget Pre-BiS; Icy Veins Protection: Balanced, Threat, Survivability, each also in an Affordable version; Arms and Fury: Raid BiS on Wowhead, Pre-raid BiS, plus Affordable on Icy Veins).
- **Knows what you own:** items are marked Equipped, In bags or In bank; the header shows your current item, recommended enchants and tips.
- **Faction-aware:** Horde/Alliance counterparts are swapped automatically, items your faction can't get are hidden.
- **Tooltips:** hover any item to see whether it's BiS for your warrior, for which spec and set.
- **Dungeon entry hint:** a short chat line on entering a dungeon tells you how many BiS items drop there.
- **Consumables (all specs, Wowhead and Icy Veins):** raid prep buffs as the guide presents them (on Wowhead Protection and Arms rated highly important / mildly important / minor optimization, with alternatives), your own Raid Checklist (star any consumable to add it; it starts with the guide's highly important buffs) showing what is already in your bags, combat potions and explosives, and leveling picks by level. Each item shows how many you carry in your bags and bank.
- **Talents (all specs, Wowhead and Icy Veins):** the guide's builds for raids, dungeons, PvP and leveling, drawn as the three Forever talent trees and compared with your own talents (what you already have, points spent elsewhere). Each build comes with its key points in a nutshell and, on Wowhead, the talent order from level 10 with your next point highlighted.
- **Stats (all specs, Wowhead and Icy Veins):** the guide's stat priority (Wowhead Protection: Balanced, Defensive and Offensive; Icy Veins Protection: Offensive and Defensive), the caps it names (hit, expertise, defense, weapon skill) with your own values beside them - green once reached, red below - and the guide's stat values and conversions (e.g. 1% hit = 60 Attack Power for Wowhead Protection). Hover a stat for what the guide says about it.
- **Enchants (all specs, Wowhead and Icy Veins):** the recommended enchant for every slot with alternatives, leveling enchants, and the enchant on the item you wear in that slot (and whether it's on the guide's list).
- **Light by design:** no combat processing or background scanning; data loads only when you open the window.

## Commands

| Command | What it does |
|---|---|
| `/codex` or `/cob` | Open or close the codex |
| `/codex gear` / `consumables` / `enchants` / `talents` / `stats` | Open a section |
| `/codex here` | Show your BiS items from the current dungeon |
| `/codex prot` / `arms` / `fury` | Switch spec |
| `/codex wowhead` / `icyveins` | Switch the guide source (`/codex source` cycles) |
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
| `CodexOfBattle.toc`, `*.lua`, `Data/`, `Media/` | The addon itself (packaged as the `CodexOfBattle` folder for `Interface\AddOns`) |
| `.pkgmeta` | CurseForge packaging: what is left out of the addon zip |
| `tools/deploy.ps1` | Copies the addon into a local game install for testing |
| `tools/package.ps1` | Builds `dist/CodexOfBattle-<version>.zip` from the version in the `.toc` |
| `assets/` | Logos |
| `docs/` | Store page text |

## Roadmap

- Icy Veins raid lists once the guide publishes them, and later raid tiers as content releases
- More warrior knowledge from Wowhead, Icy Veins and the warrior class Discord

## Sources & credits

Gear rankings and recommendations come from the warrior community's well-known guides: **Wowhead** (WoW Forever warrior BiS, enchants, consumables, talent and stat guides by Riyani, shoop, Babyhoof and others) and **Icy Veins** (WoW Forever warrior gear, consumables, talent and stat guides by Abide). You pick which one the codex shows. Thanks to their authors; Codex of Battle simply brings that knowledge into the game.

*Codex of Battle is a fan-made addon and is not affiliated with or endorsed by Wowhead, Icy Veins or Blizzard Entertainment.*

Found a wrong drop source or a missing item? [Open an issue](https://github.com/Farathon/CodexOfBattle/issues).

## License

[MIT](LICENSE)
