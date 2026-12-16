---
tags: [moc]
---
# Home

A general wiki for making Roblox games with AI agents. It holds what an agent needs to build a
game of **any genre** (simulator, roguelite, obby, tycoon, tower defense, shooter...) from a few
prompts: the genre patterns, the design rules, the engineering, the store, the launch, the asset
pipeline, the owner's taste and every lesson learned the hard way. The games we have shipped are
case studies, not templates.

UI look and components live in **StudKit**, its own repo (`Documents\roblox\StudKit`:
`SKILL.md`, `docs/STYLE.md`, `docs/MENUS.md`, `docs/BLOCKS.md`). This vault says what to build;
StudKit says how it looks.

# Guide (read first)
The procedure is the `/roblox-game` skill (`Skills/roblox-game/SKILL.md`); planning is
`/plan-roblox` (`Skills/plan-roblox/SKILL.md`). Read in this order:

1. **This page**, then [[Golden Rules]] (the non-negotiables, one line each), then
   [[Start a New Game]] (the prompt and the order of work), then [[StudStart]] (the starter repo
   every game begins from: `lune run new`, then `add`).
2. **The genre:** [[Genre Index]], then the one genre page that matches the pitch, then the case
   study of the closest game we've made.
3. **The owner:** [[Owner Preferences]] (taste), [[Working with the Owner]] (how to ask and
   report), [[Milestones and Gates]] (when to stop), [[Parallel Agents]] (how to split the work).
4. **The lessons:** skim [[Lessons Index]] and [[Roblox Gotchas]] for the area you're about to
   build.
5. **Then the topic pages below** as each step needs them. Each rule lives on one page; other
   pages link to it.

When a page and a skill disagree, the page is newer: follow it and fix the skill.

# Skills
Procedures an agent runs end to end. Each lives in `Skills/<name>/SKILL.md` (with any scripts it
needs beside it) and is installed for Claude Code as a junction
`~\.claude\skills\<name>` -> `<vault>\Skills\<name>` (`cmd /c mklink /J <link> <target>`), so
editing the vault edits the skill. A new skill goes in `Skills/<name>/`, gets its junction and a
line here. Rules stay on their topic page; the skill links to it.

| Skill | What it does |
|---|---|
| `/roblox-game` | Builds a whole game the owner's way, from the plan and HTML prototype through launch, stopping only at the gates |
| `/plan-roblox` | The owner's plan mode for a new game or big milestone: the plan from the vault, only the real decisions asked |
| `/roblox-localize` | Localizes a game: the keyed-text code pass, then the Creator Hub CSV upload and languages in the built-in browser ([[Localization]]) |

Not in the vault yet: `roblox-invite-testers` (invite or remove early testers on a private game)
lives only in the local `~\.claude\skills` folder.

# Compendium (look things up)
Everything below is reference: read a page when the step you're on needs it.

## Pick a genre
[[Genre Index]] compares the genres (loop, camera, server size, store genre, session length,
monetization) and says which systems each one needs. The full row-by-row list with a default per
genre is [[Genre Feature Checklist]].

| Genre | Page | Built by us |
|---|---|---|
| Incremental simulator ("+1" games) | [[Incremental Simulator]] | yes, [[DigPower]]; in progress, [[SailHome]]; planned, [[DinoDig]], [[GooBlast]] (blast-jump speed obby), [[ScrapSpire]] (beatable climb: bots build a Spire) |
| Roguelite survivors | [[Roguelite Survivors]] | yes, [[HarvestHex]] |
| Obby and platformer | [[Obby and Platformer]] | researched |
| Tycoon and idle | [[Tycoon and Idle]] | in progress, [[BuildMarbleRun]] |
| Factory and automation | [[Factory and Automation]] | in progress, [[ToyFactory]] |
| Tower defense | [[Tower Defense]] | researched; planned, [[RailRaid]] (inverse TD: a printed attack train) |
| Shooter and combat | [[Shooter and Combat]] | researched; in progress, [[HaulBrawl]] (objective shooter) |
| Open-world action RPG (driving) | [[Open-World Action RPG]] | in progress, [[SpiritDrift]] |
| Stealth and hide (with a steal layer) | [[Stealth and Hide]] | in progress, [[RetailHideout]] |

