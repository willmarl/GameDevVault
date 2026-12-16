---
name: plan-roblox
description: Plan a new Roblox game (or a big new milestone of one) the owner's way, instead of generic plan mode. Use when the owner invokes /plan-roblox, asks to plan, pitch or design a new Roblox game, or asks what a game needs before building. Enters plan mode and produces the plan from the GameDevVault (pitch, loop, pacing, the genre feature checklist walked row by row, monetization, retention, the Roblox shape, milestones and gates, and the parallel-agent build split), asks the owner only the real decisions, then hands the approved plan to /roblox-game.
---

# Plan a Roblox game (the owner's plan mode)

Generic plan mode doesn't know the owner's rules. This one does. The vault is the folder two
levels up from this skill (`<vault>/Skills/plan-roblox/`; resolve the junction to find it).

## 0. Enter plan mode and read
1. If not already in plan mode, call `EnterPlanMode` (load it with ToolSearch if it's deferred).
   Plan mode is read-only, so the plan file is the only thing you write.
2. Read, in full:
   - **the genre first:** `Genres/Genre Index.md`, then the genre page that matches the pitch's
     core loop (`Genres/<Genre>.md`), then the case study of the most similar game in
     `Case Studies/` (`DigPower.md` for an incremental simulator, `HarvestHex.md` for a
     roguelite; the closest one for anything else), for what worked and what didn't. If no genre
     page fits, research the top games of the genre and write the page first (the Genre Index
     says how);
   - `Personal/Environment.md` (the owner's background and setup; if `Personal/` is missing,
     note in the plan that the owner should fill in `Personal.example/` first);
   - `Home.md`, `Start a New Game.md`, `Owner and Environment/Owner Preferences.md`,
     `Owner and Environment/Working with the Owner.md`, `Lessons/Lessons Index.md`;
   - `Genres/Genre Feature Checklist.md`;
   - `Design/Design Process.md`, `Design/Core Loop and Session Design.md`,
     `Design/Progression Systems.md`, `Design/Economy and Balance.md`,
     `Design/Onboarding and First Minute.md`, `Design/World and Level Layout.md`,
     `Design/Camera and Controls.md`;
   - `Business/Monetization and Pricing.md`, `Business/Monetization by Genre.md`,
     `Business/Retention and Live-ops.md`, `Engineering/Leaderboards.md`,
     `Engineering/Multiplayer and Places.md`;
   - `Owner and Environment/Milestones and Gates.md`,
     `Owner and Environment/Parallel Agents.md`.
   Fan the reading out to parallel read-only agents (`model: "sonnet"`) if it's slow; the owner
   wants parallel work.
3. Explain Roblox terms at the owner's level (their background is in `Personal/Environment.md`).

## 1. The plan file, in this order
1. **Pitch:** one line, the fantasy, the genre, the reference games by *mechanic*. Original: no
   names, art, characters or levels copied from a specific game, and no one else's IP (`Genres/Genre Index.md`, "Picking a genre").
   Propose 3 working titles; the final name waits for Gate D.
   **First pass the cheap checks** in `Design/Design Process.md` ("Before the plan"): the
   one-sentence hook a kid would retell, the fantasy's hands-on verbs kept as verbs, the genre
   free in the workspace. No hook: offer 2-3 twists or park it; don't plan around it.
2. **Core loop:** what the player does every 10 s, every minute, every session; the number or
   goal that always goes up (the genre page names it: the stat in a simulator, the run timer
   and level in a roguelite, the stage in an obby).
3. **Meta progression:** the genre's long-term systems (prestige or rebirth, a meta shop between
   runs, unlocks, the account level, collectibles), everything feeding **one multiplier stack**
   (`Design/Progression Systems.md`).
4. **Pacing targets:** first reward in under 5 s; the genre page's session or run targets (first
   prestige, run length, stage time); targets at fresh, mid and high meta. These become the
   pacing bot's asserts.
