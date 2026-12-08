# Data sources

Registry of the external sources Codex of Battle's data is built from, and the procedure for keeping
the addon in sync with them. Every piece of guide data in `Data/` must trace back to a source listed here.

## Sources

| Source | Spec | Topic | URL | Used in addon | Guide last updated | Last checked |
|---|---|---|---|---|---|---|
| Wowhead | Protection | BiS | https://www.wowhead.com/forever/guide/classes/warrior/protection/bis-gear | yes — `Data/Wowhead/WarriorProtection.lua` | 2026-11-29 | 2026-12-06 |
| Wowhead | Fury | BiS | https://www.wowhead.com/forever/guide/classes/warrior/fury/bis-gear | yes — `Data/Wowhead/WarriorFury.lua` | ? | 2026-12-06 |
| Wowhead | Arms | BiS | https://www.wowhead.com/forever/guide/classes/warrior/arms/bis-gear | yes — `Data/Wowhead/WarriorArms.lua` | ? | 2026-12-06 |
| Wowhead | Protection | Enchants & consumables | https://www.wowhead.com/forever/guide/classes/warrior/protection/enchants-consumables-pve-tank | yes — `Data/Wowhead/WarriorProtectionConsumables.lua`, `Data/Wowhead/WarriorProtectionEnchants.lua` | 2026-12-04 | 2026-12-08 |
| Wowhead | Fury | Enchants & consumables | https://www.wowhead.com/forever/guide/classes/warrior/fury/enchants-consumables-pve-dps | yes — `Data/Wowhead/WarriorFuryConsumables.lua`, `Data/Wowhead/WarriorFuryEnchants.lua` | 2026-12-08 | 2026-12-08 |
| Wowhead | Arms | Enchants & consumables | https://www.wowhead.com/forever/guide/classes/warrior/arms/enchants-consumables-pve-dps | yes — `Data/Wowhead/WarriorArmsConsumables.lua`, `Data/Wowhead/WarriorArmsEnchants.lua` | 2026-12-07 | 2026-12-08 |
| Icy Veins | Protection | Consumables | https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-consumables-consumables | yes — `Data/IcyVeins/WarriorProtectionConsumables.lua` | 2026-12-05 | 2026-12-08 |
| Icy Veins | Fury | Consumables | https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-consumables-consumables | yes — `Data/IcyVeins/WarriorFuryConsumables.lua` | 2026-12-05 | 2026-12-08 |
| Icy Veins | Arms | Consumables | https://www.icy-veins.com/wow-forever/arms-warrior-melee-dps-pve-consumables-consumables | yes — `Data/IcyVeins/WarriorArmsConsumables.lua` | 2026-12-05 | 2026-12-08 |
| Icy Veins | Protection | BiS & enchants | https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-gear-best-in-slot | yes — `Data/IcyVeins/WarriorProtection.lua`, `Data/IcyVeins/WarriorProtectionEnchants.lua` | 2026-11-24 | 2026-12-08 |
| Icy Veins | Fury | BiS & enchants | https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-gear-best-in-slot | yes — `Data/IcyVeins/WarriorFury.lua`, `Data/IcyVeins/WarriorFuryEnchants.lua` | 2026-11-24 | 2026-12-08 |
| Icy Veins | Arms | BiS & enchants | https://www.icy-veins.com/wow-forever/arms-warrior-melee-dps-pve-gear-best-in-slot | yes — `Data/IcyVeins/WarriorArms.lua`, `Data/IcyVeins/WarriorArmsEnchants.lua` | 2026-11-24 | 2026-12-08 |

Supporting data (not a guide, used to verify drop locations): the **ForeverDungeonJournal** addon
(`Interface\AddOns\ForeverDungeonJournal\Data\Dungeons.lua`, `Data\PvPRewards.lua`). When two guides disagree
on where an item comes from, its data decides.

"Last checked" = date of the last verification against this source. "Guide last updated" = the date the page itself shows.
`?` = not recorded yet; fill in at the next check.

## Weekly verification

For now the check is manual: once a week the user asks Claude to verify the data. Procedure:

