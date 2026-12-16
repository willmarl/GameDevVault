---
tags: [case-study, game]
status: v2 re-planned 2026-12-15 after Gate A; M0b Studio grey-box in progress
---
# RailRaid

## 1. Summary
**v2 (current, 2026-12-15 after Gate A):** a 3D voxel PvPvE rail game. In matches of about 20-25 min, each player has a 3D printer as their base. Rich ore sits far away, past monster valleys and through mountains. You dig tunnels with a drill (Roblox Terrain), lay rails, and design modular trains at the printer: Drill, Cargo, Turret, Borer, Ram and Repair wagons. The trains mine, haul and fight, but only on the track you build. Night waves of Gnawers chew exposed rails, and tunnels are safe. First to print the Titan Train wins. Monsters are built first, then rival players. The meta is Blueprints, unlocks and cosmetics, and the store is cosmetics-only. Plan: RailRaid `docs/plan.md`.

**Gate A, v1 rejected (owner, 2026-12-15):** "im not liking the html, i think it quite literally inverse tower defense ... i was imagining something like starcraft long distance mining and voxel like game where can like dig through mountain for more shielded protect route ... i was aiming for 3d action game, where you build/place tracks and have 3d printer print trains to do your bidding". The owner's later answers: PvPvE with monsters first, matches, and the character builds, digs and fights. For the trains: "surprise me". The lesson: a short pitch line ("inverse tower defense") was read literally. Ask what the player *sees and does in 3D* before building a 2D prototype, and prototype a 3D spatial game as a Studio grey-box.

