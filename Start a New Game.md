---
tags: [moc, prompt]
---
# Start a New Game

How to go from a one-line pitch to a public Roblox game, in any genre. The procedure is the
`/roblox-game` skill; this page is the order of work and what to read at each step.

## The prompt
In a fresh Claude Code session in your workspace folder (the one that holds `GameDevVault`,
`StudKit` and `StudStart`):

```
/roblox-game <one-line pitch, e.g. "a tower defense where the towers are kitchen tools">
References: <screenshots of 1-3 games in the genre, a sketch, a Blender mockup>.
```

That is all the owner gives. The skill plans, prototypes and builds milestone after milestone
**without asking**, and stops only at the four gates in [[Milestones and Gates]]: A (the
prototype), B (the core loop in Roblox), C (something only works published) and D (name, money,
public, ads). Reference screenshots of games in the same genre help most: "make it like image 4"
beats a paragraph of description ([[Design Process]]).

### The long prompt (without the skill)
```
Make a new Roblox game: <one-line pitch>.
Read my wiki first: GameDevVault in this folder (Personal/Environment.md, Home.md,
Golden Rules.md, then Start a New Game.md, StudStart.md, Genres/Genre Index.md and the matching
genre page, Owner and Environment/Owner Preferences.md, Lessons/Lessons Index.md).
Use StudKit for all UI (StudKit in this folder, SKILL.md).
Copy generic code from the case studies' "Reusable code" tables, never game content.
Plan first with /plan-roblox. References: <screenshots, a prototype HTML, a mockup>.
```

### Setting up a new PC
1. Clone `GameDevVault`, `StudKit` and `StudStart` side by side into one workspace folder, and
   run `rokit install` in StudKit and StudStart.
2. Copy `GameDevVault\Personal.example\` to `GameDevVault\Personal\`, rename
   `Environment (template).md` to `Environment.md` and fill it in ([[Environment]]).
3. Link the skills into `~\.claude\skills\` as junctions, so editing the vault edits the skill
   (from `cmd`, in the workspace folder):
   ```
   mklink /J %USERPROFILE%\.claude\skills\roblox-game %CD%\GameDevVault\Skills\roblox-game
   mklink /J %USERPROFILE%\.claude\skills\plan-roblox %CD%\GameDevVault\Skills\plan-roblox
   ```
4. Install the [[Studio Save Watchdog]] once. The RAM gate needs no setup: it reads the
   machine's total RAM ([[Parallel Agents#Opening and closing Studio]]).

## The order of work
**Step 0: start from [[StudStart]]** (`Documents\roblox\StudStart`): `lune run new <Name>`
--preset base|simulator` gives a game that already runs (save, store, HUD, live-ops, dev panel,
checks) with a placeholder loop; then `lune run add <feature> --into ..\<Name>` for each catalog
feature the plan needs, `lune run doctor --into ..\<Name>` before every gate, and in your own
Studio `return require(game.ServerStorage.Smoke.RunAll:Clone())` (execute_luau, Server) to
smoke-test every feature. Spend the agents on the game's own loop, balance and art, not on
re-creating what the catalog has.

Every build step runs the milestone loop: build in parallel ([[Parallel Agents]]), checks and
bots ([[Testing]]), the [[AI Playtester]], a drift check, and a handoff note
([[Milestones and Gates]]).

### 1. Pick the genre
Read [[Genre Index]] and pick the genre of the **core loop**. Then read, in full:
- the genre page ([[Incremental Simulator]], [[Roguelite Survivors]], [[Obby and Platformer]],
  [[Tycoon and Idle]], [[Tower Defense]], [[Shooter and Combat]]), or write one first if none
  fits;
- the case study of the closest game we've made ([[DigPower]], [[HarvestHex]]);
- [[Owner Preferences]], [[Working with the Owner]] and the [[Lessons Index]].

### 2. Plan (`/plan-roblox`)
The owner's plan mode: the pitch, the loop, pacing targets, the [[Genre Feature Checklist]] walked
row by row (MVP / post-launch / N/A), monetization, retention, the Roblox shape, milestones and
gates, and the parallel build split. It asks the owner only the real decisions.
Read: [[Design Process]], [[Core Loop and Session Design]], [[Progression Systems]],
[[Economy and Balance]], [[Monetization by Genre]], [[Retention and Live-ops]],
[[Multiplayer and Places]], [[Camera and Controls]], [[Milestones and Gates]].

### 3. HTML prototype (Gate A)
One HTML file that proves the loop is fun, with its state on `window`, dev keys and a headless
sim that plays the real formulas. Tune it with the sim at fresh, mid and high progress. Emoji are
fine here only. The owner plays it at **Gate A**.
Read: [[Design Process#Prototype cheaply]], [[Economy and Balance]].

### 4. Roblox build
Riskiest first: the full core loop before the hub, meta and store.
1. **Scaffold** with StudStart's `new` (step 0): repo, Rokit pins, Rojo project, the check harness, saves, remotes, StudKit
   blocks for the HUD and Settings. Read: [[Toolchain]], [[Architecture]], [[Data Saving]],
   [[Testing]], [[UI and HUD Rules]].
2. **Core loop graybox:** port the prototype's formulas into shared pure modules; the bot must
   reproduce the prototype's results. Every new item, weapon or currency gets its generated icon
   when it enters the config, never an emoji stand-in ([[Icons and Images]]). **Gate B** when
   the loop is complete. Read: the genre page, [[Combat and Enemies]] (if it fights),
   [[Onboarding and First Minute]], [[Juice and Feel]].
3. **Pacing bots** before tuning by hand ([[Economy and Balance]]).
4. **World and meta:** the hub or level layout, progression, leaderboards. Read:
   [[World and Level Layout]], [[Progression Systems]], [[Leaderboards]],
   [[Multiplayer and Places]].
5. **Phones early:** bugs there don't show in Studio. Read: [[Performance and Mobile]],
   [[Testing#Where to test what]].
6. **Security pass** on every remote ([[Security and Exploits]]).

### 5. Store and art
The store, retention, art, sound and the trailer director, with every store id at 0 ("Coming
soon") until launch. Read: [[Monetization and Pricing]], [[Retention and Live-ops]],
[[Asset Pipeline Overview]], [[Icons and Images]], [[Sound and Music]],
[[3D Models and Meshes]], [[Trailer]], [[Analytics and Data]].

### 6. Launch
Work through [[Launch Checklist]] top to bottom: create the game once (the owner, **Gate C**),
the upload list by API, the store page, the content rating, then **Gate D** (the final name,
going live: store on sale + public, the ad test; prices are the agent's, never asked). Name the game before any marketing.
Read: [[Publishing]], [[Open Cloud Recipes]], [[Game Details Form]], [[Store Page and Art]],
[[Content Rating]], [[Policy and Safety]], [[Ads]]. After public: [[Post-launch Playbook]],
[[Benchmarks]].

## Reusable code
Generic code to copy into a new game (never its content) is listed in each case study:
[[DigPower#8. Reusable code]] (check harness, pacing bot, saves, store pipeline, leaderboards,
retention, trailer director, top-up, number formatting...) and [[HarvestHex#8. Reusable code]]
(the shared match sim, teleports, busy buttons, account level, pop-up stack, minimap, z-fighting
check...). Prefer the newer version where both have one.
