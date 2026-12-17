# Data sources

Registry of the external sources Codex of Battle's data is built from, and the procedure for keeping
the addon in sync with them. Every piece of guide data in `Data/` must trace back to a source listed here.

## Sources

| Source | Spec | Topic | URL | Used in addon | Guide last updated | Last checked |
|---|---|---|---|---|---|---|
| Wowhead | Protection | BiS | https://www.wowhead.com/forever/guide/classes/warrior/protection/bis-gear | yes — `Data/Wowhead/WarriorProtection.lua` | 2026-12-16 | 2026-12-17 |
| Wowhead | Fury | BiS | https://www.wowhead.com/forever/guide/classes/warrior/fury/bis-gear | yes — `Data/Wowhead/WarriorFury.lua` | 2026-12-16 | 2026-12-17 |
| Wowhead | Arms | BiS | https://www.wowhead.com/forever/guide/classes/warrior/arms/bis-gear | yes — `Data/Wowhead/WarriorArms.lua` | 2026-12-16 | 2026-12-17 |
| Wowhead | Protection | Enchants & consumables | https://www.wowhead.com/forever/guide/classes/warrior/protection/enchants-consumables-pve-tank | yes — `Data/Wowhead/WarriorProtectionConsumables.lua`, `Data/Wowhead/WarriorProtectionEnchants.lua` | 2026-12-04 | 2026-12-08 |
| Wowhead | Fury | Enchants & consumables | https://www.wowhead.com/forever/guide/classes/warrior/fury/enchants-consumables-pve-dps | yes — `Data/Wowhead/WarriorFuryConsumables.lua`, `Data/Wowhead/WarriorFuryEnchants.lua` | 2026-12-08 | 2026-12-08 |
| Wowhead | Arms | Enchants & consumables | https://www.wowhead.com/forever/guide/classes/warrior/arms/enchants-consumables-pve-dps | yes — `Data/Wowhead/WarriorArmsConsumables.lua`, `Data/Wowhead/WarriorArmsEnchants.lua` | 2026-12-07 | 2026-12-08 |
| Wowhead | Protection | Talents | https://www.wowhead.com/forever/guide/classes/warrior/protection/talent-builds-pve-tank | yes — `Data/Wowhead/WarriorProtectionTalents.lua` (trees: `Data/Talents.lua`) | 2026-11-04 | 2026-12-09 |
| Wowhead | Arms | Talents | https://www.wowhead.com/forever/guide/classes/warrior/arms/talent-builds-pve-dps | yes — `Data/Wowhead/WarriorArmsTalents.lua` | 2026-11-04 | 2026-12-09 |
| Wowhead | Fury | Talents | https://www.wowhead.com/forever/guide/classes/warrior/fury/talent-builds-pve-dps | yes — `Data/Wowhead/WarriorFuryTalents.lua` | 2026-12-01 | 2026-12-09 |
| Icy Veins | Protection | Talents | https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-spec-builds-talents | yes — `Data/IcyVeins/WarriorProtectionTalents.lua` | 2026-11-16 | 2026-12-09 |
| Icy Veins | Arms | Talents | https://www.icy-veins.com/wow-forever/arms-warrior-melee-dps-pve-spec-builds-talents | yes — `Data/IcyVeins/WarriorArmsTalents.lua` | 2026-11-04 | 2026-12-09 |
| Icy Veins | Fury | Talents | https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-spec-builds-talents | yes — `Data/IcyVeins/WarriorFuryTalents.lua` | 2026-11-16 | 2026-12-09 |
| Wowhead | Protection | Stats | https://www.wowhead.com/forever/guide/classes/warrior/protection/stat-priority-pve-tank | yes — `Data/Wowhead/WarriorProtectionStats.lua` | 2026-11-21 | 2026-12-09 |
| Wowhead | Arms | Stats | https://www.wowhead.com/forever/guide/classes/warrior/arms/stat-priority-pve-dps | yes — `Data/Wowhead/WarriorArmsStats.lua` | 2026-11-04 | 2026-12-09 |
| Wowhead | Fury | Stats | https://www.wowhead.com/forever/guide/classes/warrior/fury/stat-priority-pve-dps | yes — `Data/Wowhead/WarriorFuryStats.lua` | 2026-12-05 | 2026-12-09 |
| Icy Veins | Protection | Stats | https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-stat-priority | yes — `Data/IcyVeins/WarriorProtectionStats.lua` | 2026-11-04 | 2026-12-09 |
| Icy Veins | Arms | Stats | https://www.icy-veins.com/wow-forever/arms-warrior-melee-dps-pve-stat-priority | yes — `Data/IcyVeins/WarriorArmsStats.lua` | 2026-11-04 | 2026-12-09 |
| Icy Veins | Fury | Stats | https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-stat-priority | yes — `Data/IcyVeins/WarriorFuryStats.lua` | 2026-11-04 | 2026-12-09 |
| Icy Veins | Protection | Consumables | https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-consumables-consumables | yes — `Data/IcyVeins/WarriorProtectionConsumables.lua` | 2026-12-05 | 2026-12-08 |
| Icy Veins | Fury | Consumables | https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-consumables-consumables | yes — `Data/IcyVeins/WarriorFuryConsumables.lua` | 2026-12-05 | 2026-12-08 |
| Icy Veins | Arms | Consumables | https://www.icy-veins.com/wow-forever/arms-warrior-melee-dps-pve-consumables-consumables | yes — `Data/IcyVeins/WarriorArmsConsumables.lua` | 2026-12-05 | 2026-12-08 |
| Icy Veins | Protection | BiS & enchants | https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-gear-best-in-slot | yes — `Data/IcyVeins/WarriorProtection.lua`, `Data/IcyVeins/WarriorProtectionEnchants.lua` | 2026-11-24 | 2026-12-08 |
| Icy Veins | Fury | BiS & enchants | https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-gear-best-in-slot | yes — `Data/IcyVeins/WarriorFury.lua`, `Data/IcyVeins/WarriorFuryEnchants.lua` | 2026-11-24 | 2026-12-08 |
| Icy Veins | Arms | BiS & enchants | https://www.icy-veins.com/wow-forever/arms-warrior-melee-dps-pve-gear-best-in-slot | yes — `Data/IcyVeins/WarriorArms.lua`, `Data/IcyVeins/WarriorArmsEnchants.lua` | 2026-11-24 | 2026-12-08 |