1. **Fetch every source** in the table above and note the page's "last updated" date.
   Icy Veins answers automated fetches with HTTP 403: open its pages in the built-in browser and extract
   the lists from the DOM (complete sets live in `.image_block` blocks, per-slot tables under `.rotation_line_*`,
   item ids in the links' `data-iv-tooltip="wowf/item/<id>"`; hidden tabs are in the DOM too).
2. **Compare with the snapshot** in `docs/snapshots/<source>-<spec>-<topic>.md` (the extracted lists from the previous check),
   or, where no snapshot exists yet, with the addon data itself. Snapshots are generated from the addon data
   with `python tools/snapshot.py`, so they always show exactly what the addon ships.
   Compare: items per slot and their rank (BiS / Great / Good / …), drop sources, gear sets, enchants, notes/tips, phases.
3. **No changes** → only update "Guide last updated" / "Last checked" in the table and add a log entry. Addon stays as is.
4. **Changes found** → update `Data/` (new items into `Items.lua`, rankings into the spec files,
   the `source = "..."` line and header comment of the phase), cross-check drop locations with ForeverDungeonJournal,
   run `tools/deploy.ps1`, refresh the snapshots (`tools/snapshot.py`), update the table, add a log entry, and propose a version bump
   (`## Version:` in the `.toc`) + release.
5. **Sources that are not used in the addon yet**: still snapshot them on every check, so changes are tracked.
   Each source keeps its own structure in the addon (ranks, tags, sets, enchants) - see `CLAUDE.md`.
6. If a page is unreachable, moved, or the fetch is blocked, record that in the log and tell the user; don't guess the content.

Snapshots hold our own extracted lists (item IDs/names, ranks, short notes), not copies of the guide text.

## Adding a source

Add a row to the table (source, spec, topic, URL, "not yet", `?`, "never"), credit it in the README's
"Sources & credits" and in `docs/CurseForge.md` once its data actually ships in the addon.

## Automation (later)

Planned once the manual routine is stable: a scheduled job that fetches the sources, diffs them against the snapshots
and reports (or opens a pull request) only when something changed.

## Check log

Newest first. One line per check: date — result — what changed / what was updated.

- 2026-12-08 — Icy Veins enchants imported into the Enchants section — from the "Best Enchants for <spec>" tables on the Protection / Fury / Arms gear pages (Abide, 2026-11-24, unchanged). Icy Veins links most enchants to "PTR Only" scroll items (27xxxx, 289559) the live client does not know; the addon stores them as the enchanting spells the Wowhead lists use (mapping in the header of `Data/IcyVeins/WarriorProtectionEnchants.lua`); arcanums, Thorium Shield Spike and the Chromatic Mantle stay items. Tags kept as labels (Prot: Threat / Affordable; Arms: Full BiS / Affordable BiS). Neither DPS page lists a shoulder enchant. Snapshots `icyveins-<spec>-enchants.md`.

- 2026-12-08 — remaining enchants & consumables imported — Wowhead Fury (Babyhoof, 2026-12-08: short "Best" tables, no ratings - all entries are picks; the Neck row names Enchant Weapon - Crusader, an error on the page, left out) and Arms (shoop, 2026-12-07: same layout as Protection, with importance colours, combat and leveling tables; its leveling table says Necklace - Strength "+6 Spell Power" and Chest - Minor Stats "+2", tooltips say +5 Strength / +1 - tooltip values used). Icy Veins Protection / Fury / Arms consumables (Abide, 2026-12-05: summary table + explanations, no ratings; Fury and Arms pages are identical; Icy Veins has no enchant pages - its gear pages' enchant tables stay in the Gear section). Icy Veins read via the built-in browser (`data-iv-tooltip` ids). Snapshots for all nine lists.

- 2026-12-08 — Wowhead Protection enchants & consumables imported (Riyani, updated 2026-12-04) — new Consumables and
  Enchants sections. Consumables: buff table with the guide's colour-coded importance (high / mid / minor + alternatives),
  combat consumables, leveling tables. Enchants: per-slot defensive/offensive picks + alternatives, leveling tables.
  WebFetch returned only the page chrome (guide body is rendered client-side) - read via the built-in browser; importance
  colours from the `rep-friendly/neutral/hostile` markers. Enchant effects summarised from Wowhead tooltips
  (`nether.wowhead.com/forever/tooltip/...`). Guide says Enchant Boots - Minor Speed gives 8%, the spell tooltip says 4%:
  the addon shows 4%. Snapshots `wowhead-protection-consumables.md` / `-enchants.md` created.

- 2026-12-07 — Icy Veins imported (v1.3.0) — Protection/Fury/Arms gear pages (Abide, updated 2026-11-24) added as a second source:
  per-slot tables with tags, complete Pre-Raid + Affordable sets (Prot: Balanced/Threat/Survivability) with enchants,
  enchant tables. Raid lists not published yet. 39 new items in `Items.lua`, drop sources checked against DungeonJournal.
  Snapshots for all six guides created (`docs/snapshots/`). WebFetch blocked (403) - read via the built-in browser.
- 2026-12-07 — registry created — Icy Veins Protection/Fury/Arms BiS added as sources (not yet used in the addon).
- 2026-12-06 — initial build — Wowhead Protection/Fury/Arms BiS (Phase 1) imported into v1.1–1.2.0. No snapshots yet.