5. **The genre feature checklist:** copy the table from `Genres/Genre Feature Checklist.md`,
   start from the genre's default column, and set every row to **MVP / post-launch / N/A**,
   with a one-line reason for THIS game. Add
   any feature the pitch needs that the list lacks, and say it belongs in the vault list.
6. **Monetization:** the price table per `Business/Monetization and Pricing.md`, with what to
   sell from `Business/Monetization by Genre.md`:
   - prices ending in 9, a cheap first buy, ladders getting cheaper per unit, an expensive anchor;
   - paid random items show their odds;
   - the top-up on every darkened buy;
   - gifting;
   - store IDs at 0 / SOON until launch.
   Decide prices yourself, with reasons (owner rule): never ask the owner to set, pick or
   confirm a price, and don't list prices among the owner's questions.
7. **Retention:** the checklist's MVP retention rows, with numbers (spin interval, daily
   calendar, friend boost %, favourite prompt timing).
8. **The Roblox shape:**
   - places (Hub + game place? teleports and reserved servers?);
   - server vs client (server authority, what's client-only);
   - the save shape (ProfileStore);
   - the camera: free 3D by default, locked only if the game is built for it, and say so
     (`Design/Camera and Controls.md`);
   - phones first (text and tap floors, the thumbstick and jump zones);
   - UI is StudKit only, no emoji (`Design/UI and HUD Rules.md`);
   - analytics funnel steps (`Engineering/Analytics and Data.md`).
9. **HTML prototype scope:** what the one-file prototype proves before any Luau, time-boxed to
   about one hour of agent work. Gate A is the owner playing it; the StudStart scaffold starts
   right after approval and doesn't wait for it.
9b. **Reference teardown -> rows.** If the owner gave a reference video or screenshots, pull
   frames and write the teardown (`Design/Design Process.md#References`); every teardown row
   appears here as MVP, later, or not copied (with why).
9c. **Standing permissions:** ask the owner once, with the plan, for the standing permissions in
   `Owner and Environment/Working with the Owner.md#Standing permissions`.
10. **Milestones and gates:** M1, M2... in "Start a New Game" order (riskiest first: the core loop
    before the hub, meta and store). Each milestone lists its **parallel split**:
    - the shared base;
    - builders (Opus), checks writer (Opus) and Sonnet reviewers;
    - the AI playtest, the drift check, and the pacing bots.
    Mark gates A (prototype), B (core loop in Roblox), C (publish + MCP permissions) and
    D (name, going live: on sale + public, ads; never prices).
11. **The owner's steps**, listed up front: playtests, the one-time publish, permission toggles,
    trailer shots, Gate D decisions. Everything else is agents.
12. **Risks** and how the plan tests each one early.

**A game "just for fun":** when the owner says they don't care whether it sells, skip the market
research and the hook evidence. Pitch rounds come first: 4 short, vivid options in
`AskUserQuestion`, round after round, until the owner picks. Turn a passing remark into its own
option ([[RailRaid]]: "reminds me of an inverse tower defense" became the game). The vault's build
rules still apply.

## 2. Ask only real decisions
Use `AskUserQuestion` (allowed in plan mode) for what only the owner can decide: the fantasy,
taste calls, the camera when it's unclear, the scope cuts. At most 4 questions, each with a
recommended option first. Everything else you decide and write into the plan's "Decisions"
section with the reason (the owner reads it at the next gate).

## 3. Approve and hand off
Call `ExitPlanMode` with the plan. Once approved:
- write the game's case study (`Case Studies/<Game>.md`, same template as the others) and link
  it from `Home.md` and `Genres/Genre Index.md`;
- add new genre features to `Genres/Genre Feature Checklist.md`, and anything the genre page
  lacked to the genre page;
- hand off to `/roblox-game`, which runs the milestones (HTML prototype first, Gate A), with the
  owner's hard rules: parallel subagents, one main chat, Studio under the RAM gate.

## Also for a big new milestone
For an existing game, `/plan-roblox <milestone>` plans just that milestone: steps 1-4 shrink to a
recap from `docs/handoff.md`; steps 5-12 apply as above. Walk the checklist against the game's
current state (the status column in its case study's "What we built vs the checklist").