Supporting data (not a guide, used to verify drop locations): the **ForeverDungeonJournal** addon
(`Interface\AddOns\ForeverDungeonJournal\Data\Dungeons.lua`, `Data\PvPRewards.lua`; raids - boss loot, trash, Onyxia
quests, The Watchers rep - in `Systems\Raids.lua`, Tier 1 sets and tokens in `Systems\TierSets.lua`, token quests in
`Systems\Tier1Quests.lua`). When two guides disagree on where an item comes from, its data decides.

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

- 2026-12-17 — own addition (user's decision) — Quel'Serrar (18348) added to the Wowhead Protection raid phase as Great, before the guide lists it; the entry's tooltip says it is Codex of Battle's addition. Not a guide change: on later checks don't flag it as a difference - once the guide ranks it, take the guide's rank and drop the note. Source: quest The Forging of Quel'Serrar (Onyxia's Lair), started by Nostro's Compendium (rare Dire Maul drop) - DungeonJournal.

- 2026-12-17 — Wowhead Arms BiS raid tables imported (shoop; page still dated 2026-12-16, "Reviewed for December 16th", no longer marked work in progress) — every slot table now ranks raid items, so the raid phase `t1` holds the full tables instead of the "Raid set" picks. The guide's ranks are kept: three new ranks in `ns.RANKS` (Amazing between Affordable BiS and Great, Decent and Fine after Good); bracketed situational upgrades ("Great (BiS Elemental)", "Amazing (BiS Undead & Plant)" ...) are the entry labels, as the guide explains them ("ranked Great, BiS against that target"). "Pre-BiS" rows: rank Good with label Pre-BiS (Lionheart Helm stays Great, it sits second). Both sets ("Raid BiS" with Shoulders of Glory as 273946 -> 280903, "Pre-Raid") unchanged; the Raid BiS description no longer mentions planned Strength changes. Slot notes rewritten from the new texts. 31 new items in `Items.lua`, drop sources from DungeonJournal `Systems/Raids.lua` (it decides): Scarletfang Vest - Khalith the Dreadspinner (Wowhead shows a broken "(NPC #278935)"), The Uncertain Circle - Del'lynar Songwood (Wowhead "Unknown"), Wild God's Favor / Temerabor - The Wild King (Wowhead "Valdrus Blackthorne", as for Thaloruun), Wraithfang Knives - Time-Lost Battalion (Wowhead "Vaelorian", as for Greathelm of the Colossus), Frost Giant Belt - Hyjal Summit trash. Not in DungeonJournal: Direclaw Greaves (Wowhead tooltip: Lady Starsong, Council of Thorns), Temerabor (tooltip: Valdrus Blackthorne); source unknown everywhere: Gloves of Stolen Divinity, Lover's Guile, Hunter's Trophy, Drazhuul. Marshal's Plate Girdle (Rank 8) has General's Plate Girdle (16547, same stats) as its Horde twin. Wowhead still calls the Gauntlets / Legplates of Glory source "Unknown"; their tokens are known from DungeonJournal (see the Protection entry).

