# Data sources

Registry of the external sources Codex of Battle's data is built from, and the procedure for keeping
the addon in sync with them. Every piece of guide data in `CodexOfBattle/Data/` must trace back to a source listed here.

## Sources

| Source | Spec | Topic | URL | Used in addon | Guide last updated | Last checked |
|---|---|---|---|---|---|---|
| Wowhead | Protection | BiS | https://www.wowhead.com/forever/guide/classes/warrior/protection/bis-gear | yes — `WarriorProtection.lua` | 2026-11-29 | 2026-12-06 |
| Wowhead | Fury | BiS | https://www.wowhead.com/forever/guide/classes/warrior/fury/bis-gear | yes — `WarriorFury.lua` | ? | 2026-12-06 |
| Wowhead | Arms | BiS | https://www.wowhead.com/forever/guide/classes/warrior/arms/bis-gear | yes — `WarriorArms.lua` | ? | 2026-12-06 |
| Icy Veins | Protection | BiS | https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-gear-best-in-slot | not yet | ? | never |
| Icy Veins | Fury | BiS | https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-gear-best-in-slot | not yet | ? | never |
| Icy Veins | Arms | BiS | https://www.icy-veins.com/wow-forever/arms-warrior-melee-dps-pve-gear-best-in-slot | not yet | ? | never |

Supporting data (not a guide, used to verify drop locations): the **ForeverDungeonJournal** addon
(`Interface\AddOns\ForeverDungeonJournal\Data\Dungeons.lua`, `Data\PvPRewards.lua`). When two guides disagree
on where an item comes from, its data decides.

"Last checked" = date of the last verification against this source. "Guide last updated" = the date the page itself shows.
`?` = not recorded yet; fill in at the next check.

## Weekly verification

For now the check is manual: once a week the user asks Claude to verify the data. Procedure:

1. **Fetch every source** in the table above and note the page's "last updated" date.
2. **Compare with the snapshot** in `docs/snapshots/<source>-<spec>-<topic>.md` (the extracted lists from the previous check),
   or, where no snapshot exists yet, with the addon data itself.
   Compare: items per slot and their rank (BiS / Great / Good / …), drop sources, gear sets, enchants, notes/tips, phases.
3. **No changes** → only update "Guide last updated" / "Last checked" in the table and add a log entry. Addon stays as is.
4. **Changes found** → update `CodexOfBattle/Data/` (new items into `Items.lua`, rankings into the spec files,
   the `source = "..."` line and header comment of the phase), cross-check drop locations with ForeverDungeonJournal,
   run `tools/deploy.ps1`, refresh the snapshot, update the table, add a log entry, and propose a version bump
   (`## Version:` in the `.toc`) + release.
5. **Sources that are not used in the addon yet** (Icy Veins): still snapshot them on every check, so changes are tracked,
   but how they appear in the addon is an open design question (see "multiple sources" in the local `IDEAS.md`).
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

- 2026-12-06 — initial build — Wowhead Protection/Fury/Arms BiS (Phase 1) imported into v1.1–1.2.0. No snapshots yet.
- 2026-12-07 — registry created — Icy Veins Protection/Fury/Arms BiS added as sources (not yet used in the addon).
