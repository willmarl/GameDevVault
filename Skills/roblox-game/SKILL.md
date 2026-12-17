---
name: roblox-game
description: Build a whole Roblox game for the owner from a short prompt, following their GameDevVault compendium - from the plan and an HTML prototype through the Roblox build, store, art, sound and launch, running milestone after milestone without asking and stopping only at the owner gates. Use whenever the owner asks to make, start, prototype or continue one of their Roblox games in their workspace folder (next to the GameDevVault; a "+1" game, a simulator, a roguelite, or a pitch like "make a game where..."), or invokes /roblox-game. Not for EngineerLab, which has its own rules.
---

# Make a Roblox game (the owner's way)

The knowledge lives in the GameDevVault, the folder two levels up from this skill
(`<vault>/Skills/roblox-game/`; resolve the junction to find it). It's an Obsidian vault;
`[[Name]]` links mean `Name.md` somewhere in it. StudKit, StudStart and the games sit next to
the vault, in the same workspace folder. This skill is the procedure. When a note and this file
disagree, the note is newer: follow it and fix this file.

## 0. Before anything
Read, in full:
- `Personal/Environment.md`: the owner's background, workspace, machine, generation services and
  git identity; it wins over the defaults below. If `Personal/` is missing, copy
  `Personal.example/` there (rename `Environment (template).md` to `Environment.md`) and ask the
  owner to fill it in at the first gate;
- `Home.md` and `Start a New Game.md`;
- the genre page: pick it in `Genres/Genre Index.md`, then read `Genres/<Genre>.md` (write a new
  genre page first if none fits), and the case study of the closest game in `Case Studies/`;
- `Owner and Environment/Owner Preferences.md`, `Owner and Environment/Working with the Owner.md`
  and `Owner and Environment/Milestones and Gates.md`;
- `Lessons/Lessons Index.md` (then the topic lesson pages for what you're about to build).

If the game already has a case study under `Case Studies/`, read it and the project's
`docs/handoff.md`, then continue from where that left off.

Explain Roblox things at the owner's level (their background is in `Personal/Environment.md`).
Give options with a recommendation; decide prices yourself, with reasons, and never ask the
owner to set or confirm them (`Business/Monetization and Pricing.md`).

## HARD RULE: swarm builds, no cap
The canonical page is `Owner and Environment/Parallel Agents.md` (the swarm rule, never fork, the roster and models, the RAM gate, usage limits, one writer per repo); read it, it wins
over this summary. The owner asked for this explicitly (2026-11-26), and it overrides any
default to avoid spawning agents. **Swarm (owner, 2026-12-16):** "i dont want slow build, id
rather have swarm to get build faster": the same work costs about the same tokens either way,
so there is no roster cap and no holding back to save usage.
- **Building:** split the work as finely as its files allow; every independent piece goes to its
  own subagent in its own worktree, all started together in one message, however many that is.
  Build alone only the shared base they all need, and the merge. The only limits: one owner per
  file, and Studios under the RAM gate.
- **Checking and assets run in parallel too:** the drift check, the AI playtest, the pacing
  runs, icon and sound generation, and doc/research work each get their own agent. Run them
  alongside the build wherever they don't depend on it.
- **Before every build step, ask "what here can run at the same time?"** A milestone built one
  feature after another in one session breaks this rule.
- **Small jobs too, and every handoff:** even a one-feature job has the builder, the checks
  writer, a reviewer (StudKit/phone rules) and an audit agent started together; the session
  that gets the job orchestrates and merges. Every brief sent to another session
  (Remote Control, a side session) says so: "be the orchestrator, not the builder;
  start parallel subagents in one message". A receiving session runs at Opus, high effort.
- **Models (Claude picks; the owner left it to us):** orchestrators, builders and checks writers
  run on Opus at high effort. Read-only helpers (reviewers, balance runs, audits, log readers)
  run on Sonnet (`model: "sonnet"`).
- **Studio never disturbs the owner** (the "Opening and closing Studio" section of
  `Parallel Agents.md`). Every Studio launch, yours or a subagent's, goes through
  `powershell -NoProfile -ExecutionPolicy Bypass -File <vault>\Tools\studio-launch.ps1 -Place build\<you>.rbxl -Owner <you>`:
  as many agent Studios as RAM allows (4.5 GB each against total RAM - 1 GB; no count cap), one per owner, opened minimized
  at low priority, with a focus guard that hands focus back if Studio jumps in front of the
  owner's game. Exit 1 = no room: finish with Lune checks. Close it with
  `studio-close.ps1 -Owner <you>` the moment you stop needing it; the orchestrator runs
  `studio-close.ps1 -Place agent-<id>` on every builder that reports. Agents that don't open
  Studio need none of this. Subagent briefs say this.
- **One main chat (owner rule; `Owner and Environment/Working with the Owner.md`):** the owner
  talks only in the chat that started the work. Subagents and side sessions never ask the owner anything. They send questions and gate items
  back to the main chat, which asks the owner, collects the answers and passes them on. A side
  session ends with a report to the main chat, not a question to the owner.
- **The 5-hour usage window** (the "Usage budget and limits" section of `Parallel Agents.md`):
  it may run out mid-milestone. Keep `docs/handoff.md` and the worktree branches current, so
  the next session after the reset resumes at once.

## 1. The run
Keep going from step to step **without asking**. Stop only at the four gates in
`Owner and Environment/Milestones and Gates.md`:
- **A** after the HTML prototype,
- **B** when the core loop is complete in Roblox,
- **C** when something only works published,
- **D** before launch, naming, money or ads.

Collect questions that can wait for the next gate. Write each decision you make alone in the
handoff note. **The target is a whole game in about 4 owner prompts**
(`Milestones and Gates.md#The 4-prompt game (the target)`): gates don't stop the build (keep
building the next milestones while the owner plays), the prototype is time-boxed to about an
hour, every owner playtest is preceded by `Engineering/Testing.md#Before every owner playtest`,
dashboard steps are the agent's (built-in browser, Open Cloud), and every report ends with
"nothing needed from you, next: X" or the owner's exact list, after cleaning up servers,
background tasks and finished agents.

