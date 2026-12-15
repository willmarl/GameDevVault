---
tags: [case-study, game]
status: in progress; the rest of the game built in parallel waves (round 8, 2026-12-14/15), wave 3 look and playtest fixes, then the owner's playtest and Gate C
---
# HaulBrawl

## 1. Summary
A 4v4 objective shooter ([[Shooter and Combat#Objective shooters (aim isn't the skill)]]) with a
grab gun: players grab unanchored props and haul them to their team's base, and the score is the
**kg of props in your base at the whistle**. Weight is the one number behind everything: points,
damage, how slowly a prop follows the crosshair, and how slowly you walk while carrying it. A
miss still moves stuff, so aim helps and never decides. Setting: **Moving Day** (two moving crews
with tractor-beam guns, two vans outside a stuffed house). Mode: **Haul War**. 3-minute matches.
Started 2026-12-02.

Working titles (final at Gate D): Haul Brawl, Yoink Squad, Grab & Go.

### Owner decisions (2026-12-02)
| Question | Answer |
|---|---|
| Mode | **Haul War**: most kg in your base at the whistle |
| Setting | **Moving Day**: two moving crews, two vans, a stuffed house |
| Camera | **Both views**: over-the-shoulder third person by default, a setting and full zoom-in switch to first person |
| Folder | Work in `<workspace>\HaulBrawl` |
| Gate A | "Fun, go to Roblox" |

## 2. IDs and repos
| What | Value |
|---|---|
| Repo | `<workspace>\HaulBrawl`, the owner's private GitHub repo `HaulBrawl` |
| Plan | `docs/plan.md` |
| Prototype | `prototype/index.html` (one file, top-down 2D, headless sim) |
| Grab spike | `spike/` (scratch place, kept out of git and `build/`) |
| Universe / place | not created yet (Gate C); one place, server size 8 |
| Store | all ids 0 until launch |

## 3. What we built vs the checklist
Against [[Genre Feature Checklist]] (plan state, 2026-12-02; nothing built yet):

| Feature | Plan | Status |
|---|---|---|
| Like + join group reward | MVP (StudStart `freerewards`) | planned |
| Friend boost | N/A (a stat bonus breaks PVP; a coin bonus maybe later) | planned |
| Favourite prompt | MVP | planned |
| Gifting | post-launch | planned |
| Leaderboards | MVP: Top Spenders, Top Level, Top Hauler (lifetime kg) | planned |
| Feedback mailbox | post-launch | planned |
| Parties and matchmaking | MVP (simple): one place, rolling matches, friends join friends' servers | planned |
| +N pop-ups | MVP ("+25 kg" on every deposit) | planned |
| Screen confetti | MVP (win, level-up, purchase) | planned |
| Pitch ramping | post-launch | planned |
| Robux purchase effect, thank-you line | MVP | planned |
| Hit feedback | MVP (hit marker, damage number, thud scaled by mass) | planned |
| Rebirth, sub upgrades, tech tree | N/A (no power progression) | planned |
| Achievements / medals | post-launch (quests cover goals) | planned |
| Account level | MVP | planned |
| Big roster | N/A as weapons; 15+ prop kinds by weight instead (M1 ships 6) | planned |
| Unlock goals | post-launch | planned |
| Owner dev skip | MVP (end match, spawn Prize, set teams) | planned |
| Run loadout bar | N/A (the HUD shows the held prop's weight) | planned |
| Minimap | N/A (small arena) | planned |
| Results screen | MVP (kg, KOs, MVP, XP, coins) | planned |
| Phase clock | MVP (the match clock, server time) | planned |
| Stat ladder passes | N/A (never sell power) | planned |
| Top-up | MVP (coins are sold) | planned |
| Cosmetics | MVP (the main income) | planned |
| Season pass, seasons | post-launch | planned |
| Starter pack | post-launch | planned |
| Free spin, free x2 boost | N/A | planned |
| Daily reward | MVP (StudStart `daily`, pays coins) | planned |
| Daily / weekly quests | MVP (StudStart `quests`) | planned |
| Playtime gifts | post-launch | planned |
| Events | post-launch (a winter event fits the ornaments) | planned |
| Server hit checks, anti-cheat | MVP (physics props are the main exploit surface) | planned |
| Physics props you grab | MVP (new row) | planned |
| Zone score at the whistle | MVP (new row) | planned |

## 4. Decisions and why
**Mode and score**
- **Score where the stuff ends up.** Splatoon works because a miss still paints the floor. A grab
  gun's output is moved stuff, so the score is where the stuff is when time runs out. Hitting
  players only matters because it stops them moving stuff.
- **Weight is the one number:** points, damage, follow speed, carry slowdown. A piano (200 kg)
  scores and hits like a truck but crawls; an ornament (1 kg) flies at once, scores 0, does 1 HP
  and shatters. Heavy props can't be flicked onto a head, so skill moves from aim to timing,
  position and teamwork (guns on one prop add their pull).
- **A late comeback event:** a 600 kg Prize lands mid-map at 1:00 left; one gun barely moves it,
  three together can.
- **Ornaments score 0 and shatter:** free ammo from "ornament trees", so defending never costs
  your own score.
- **Health with knockouts**, plus a forced drop on any 10+ hit, so knocking a hauler matters
  even without a KO.
- **The grab snaps to the prop nearest the crosshair** in a wide cone: aim is for throwing only.
- 4v4, 3:00 (Splatoon's proven size and length), all in config, starting from 1v1 with
  join-in-progress. One place with rolling matches: no teleport risk, fills faster at launch.

**Roblox shape**
- **Physics is the riskiest part:** milestone 0 compares client network ownership
  (`SetNetworkOwner` plus a capped `AlignPosition`, server checks speed and range) with Server
  Authority, by feel at 150 ms and on a phone-class frame budget, before any game code.
- The server owns scores, clock, HP, damage, KOs, pins, coins, XP and saves; hits are checked
  from prop mass and velocity near characters, never trusted from the client.
- **Both camera views:** the gun aims along the camera ray through the crosshair in both; grab
  range is measured from the character, so third person cannot reach further.
- **Phones first:** right thumb has Grab (hold), Launch, Pin; grab cone and hold distance are
  automatic.

**Store**
- Cosmetics only (gun skins, beam colours, KO effects, hats, emotes), no paid random items,
  power never sold or levelled ([[Shooter and Combat#Design rules]]).

## 5. Numbers
Starting values (all in config, tuned by the sim). Pillar numbers the prototype sim must hit
before Gate A:

| Pillar | Target |
|---|---|
| 4 haulers with poor aim vs 4 fighters with perfect aim | haulers win 70%+ |
| Sharp-aim mixed team vs casual-aim same mix | 55-70% |
| Team behind at 2:00 still wins | 25%+, at least 1 lead change per match |
| Blowouts (winner over 3x the loser's kg) | under 20% of matches |
| Knockouts per player | about 1-2 a minute |

Prop weights (kg): ornament 1, lamp 5, chair 10, crate 25, fridge 80, piano 200, Prize 600.
Carry slowdown: walk speed x (1 - 0.5 x m / (m + 100)). Gun range 45 studs. Pin: 3 per player.
Tuned (prototype sim, 2,000 matches x 5 seeds, 4v4; the Lune port in `tools/sim/` matches it
row for row, `tools/sim/PARITY.md`): haulers beat fighters 0.80-0.82, sharp aim beats casual
0.58, team behind at 2:00 wins 0.31-0.36, blowouts 0.02-0.03, 1.28 KOs per player per minute,
first deposit median 8.1 s. Damage 0.12 x m x (v - 6), cap 75; regen 8/s after 5 s; a
restock of half the field at 1:30 elapsed (without it, blowouts ran 18-25%).

Roblox grab gun (Server Authority, spike/REPORT.md): pull force 1,500 per gun (a = F / m), max
90 studs/s, braking at sqrt(2ad) x 0.8; launch 600 / m capped at 90 with 0.8 s of float. A
10-stud aim move takes a piano 1.88 s, an ornament 0.17 s, at every ping.

## 6. Results
- **Milestone 1 (2026-12-02):** five builders in worktrees (grab gun, arena, match flow, combat,
  sim port), then three fix builders after the AI playtest and drift check; 1,053 Lune checks.
  Verified in Studio: grab and hold, base scoring, results and coins, damage and knockback,
  PivotTo under Server Authority with no client rubber band.
- **The playtest's main find:** a new player grabbed only ornaments (the nearest props, 0
  points) and hauled 0 kg with no explanation ([[Design and Balance Lessons#The nearest prop scored nothing]]).
  Fixed with a held-prop readout, control hints, a base marker and lobby practice props.

- **Rounds 2-5 (2026-12-02..03):** five gun types (Grab, Katamari, Repulsor, Vacuum, Tether), a
  practice range, three maps, and the mode seam with three more modes (Hill Weigh, Big Lift,
  Load Up), each tuned in the Lune sim before Studio. Details: the repo's `docs/handoff.md`.
- **Round 6 (2026-12-14, a new PC):** the owner kept every mode as built and added a real 15 s
  overtime to Hill Weigh (an optional `mode.overtime` hook asked before the whistle). A solo
  real-input Studio QA pass found 9 bugs and no console errors: world labels sized in studs that
  filled the screen up close (fixed with a distance cap), a cue that didn't follow a moved drop,
  a held prop's Highlight lost to the local smoothed copy, a tie-break with no even band, field
  furniture spawning in the scoring zone, and a mode with no per-player stat (no MVP). The
  Tether gun lost 92-98% in Big Lift; a leash boost on the safe alone brought it to 43-52%
  without touching Haul War.

- **Round 7 (2026-12-14):** the owner found all four modes fun; control notes built in parallel
  (no climbing, Z unfreezes the oldest freeze, the Tether wheel pushes and pulls, Vacuum hold-E
  unload).
- **Round 8 (2026-12-14/15): the rest of the game as parallel waves** (the owner: "cant work in
  parallel with lots of sub agents?"). Wave 0 (the main chat): an actor seam so server bots read
  as players, reserved names, save fields, the plaza footprint and spots. Wave 1: six builders at
  once (bots, hub plaza, cosmetics and shops, the campaign place and level 1-1, prop art, map art).
  Wave 1b and 2: bot brains per gun and per mode, sounds and music, levels 1-2 to 1-5, the boss
  (a rival bot crew), security, performance, phones, the grab jam fix. About 25 builders in
  ~14 hours; the main chat merged every branch (four real conflicts) and the checks went from
  4,300 to 5,800. End-of-wave reviews found what the checks missed: overlapping signs, a bare
  green world, the campaign floating in the sky, a bot error flood, a campaign lock bypass.
  Owner decisions: the hub in the same place, bots fill empty slots, 1 world for the MVP, free
  part-built models.

## 7. What we'd do differently
- Copy the prototype's tuned numbers into the shared config before the builders start; the
  spike's launch value slipped in ([[Design and Balance Lessons#A spike's tuning number replaced the prototype's]]).
- Push the shared base and each merge wave before spawning worktree agents
  ([[Agent and Workflow Lessons#Worktree agents started from a stale branch]]).
- Spawn points belong in front of any shelter, never inside it: spawning in the van trapped the
  camera.

## 8. Reusable code
- `src/game/shared/Haul/Sim.luau` + `GrabMath.luau`: a Server Authority grab gun (shared
  simulation, AlignPosition per gun, braking, co-op forces add, scriptable InputActions).
- `tools/sim/`: a Lune port of a prototype's headless match sim with a parity check
  (`tools/checks/haul_parity.luau`, mulberry32 bit-for-bit with the JS).
- `src/game/server/Haul/Arena/Stock.luau`: a pure despawn-and-cap rule for endless ammo props.
- `src/game/shared/Haul/Modes/Types.luau` + `Registry.luau`: a pure game-mode seam (new / tick /
  scores / winner / optional overtime, actions the server carries out, the same calls in a Lune
  sim).
- `src/game/shared/Haul/Actors.luau` + `server/Haul/Bots/*`: server bots that drive the players'
  own gun and movement code (virtual inputs), with per-gun brains ported from a Lune sim.
- `src/game/client/Haul/Art/PropLooks.luau`: detail models built on each client from a server
  mark (cut prop replication 4x).
- `src/game/client/Haul/Modes/LabelCap.luau`: stops a world-sized BillboardGui growing past a
  set size up close (a StudKit WorldText `maxPx` candidate).
Candidates: the weight-driven pull and damage formulas, the zone-score tracker, the
grab spike's network-ownership vs Server Authority comparison.
