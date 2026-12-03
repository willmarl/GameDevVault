---
tags: [engineering, tooling]
---
# Toolchain

The tools, repo layout and daily loop for a Roblox game built from files on disk. What each tool
is in web terms: [[Glossary]] "Roblox for web developers". Code layout: [[Architecture]].

## The tools
| Tool | Job | Pin (`rokit.toml`, both games) |
|---|---|---|
| Rokit | installs and pins the tools per repo (`rokit install`) | - |
| Rojo | syncs `src/` into Studio (`rojo serve`) and builds `.rbxl` files (`rojo build`) | `rojo-rbx/rojo@7.7.1` |
| Lune | runs Luau outside Roblox: checks, bots, generators, ledgers | `lune-org/lune@0.11.1` |
| Wally | package manager | `UpliftGames/wally@0.3.2` |
| Luau `--!strict` | the language, typed | - |
| Studio + Studio MCP | play, inspect, upload through Open Cloud | [[Studio MCP]] |
| `gh` | GitHub; authed as the owner, can create private repos | - |
| Python, ffmpeg | asset scripts, trailer cuts, the analytics tool | - |

`wally.toml`: `React = "jsdotlua/react@17.2.1"`, `ReactRoblox = "jsdotlua/react-roblox@17.2.1"` (for
the StudKit UI kit). `Packages/` is git-ignored: a fresh worktree needs `wally install` or a copy.

## A new repo
1. `gh repo create <owner>/<Game> --private`, clone into `Documents\roblox\<Game>`.
2. Copy `rokit.toml`, `wally.toml`, a `default.project.json`, `tools/check.luau` + `tools/lib/Loader.luau`
   ([[Testing]]), ProfileStore, `Remotes`, `Format` from the latest game ([[Architecture]] "Starter
   code to copy").
3. `rokit install`, `wally install`, `lune run tools/check`, `rojo build`.

## Repo layout
```
src/shared/Config/*      every number, id and name (the game's name in one Config/Game)
src/shared/*             pure logic (economy, levels, layout, codecs, the Sim)
src/shared/UI/StudKit/*  the game's copy of the UI kit
src/server/Services/*    server services        src/server/Main.server.luau
src/client/Controllers/* client controllers     src/client/UI/*   src/client/Main.client.luau
src/common/*             (multi-place games) server code shared by every place
src/hub/{server,client}  (multi-place games) the hub place's own code
tools/                   check harness, pacing bots, generators, ledgers, the analytics shim
art/                     sources + READMEs with prompts, seeds and uploaded asset ids (ledgers)
docs/                    plan, handoff, balance, pricing, trailer, ads, releases, robux-ids.tsv
data/analytics.db        the analytics archive (committed)
build/                   only the owner's publish files
```
- Keep references, art and builds **in the project folder**, not in Downloads. When the owner drops
  files in a project folder, scan its sub-folders recursively.
- Use owner-supplied kits and assets (a downloaded UI pack `.rbxl`, a Blender mock-up, reference
  screenshots) before making new ones.
- Multi-place games: one Rojo project per place (`default.project.json` = the match,
  `hub.project.json` = the hub), sharing `src/shared` and `src/common` ([[Multiplayer and Places]]).

> Example: HarvestHex and DigPower both follow this layout; DigPower is one place, HarvestHex two.

## The build folder
`build/` holds only the owner's publish files: `<Game>.rbxl` and, for a multi-place game,
`<Game>Hub.rbxl`. Agents build their own check copies into the session scratchpad and open their own
Studio on those ([[Studio MCP]], [[Working with the Owner#Files and folders]]).
```
rojo build -o build/<Game>.rbxl                      # the owner's file, at a gate
rojo build hub.project.json -o build/<Game>Hub.rbxl  # the hub place
rojo build -o <scratchpad>/<Game>-check.rbxl         # an agent's own copy
```

## Daily loop
- `lune run tools/check` before every commit ([[Testing]]).
- `rojo serve` syncs edits into an open Studio, but a running Play session doesn't reload: stop and
  Play again.
- Rebuild the owner's file after merges that a gate hands over; tell the owner to reopen it (a stale
  Studio shows the old build).
- Account and asset work (uploads, products, place settings) goes through Studio MCP
  `open_cloud_invoke` ([[Open Cloud Recipes]]); dashboard-only forms (genre, the maturity
  questionnaire) through the app's built-in browser where the owner signed in.

## Git
Commit and identity rules (never `git commit -a`, commit as the owner, push only to private repos):
[[Parallel Agents#Git rules]].

## Windows gotchas
- ffmpeg `drawtext` crashes with no fontconfig: give the font file,
  `fontfile='C\:/Windows/Fonts/arialbd.ttf'` (escaped colon).
- Chain a commit after a script only on its success (`script && git add ...`), and look at
  `git diff --stat` first ([[Studio and Tooling Lessons#A failed script still got committed]]).
- New PC: install the Studio save watchdog once ([[Studio Save Watchdog]]).
- Never write source files with PowerShell 5.1 `Set-Content`: it adds a BOM that breaks Lune. Use
  the editor tools or Python ([[Roblox Gotchas]]).
- Python here: `python -I` (isolated) can't see user-site packages like PIL; plain `python` can.
- ffmpeg's `drawtext` crashes on some Windows builds (no fontconfig): label images another way.
