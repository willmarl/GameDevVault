---
tags: [case-study, game]
status: in progress; plan approved, M0 (HTML prototype and grab spike) starting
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
| Folder | Work in `H:\catwork\HaulBrawl` |

## 2. IDs and repos
| What | Value |
|---|---|
| Repo | local `<workspace>\HaulBrawl`, no remote yet |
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
Final numbers: to fill after the sim.

## 6. Results
None yet.

## 7. What we'd do differently
Nothing yet.

## 8. Reusable code
None yet. Candidates: the weight-driven pull and damage formulas, the zone-score tracker, the
grab spike's network-ownership vs Server Authority comparison.