- 2026-12-17 — Wowhead Protection BiS updated (Riyani, 2026-12-16), read in the built-in browser. The head, shoulder, back, chest, wrist and hand tables now mix raid and pre-raid items: imported in full into the raid phase `t1` (ranks as on the page; labels kept for "BiS Non-Set" Thundercrest Pauldrons, "BiS Alternative" Cloak of the Verdant Conclave, "Great Defensive" Regent's Veil). Waist to ranged tables are unchanged and still pre-raid, so those raid slots keep listing the set picks. Offensive raid set changed: Thaloruun, Locket of Forbidden Love, Bracers of Royal Authority, Mortal King Legguards, Band of Fallen Ambition + Gloomrunner's Ring, Ironfoe (was Helm of Glory, Gorget of Remorse, Bearclaw Bracers, Legplates of Glory, Warden's Signet of Ferocity + Don Julio's Band, Amalgamation Splitter). Balanced, Defensive and both pre-raid sets unchanged. Enchants: defensive chest / hands / legs pick is now the Wild Leather Armor Kit (+4 Defense, +10 Stamina). The pre-raid phase keeps the 2026-12-15 lists. Page not fully updated (user also said so), and these mismatches were left as they are: the Offensive set's text still says "pre-raid"; Lionheart Helm is still in the head text but gone from its table (kept in the pre-raid phase); the Balanced planner puts Wild Leather Armor Kit on the boots and Nature Mantle of the Dawn on the shoulders while the slot text says Greater Stamina and Chromatic Mantle (slot text used). 13 new items + 4 faction twins in `Items.lua` (twins checked on Wowhead tooltips: Theramore Spaulders / Darkspear Spaulders, Highlander's / Defiler's Plate Spaulders, Premier PvP chest and gloves from DungeonJournal's Premier set table). Marshal's Plate Bracers (Rank 8) has General's Plate Armguards (16546, same stats) as its Horde twin. Warden's Resolve and Talons of the Iron Raven: Barrow Deeps, boss not known (not in DungeonJournal, and Wowhead names no boss); `Core.lua` now shows a drop with no boss without erroring. DungeonJournal now lists the Corrupted Gloves of the Harbinger under Ravus and Darlissa and the Corrupted Leggings under Sonya Darkhallow (Barrow Deeps), so the T1 gloves / legs tokens are no longer "location unknown" (all specs); their turn-in quests are not known yet. Fury (2026-12-16) checked again: tables unchanged. Arms: see the next entry. Icy Veins: still no update according to the user (not re-checked).