No page fits? Research the top games of the genre the way the researched pages did and write the
genre page before planning ([[Genre Index#Picking a genre]]).

## Design
How the game plays and looks.
- [[Design Process]]: options with a recommendation, references, HTML prototypes, MVP scope
- [[Core Loop and Session Design]]: the 10-60 s loop, sessions, goals
- [[Onboarding and First Minute]]: a reward within seconds, every mechanic shown once
- [[Economy and Balance]]: economy as data, pacing bots, targets, number display
- [[Progression Systems]]: ladders, prestige, levels, account level, meta shop, collectibles
- [[World and Level Layout]]: hubs, play areas, signs, distances
- [[UI and HUD Rules]]: every UI rule (HUD layout, menus, pop-ups, settings, icons, phones)
- [[Camera and Controls]]: the camera per genre; mouse, touch and gamepad
- [[Juice and Feel]]: feedback, pops, sounds, visual tiers, the look

## Engineering
How the game is built and checked.
- [[Toolchain]]: Rojo, Rokit, Lune, Wally; repo layout; the build folder
- [[Architecture]]: the code shape, remotes, state, one multiplier stack, dev-only code
- [[Data Saving]]: which store for what, ProfileStore, shutdown, receipts
- [[Multiplayer and Places]]: hub and match places, teleports, reserved servers
- [[Combat and Enemies]]: hits, weapons, crowds, bosses
- [[Performance and Mobile]]: phone budgets, crowds, rendering
- [[Security and Exploits]]: hostile clients, remote validation
- [[Leaderboards]]: global boards on OrderedDataStores
- [[Analytics and Data]]: instrumenting, storing and reading the numbers
- [[Testing]]: the check harness, bots, dev panels, device QA
- [[AI Playtester]]: an agent plays the build in Studio and reports
- [[Roblox Gotchas]]: engine, Studio and Lune traps with their fix

## Business
How the game earns and stays allowed.
- [[Monetization and Pricing]]: passes, products, pricing psychology, receipts, the top-up
- [[Monetization by Genre]]: what to sell in each genre
- [[Retention and Live-ops]]: daily rewards, spins, events, the community reward
- [[Policy and Safety]]: Roblox rules that get games hidden or removed
- [[Content Rating]]: the maturity questionnaire and how to keep the label low

## Launch
From a finished build to a public game with players.
- [[Launch Checklist]]: the gated path from an empty repo to public plus an ad test
- [[Publishing]]: universes, places, server size, updates
- [[Game Details Form]]: every dashboard field, genre and subgenre, field limits
- [[Store Page and Art]]: name, description, promo text, icon, thumbnails
- [[Trailer]]: a trailer the game records itself and an agent cuts
- [[Localization]]: keyed sentences, automatic translation, the Creator Hub upload and languages
- [[Ads]]: running an ad test
- [[Post-launch Playbook]]: what to read on D1 and D7, verdicts, update cadence
- [[Benchmarks]]: dated KPI numbers to compare against

## Assets
- [[Asset Pipeline Overview]]: who makes art, sound and 3D, when, and how it's tracked
- [[Icons and Images]]: generated UI icons and 2D art
- [[Sound and Music]]: generated SFX and music, ranked and mixed
- [[3D Models and Meshes]]: primitives, uploaded meshes, animation
- [[Open Cloud Recipes]]: the API calls for uploads, products, the page and places

## Owner and environment
Who the owner is, how they like to work, and the tools.
- [[Owner Preferences]]: taste and standing rules
- [[Working with the Owner]]: one main chat, how to ask, what needs a yes, reporting
- [[Milestones and Gates]]: keep going without asking; the four gates
- [[Zero HITL Roadmap]]: every step a human still does, and how to remove it
- [[Parallel Agents]]: subagents, forks, worktrees, models, the RAM gate, usage limits
- [[Studio MCP]]: what agents can do in Studio, and what not to touch
- [[Studio Save Watchdog]]: closes Studios stuck on "Save changes?"
- [[Environment]]: the owner's own machine, services and identity (`Personal/`, git-ignored;
  template in `Personal.example/`)
- [[ForgeGUI]]: a paid generation service (archived reference)

## Misc
- [[Qwen4 Local Workers]]: the homelab Qwen4 model as a typist for Opus; what to give it, the
  first run's lessons

## Case studies
Games we built, with their ids, decisions, numbers, results and reusable code.
- [[DigPower]]: an [[Incremental Simulator]]; numbers in [[DigPower - Catalogue and Pacing]]
- [[HarvestHex]]: a [[Roguelite Survivors]] game; [[HarvestHex - Milestone Log]],
  [[HarvestHex - Monetization and Pacing]]
- [[SpiritDrift]]: an [[Open-World Action RPG]] where you are a car (in progress)
- [[BuildMarbleRun]]: a build-a-track [[Tycoon and Idle]] game, a toy marble run (in progress)
- [[ToyFactory]]: a [[Factory and Automation]] game with a timed Build-Off mode (in progress)
- [[SailHome]]: an [[Incremental Simulator]] built on distance runs: sail a toy duck through waves (in progress)
- [[RetailHideout]]: a [[Stealth and Hide]] game: hide in a mega-store overnight, keep a night streak, steal from rivals (in progress)
- [[HaulBrawl]]: an objective [[Shooter and Combat]] game: grab props with a physics gun, score the kg in your base at the whistle (in progress)
- [[DinoDig]]: an [[Incremental Simulator]] of the dig-and-sell kind: dig down through the ages, sell fossils, hatch dinosaurs that dig with you (planned)
- [[GooBlast]]: an [[Incremental Simulator]] built as a blast-jump speed obby: lay goo stickies, pop them, launch; +1 sticky per rebirth (planned)
- [[RailRaid]]: an inverse [[Tower Defense]] game: a 3D printer prints an attack train, and you lay its track through turret forts; async raids on player forts (planned)
- [[ScrapSpire]]: an [[Incremental Simulator]] you can beat: crunch junk into a 100-floor Spire, print bots that take over each job, print the Colossus at the top (an implied betrayal), and spend Gems so the next climb is faster (planned)
- [[Ads Tests]]: every paid ad test and its result

## Lessons
[[Lessons Index]]: every mistake turned into a rule, by topic:
[[Agent and Workflow Lessons]], [[Studio and Tooling Lessons]], [[Design and Balance Lessons]],
[[Monetization and Policy Lessons]], [[Launch and Marketing Lessons]]. The old dated table is
[[Lessons Log (chronological)]] (archived, not updated).

## Glossary
[[Glossary]]: Roblox, business and tooling terms, and a table mapping Roblox pieces to the web
stack.
