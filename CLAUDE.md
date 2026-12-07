# Codex of Battle — development workspace

Warrior-only WoW Forever addon (BiS gear, later enchants/consumables), `/codex` or `/cob`.
The user converses in Polish; the addon UI is in English (enUS client).

## Layout

| Path | What |
|---|---|
| `CodexOfBattle/` | **Addon source — the only place to edit addon files.** |
| `tools/deploy.ps1` | Mirrors `CodexOfBattle/` into the game's AddOns folder. |
| `tools/package.ps1` | Builds `dist/CodexOfBattle-<version>.zip` (version from the .toc). |
| `dist/` | Release zips; `dist/archive/` holds pre-rename ForeverBiS builds. |
| `assets/` | Logos and other images (CurseForge etc.). |
| `docs/` | Store page text (`CurseForge.md`) and other write-ups. |
| `SOURCES.md` | Registry of data sources (Wowhead, Icy Veins …), the weekly verification procedure and the check log. |
| `docs/snapshots/` | Extracted lists per source from the last check, used to detect changes. |
| `IDEAS.md` | User's backlog of feature ideas (Polish, local only — git-ignored) — read it when deciding what to build next. |

All work artifacts (notes, research, drafts, images, zips) go here, never into the game folder.

## Workflow

1. Edit files in `CodexOfBattle/`.
2. **Immediately after every change**, deploy so the user can test in game:
   `powershell -ExecutionPolicy Bypass -File "E:\Codex of Battle\tools\deploy.ps1"`
3. When the user asks to verify / update the data (weekly), follow the procedure in `SOURCES.md`.
4. For a release: bump `## Version:` in `CodexOfBattle/CodexOfBattle.toc`, run `tools/package.ps1`.

Game AddOns folder: `E:\World of Warcraft Forever\World of Warcraft\_forever_\Interface\AddOns\CodexOfBattle`
— a deploy target only (mirrored, so anything edited there is overwritten). Never put other files in AddOns.

## Git / GitHub

- Public repo: https://github.com/Farathon/CodexOfBattle (MIT), default branch `main`.
- Commits use the GitHub noreply address (set in this repo's local git config); never commit with a personal e-mail.
- `dist/` is git-ignored: release zips go to GitHub Releases / CurseForge, not into the repo.
- Commit or push only when the user asks.

## Notes

- No Lua interpreter on this machine; sanity-check syntax with a Python bracket/`end` balance script.
- Write patch scripts to files rather than heredocs (heredocs once mangled backslashes).
- Data structure: `Data/Items.lua` = shared item catalog (each item once, with its drop source);
  `Data/Specs.lua` = spec metadata; `Data/<Source>/Warrior<Spec>.lua` = one guide per source and spec
  (`ns:AddGuide(spec, source, { phases })`), field reference at the top of `Data/Wowhead/WarriorProtection.lua`.
  Sources are registered in `ns.SOURCES` (Core.lua) with a logo from `Media/` (64x64 TGA).
- Each guide keeps its own wording: ranks from `ns.RANKS`, optional `label`/`tags`/`note` per entry, sets with
  their own `enchants`. Don't force one source's structure onto another.
- Icy Veins blocks automated fetches (HTTP 403); read its pages in the built-in browser and extract from the DOM.