- 2026-12-16 — Wowhead raid BiS imported — new gear phase `t1` "Phase 1 - Raid" (Onyxia's Lair, Hyjal Summit, Barrow Deeps) for all three specs, read in the built-in browser (sets from the embedded gear planners: `.gear-planner-markup` rendered per tab, `.wow-gear-slot[data-slot-id]` + item link). Protection (Riyani, 2026-12-15): raid sets Balanced / Offensive / Defensive; the per-slot sections are still pre-raid, so the raid slots list only the set picks (Balanced = BiS, Offensive-only = Offensive BiS, Defensive-only = new rank Defensive BiS). Pre-raid sets replaced by the guide's Balanced Pre-BiS (Rank 12-13 Premier PvP helm/shoulders, T0.5 chest/gloves/boots) and Budget Pre-BiS (Boots of Valor); the old Offensive / Defensive pre-raid sets are gone from the page and were removed. Fury (Babyhoof, 2026-12-16): per-slot tables updated with raid items - imported in full, plus the "Phase 1 Raid BiS" set; "Pre Raid BiS" unchanged. Arms (shoop, 2026-12-16, marked work in progress): only head and shoulder tables updated; other raid slots hold the "Raid BiS" set pick (label "Raid set"); the set links Shoulders of Glory as 273946 (a created-by-spell item) while its table links the tier piece 280903 - 280903 used; pre-raid feet fixed to Battleboots of Heroism 226857 (the table's link) instead of 21995. Tier 1 pieces (Battlegear/Battleplate of Glory) are stored with their Harbinger token (new source type `S.Tier`): helm - Onyxia, shoulders - Kathris the Haunted, chest - The Wild King, boots - Tracker Stillwind (DungeonJournal + Wowhead tier overview); gloves and leggings tokens have no known drop location (Wowhead says so too). Token tooltips show the pieces they turn into. DungeonJournal has no loot yet for Ravus and Darlissa / Sonya Darkhallow and lacks Mortal King Legguards - Wowhead's boss used (Darlissa, Sonya Darkhallow, The Wild King); Warplate of Burden and Band of Fallen Ambition are "Unknown Boss" on Wowhead - activity "Raids: source unknown". 50 new items in `Items.lua`. Icy Veins has no raid lists yet.

- 2026-12-09 — stat priorities imported — new Stats section, all specs from both sources, read in the built-in browser (Wowhead `#guide-body`, Icy Veins `main`). Wowhead Protection (Riyani, 2026-11-21): three priorities (Defensive / Balanced / Offensive, 15 stats each), caps (melee hit 5 / 5.5 / 6 / 8% by target level, spell hit 4 / 6 / 11 / 17%, expertise soft cap 6.5% and hard cap 14%, defense 440, weapon skill +10 glancing table) and AP values per 1% of a stat (Deep Protection Impale build). Wowhead Arms (shoop, 2026-11-04; speculative, the beta was capped at level 30) and Fury (Babyhoof, 2026-12-05): one priority each; Fury's priority says "Hit Chance until 9%" while its Hit section names 8% (6% at 305 weapon skill) - both kept as written, and its page has no Expertise section, so no expertise cap for Wowhead Fury. Icy Veins Protection / Arms / Fury (Abide, 2026-11-04): Protection has Offensive and Defensive priorities, the DPS pages one each; caps from their stat tables (hit 8%, expertise 6.5% from behind / 14% from the front, defense 440, dual-wield auto attacks 27%). Notes and the per-stat `about` lines are our short paraphrases. Snapshots `<source>-<spec>-stats.md` (priorities, caps, values, conversions; the prose is left out).

- 2026-12-09 — remaining talent builds imported — Wowhead Arms (shoop, 2026-11-04: PvE 32/17/2, PvP 35/16/0, Leveling 35/16/0) and Fury (Babyhoof, 2026-12-01: Raid dual wield 17/34/0, Raid two-handed 20/31/0, Dungeon 17/34/0, PvP 17/34/0; build names ours, the page names them by section), read like Protection (`.ctc-main`); both use the same trees as `Data/Talents.lua` (checked). The Fury PvP text links a broken "(Spell #145863)" for its sustain talent - the build's healing talents Blood Craze and Gore Drinker are named instead. Icy Veins Protection (Abide, 2026-11-16: Raid 5/15/31, Dungeon Farming 2/17/32), Arms (2026-11-04: Mortal Strike Two-Handed 32/17/2) and Fury (2026-11-16, changelog: "improved talents for higher Rage generation" 2026-11-04; Bloodthirst Dual Wield 18/33/0), read in the built-in browser from the embedded calculators (`section.tbctalent`: per talent `input` value + `[data-spell]` id, which match the Wowhead spell ids). Icy Veins gives no talent order, so its builds have none. Snapshots `<source>-<spec>-talents.md`.

- 2026-12-09 — Wowhead Protection talents imported (Riyani, updated 2026-11-04) — new Talents section. Seven builds from the embedded talent calculators: Raid (Standard 4/15/32, Impale 17/2/32, Fury-Prot 3/31/17, Dual Wield 20/31/0), Dungeon (two unnamed builds, named by us Deep Protection 4/15/32 and Cleave 28/5/18), PvP 0/19/32. Read in the built-in browser from the DOM: `.ctc-main` per build, `.ctc-tree-talent` (data-row / data-col / data-points / data-max-points, spell id in the link), `.ctc-main-order-line` (data-spell-id, data-min-level) for the talent order. Point splits and order checked against the page. The Forever warrior trees differ from Classic (Vanguard, Master of Defense, Gore Drinker, Weaponmaster, ...), so the full trees are stored once in `Data/Talents.lua`. Notes are our short paraphrases of the guide text. The Fury-Prot text suggests getting Gore Drinker by dropping Improved Berserker Rage / Improved Execute, but its calculator already has all three - calculator kept. Snapshot `wowhead-protection-talents.md`.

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