1. **Plan** with the `/plan-roblox` skill (the owner's plan mode, which reads the genre page and
   walks `Genres/Genre Feature Checklist.md`): the pitch, the loop, pacing targets, the Roblox
   shape (what's server-side, where Robux fits), milestones. Make it original: no copying a
   specific game's names, art or content.
2. **HTML prototype**: one file in `<workspace>\<Game>\prototype\`, with `window.<X>` state,
   dev keys and a built-in headless sim (`Design/Economy and Balance.md`,
   `Design/Design Process.md`). Tune it with the sim at fresh, mid and high meta. Emoji are
   fine here only. Before Gate A, run the headless browser check with a steps file that plays
   the loop (`node <vault>\Tools\proto-check\proto-check.mjs <path>\index.html <steps>.json`,
   see its README) and look at its screenshots. **Gate A.**
3. **Roblox build**, in the order in `Start a New Game.md` and the genre page's build order.
   **Start from StudStart** (`StudStart.md`; run in `<workspace>\StudStart`):
   `lune run new <Name> --preset base|simulator`, then `lune run add <feature> --into ..\<Name>`
   for each catalog feature the plan needs (`lune run list`), `lune run doctor --into ..\<Name>`
   before every gate, and in your own Studio the smoke runner
   (`return require(game.ServerStorage.Smoke.RunAll:Clone())` in execute_luau, Server).
   The agents then build only the game's own loop, balance and art.
   For anything the catalog lacks, copy generic code from the case studies' "Reusable code" tables
   (`Case Studies/DigPower.md`, `Case Studies/HarvestHex.md`) or StudKit, never game content.
   Riskiest first: the full core loop before hub, meta and store.
4. **For every milestone**, the loop in `Owner and Environment/Milestones and Gates.md`:
   1. Build **in parallel**: first build the shared base the features need (config, data shapes,
      remotes), commit it, then start one subagent per independent feature, each in its own
      worktree (`isolation: "worktree"`, all in one message), and merge them yourself
      (`Owner and Environment/Parallel Agents.md`). Build alone only what can't be split. The
      owner expects this on every milestone with 2+ features; a whole milestone built one feature
      after another in one session is wrong.
   2. Run `lune run tools/check`, the scripted pacing bot, the naive bot and the prototype parity check.
   3. Run the AI playtester (`Engineering/AI Playtester.md`).
   4. Fix what they find, then run the drift check.
   5. Write `docs/handoff.md`, commit, and move on.

   **Gate B** comes after the core-loop milestone. **Gate C** comes when teleports, the phone
   or real purchases need it.
5. **The trailer director**, in the store/art/sound milestone (never "the owner records raw
   footage"): port the trailer director from a case study's "Reusable code" table
   (`TrailerService`, `TrailerController`, `Config/Trailer`, `tools/trailer/assemble.luau`;
   HarvestHex has the two-place version) (`Launch/Trailer.md`). Write the game's own shot list (12-20
   shots of ~2 s, each one setting up its game state and camera move) with Dev panel shot
   buttons and pure red start/end slates, plus a check that every shot is valid and every
   caption is true. The owner records the shots in Studio with OBS; an agent assembles the cuts
   after the final name (Gate D).
6. **Launch:** work through `Launch/Launch Checklist.md` top to bottom (it links `Launch/*`
   and `Assets/Open Cloud Recipes.md` for each step). **Gate D** comes first.
   Before Gate D, prepare the **content rating answers** so the owner never has to ask what to
   pick (`Business/Content Rating.md`). Write `docs/content-rating.json` from what's actually in
   the game: search the code for combat, chat, purchases, random rewards, trading, AI and
   media, and give a `why` for every Yes and every judgement call. Start from the closest case
   study's `docs/content-rating.json` (DigPower or HarvestHex). Then run
   `python "<vault>/Reference/Content Rating/answer_sheet.py" docs/content-rating.json --out docs/content-rating.md`
   until it exits 0 (every question the form will show is answered). Hand the owner
   `docs/content-rating.md` at Gate D: it's click-by-click in the form's order.
   Also before Gate D, **localize** with the `/roblox-localize` skill (`Launch/Localization.md`):
   the keyed-text code pass, then the Creator Hub upload and languages in the built-in browser.

## 2. Rules that are easy to miss
- **Icons: never emoji in a Roblox build**, not even as placeholders. Use a StudKit icon if one
  fits, otherwise generate one with the owner's image generator (`Personal/Environment.md`) when
  the item is added (`Assets/Icons and Images.md`). All UI rules: `Design/UI and HUD Rules.md`.
- **UI is StudKit only** (`<workspace>\StudKit\SKILL.md`). Read `docs/MENUS.md`
  before any menu. **Start from blocks, not from scratch** (owner, 2026-11-29): on day one of a
  game, `lune run add HudShell SettingsMenu --into ../<Game>` (StudKit `docs/BLOCKS.md`) gives the
  whole HUD frame and Settings running on dummy data (foo, bar, baz); the game only fills each
  block's data table. Never spend owner prompts on making UI pretty: the blocks already are.
- **Every darkened buy button** offers the cheapest pack that covers the shortfall (top-up).
- **Camera:** free 3D by default. Lock it only when the game is built for a fixed view, and say
  so (`Design/Camera and Controls.md` has the per-genre table).
- **Numbers:** round (1,900, K only from 10,000) (`Design/Economy and Balance.md`). Genre-only
  rules (for simulators: multipliers in 0.5 steps or doubling) are on the genre page.
- **Money:**
  - All store IDs stay 0 ("Coming soon") until launch.
  - Any Robux or ad spend gets the exact amount confirmed first.
  - Paid random items show their odds.
- **Owner off the global leaderboards.** No loading screen. Warm up first draws.
- **Analytics** wired against Roblox's `rbx-instrument-analytics` skill before launch. At
  launch, add `analytics.json`, `docs/releases.md` and the `tools/analytics.py` shim (StudKit's
  shared tool); after launch, check numbers by the procedure in
  `Engineering/Analytics and Data.md` and `Launch/Post-launch Playbook.md` (decision rules
  first, fresh benchmarks from `Launch/Benchmarks.md`, fresh-subagent verdict).
- **Studio:**
  - Load Roblox's own skills (`list_roblox_skills`) before Roblox work.
  - Use your own Studio on your own build. Never Play in, or change, the owner's Studio.
  - Never use the owner's browser cookies or saved credentials.
- **Git:** add files by name, **never `git commit -a`**. Push only to the owner's private repos,
  and **push freely** there once the checks pass: don't ask (the owner, 2026-12-03: "Yes, push
  freely"). A push also carries other chats' commits on that branch: say so in the report.
  No secrets in repos.
- **Assets:**
  - Sound and music come from the owner's sound generator (`Personal/Environment.md`; earshot's
    catalogue by default), ranked with earshot (`Assets/Sound and Music.md`).
  - The game page art comes from StudKit `tools/thumbgen` (`Launch/Store Page and Art.md`).

## 3. Only the owner can
The owner's goal is to few-shot a whole game: their part is playtests, a one-time publish and
permission toggles, and recording the trailer shots (one Dev panel button each). Everything else is agents.
- judge fun (gates A and B), and playtest on a phone and with an alt;
- **create the game once** (no API makes a universe or adds a place): publish the start place
  as a new game, add the other places in Asset Manager, publish each into its slot. Name extra
  places "<Game>: <Role>" (e.g. "Harvest Hex: Match"; an agent can rename them over the API,
  `PATCH .../places/{p}?updateMask=displayName`, scope `universe.place:write`);
- **make an Open Cloud user API key** at the first owner gate (scopes in
  `Assets/Open Cloud Recipes.md`), so agents upload, publish and sell without Studio; grant the
  Studio MCP permissions (Assistant > Manage MCP Servers > MCP Permissions) only for what needs
  Studio. Every remaining owner step and how to remove it: `Owner and Environment/Zero HITL Roadmap.md`;
- record the trailer shots: in Studio (Test > Clients and Servers, 1 player, Studio API
  access off), press each shot button with OBS running; the red slates mark the cuts;
- make real purchases on the alt;
- pick the final name;
- approve spending, and making the game public.

After the one-time setup, agents do the rest through `open_cloud_invoke` (load
`rbx-open-cloud-usage` and `rbx-permissions` first, and get the owner's yes for anything public
or that can't be undone):
- place files only with an owner API key: `open_cloud_invoke` can't send a `.rbxl` (asset types
  only). With the key in `~\.opencloud\api-key.txt` the agent publishes each place itself (Place
  Publishing API, `Assets/Open Cloud Recipes.md#Publishing a place`); without it the owner publishes
  each place from Studio (File > Publish to Roblox As > the game > the place). Either way, batch
  every code change so each round publishes once;
- the title and description (Universes), the server size (Places);
- the icon and page thumbnails (Assets `updateMask=icon` / `previews`), homepage thumbnails
  (Thumbnail Personalization);
- game passes and developer products, created off sale until launch, with their IDs written
  into the config;
- image, sound and music uploads (Assets).

Not available over the API: earnings, moderation, ratings, collaborators, ads. Ask for all
owner steps at the gates, together, with exact steps, in the main chat.

## 4. Keep the vault alive
The vault is a general Roblox wiki, not a guide to one game
(`Owner and Environment/Working with the Owner.md#Keeping the vault and StudKit current`).
- When the owner corrects something, put the rule on its **topic or genre page** in general wiki
  voice, with this game as an `> Example (<Game>):` callout. `Owner and Environment/Owner
  Preferences.md` is for taste only.
- Route each rule to the right repo: a UI rule that fits any game goes to StudKit's docs, a
  design or process rule to the vault, a genre-tied UI rule to both.
- When something breaks, add a lesson to the matching `Lessons/` topic page (Symptom / Cause /
  Rule / Example) and its line in `Lessons/Lessons Index.md`; state the rule once, on its
  canonical page.
- Keep the game's case study in `Case Studies/` current (ids, decisions, numbers, results,
  reusable code), and add it to `Home.md` and `Genres/Genre Index.md` when it's new.
- Commit the vault as the owner's git identity (`Personal/Environment.md`). Changes to
  `Personal/` go to its own repo, never the vault.
- Update StudKit's docs when the owner teaches a UI rule that generalises.