**v1 (rejected at Gate A), kept for the record:** An inverse [[Tower Defense]] game ([[Tower Defense#Inverse tower defense]]). A 3D printer at the
fort gate prints an attack train, wagon by wagon, from the player's print queue. The player lays
its track live, ahead of the nose, through an enemy fort's turrets, walls and mines, and tries to
get as many wagons as possible into the station. Wagons that arrive unload Scrap, and a raid
earns 1-3 stars. There is a campaign of 15 forts in 3 worlds. Players also build their own fort
on a hub plot, which others raid as a saved snapshot (async PvP for Trophies).

Started 2026-12-15 from the owner's pitch: "a game about trains, need to upgrade train and maybe
build train tracks". The owner wanted it to be fun, not researched ("i dont care if it flops").
Working titles (final at Gate D): Rail Raid, Track Attack, Print & Raid.

**Hook:** "your printer prints an attack train, and you lay its track straight through the enemy
fort."

### How the pitch was chosen (2026-12-15)
Three rounds of closed options. The rejected pitches are kept so they aren't offered again:
- **Round 1, all on the owner's "infinite-Z belt printer prints trains" idea:**
  - A: Print Snake. The printer prints an endless train on your plot and you lay track ahead of
    it, like Snake.
  - B: Rail Raid. The owner said pitch A "kinda reminds me of like a inverse tower defense"; B
    leaned into that.
  - C: the locomotive prints its own track while you steer it.
  - D: Printer Derby, a race to lay track.
- **Round 2, asked for "resource gathering or something repetitive but can upgrade":**
  - E: plastic miner.
  - G: junk recycler.
  - H: corn-to-filament farm. PLA really is made from corn.
  - J: Rail Raid plus gathering.
  The owner was torn between G and H.
- **Round 3, G as a junk world with the WALL-E opening as mood:**
  - G1: a cube compactor robot.
  - G2: cube towers.
  - G3: a magnet crane.
  - G4: dust storms.
  G2 became a separate idea, which the owner **parked**: a post-apocalyptic automation game where
  bots build a Babel-style tower and the endgame is 3D-printing a deity. The owner then went back
  to B.

### Owner decisions
| Question | Answer |
|---|---|
| Pitch | B, inverse tower defense with a train printer |
| Research | None; made for fun |
| Live track laying vs Plan + switches | **Open:** the Gate A prototype has both behind a toggle |

## 2. IDs and repos
| What | Value |
|---|---|
| Repo | private `willmarl/RailRaid`, local `<workspace>\RailRaid` (StudStart base preset) |
| Plan | `docs/plan.md` (the approved `/plan-roblox` plan) |
| Prototype | `prototype/index.html`, `window.RailRaid` + `update(dt)` (M0, Gate A) |
| Universe / place | not created yet (Gate C) |
| Store | all ids 0 until launch |

## 3. What we built vs the checklist
Against [[Genre Feature Checklist]], from the Tower Defense column (plan state, 2026-12-15;
nothing built yet).
- **Main MVP rows:**
  - the group reward chest, a friend boost (+10% Scrap, max 5), the favourite prompt, the
    feedback mailbox;
  - leaderboards: Top Spenders, Top Trophies, Top Stars;
  - the juice rows, hit feedback, and pitch ramping on station unloads;
  - sub upgrades (printer tiers, 9 wagons at levels 1-10), an account level (unlocks fort
    slots), the big roster (9 wagons, 8 turrets), unlock goals (beat a fort);
  - plot ownership (your fort), both build modes, item simulation as data, the owner dev skip;
  - the run loadout bar (the print queue), the result screen, TP buttons;
  - stat ladder passes (x2 / x4 / x8 Scrap), the top-up, Reprint (campaign only), cosmetics,
    pity on the cosmetic crate, the starter pack;
  - spin, free x2, daily, quests.
- **New rows from this game:**
  - **Async base raids**;
  - **Live route under fire**.
- **N/A:** rebirth, offline earnings, the minimap, limited stock, the sell shop.
- **Post-launch:** co-op raids (parties), gifting, achievements, seasons, events, playtime gifts.

## 4. Decisions and why
- **The train stops at the end of the track, it doesn't derail:** sitting inside turret fire is
  already harsh.
- **One place, with private raid arenas:** no teleports or reserved servers, so the core loop
  doesn't wait for Gate C.
- **Async PvP:** it works with one player online, and the defender loses nothing; a defence wins
  Trophies.
- **No Robux power in PvP:** passes speed up Scrap only, and Reprint is campaign only.
  Cosmetics carry the store.
- **The free 3D camera in raids:** the character runs ahead of the train. A "Watch train" toggle
  is the only follow camera.
- **The track uses BuildMarbleRun's snap-to-end controls:** Left, Straight, Right, Special. They
  are proven on phones ([[Tycoon and Idle#Build-a-track tycoons]]).

## 5. Numbers
Planned prices (R$, all ids 0 until launch):

| Item | R$ |
|---|---|
| x2 / x4 / x8 Scrap | 49 / 99 / 199 |
| Reprint (campaign only, after one free) | 19 / 39 / 79 |
| x2 Scrap boost, 15 min | 29 |
| Scrap packs S / M / L | 29 / 99 / 299 |
| Starter Pack (48 h) | 99 |
| Paints / horns / smoke | 49-149 / 29-79 / 49-99 |
| Galaxy Express set (anchor) | 699 |
| Skip Day / Unlock All | 29 / 99 |
| Spins 3 / 10 | 29 / 79 |

Pacing targets:

| Target | Window |
|---|---|
| First printed wagon | under 5 s |
| First Scrap | under 15 s |
| First upgrade | under 2 min |
| Fort 5 (PvP unlocks) | 15-20 min |
| World 2 | 40-60 min |
| World 3 | 2-3 h |
| Campaign 3-starred | 8-12 h |
| Raid length | 60-90 s fresh to 2-3 min late |

## 6. Results
None yet.

## 7. What we'd do differently
- **A "for fun" pitch wants options, not research.** The first `/plan-roblox` pass fanned out to
  market research and asked about genre overlap, and the owner stopped it. Three quick rounds of
  four vivid options found the game. A passing remark ("reminds me of inverse tower defense") was
  the best pitch of the session.

## 8. Reusable code
None yet.
