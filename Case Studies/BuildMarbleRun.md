---
tags: [case-study, game]
status: in progress; M1 core loop in Roblox (Gate B next)
---
# BuildMarbleRun

## 1. Summary
A "build a ___" plot tycoon ([[Tycoon and Idle#Build-a-track tycoons]]): each player builds a
goofy toy marble run on a play mat in a giant kid's bedroom. Every placed piece banks cash per
second; every marble that rolls past scoops the bank up. Pieces come from a Toy Shop with
limited stock that restocks on a 2-minute timer; pieces can roll a mutation (Golden, Diamond)
when bought for cash. Rebirth resets cash only and unlocks new pieces, a bigger mat and a higher
piece limit. Marbles are collected from cash-only crates. Started 2026-12-02.

Working titles (final at Gate D): Build a Marble Run, Marble Mania Toybox, Tiny Marble Tycoon.

### Owner decisions (2026-12-02)
| Question | Answer |
|---|---|
| Building | **A1 snap to end**: the ghost piece snaps onto the open end of the run (like a coaster builder), and the marble follows a scripted path, so the run always connects and always pays |
| Theme | **T1 giant toy room**: players are tiny, plots are play mats on a bedroom floor, pieces are toys (wooden blocks, rubber-duck slide, toy-train lift, spring launcher, xylophone run, cup funnel) |
| Collection | **M1 collectible marbles** from crates, each with a cash multiplier and a speed, odds shown |

### Reference teardown (mechanics only)
The owner's reference was a screen recording of a "build a go-kart track" plot game:
- A plot with a Build mode (Rotate, Place, Delete, Exit); the ghost snaps to the open end; an
  inventory of owned pieces with counts and a rarity, plus Golden variants.
- Each placed piece banks its own cash ("14$ / $2/s" over it); the vehicle driving over it
  collects the bank (+$ pops). The finish piece earns the most.
- A track shop with stock per piece, cash or Robux per piece, a restock about every minute with a
  countdown, and a paid "restock now". Each bought piece rolls a mutation (Normal 93%, Golden 5%,
  Diamond 2%, odds shown), with a permanent paid luck pass.
- A booster shop with limited stock, vehicle crates (cash or Robux, odds viewable), a vehicle
  inventory (speed and cash multiplier), rebirth (needs cash and certain pieces placed; unlocks a
  bigger plot, a higher piece limit, new pieces, a new vehicle), world pads (expand plot, +5% cash
  forever, x2 speed, x2 cash), a free timed reward, save slots, auto-drive, leaderboards, top TP
  buttons, a starter pack.

## 2. IDs and repos
| What | Value |
|---|---|
| Repo | private `willmarl/BuildMarbleRun`, local `<workspace>\BuildMarbleRun` |
| Plan | `docs/plan.md` |
| Prototype | `prototype/index.html` (view) + `prototype/core.js` (rules) + `prototype/sim.js` (test bots, Node); contract `prototype/API.md` |
| Universe / place | not created yet (Gate C) |
| Store | all ids 0 until launch |

## 3. What we built vs the checklist
Against [[Genre Feature Checklist]] (plan state, 2026-12-02; every row is planned, nothing built
yet):

| Feature | Plan | Status |
|---|---|---|
| Like + join group reward | MVP (StudStart `freerewards`) | planned |
| Friend boost | MVP, +10% cash per friend, max 5 | planned |
| Favourite prompt | MVP | planned |
| Gifting | post-launch | planned |
| Leaderboards | MVP: Top Spenders, Top Cash, Top Rebirths (world posts) | planned |
| Feedback mailbox | MVP (a toy mailbox) | planned |
| +N pops, confetti, purchase effect, thank-you line | MVP | planned |
| Pitch ramping | MVP: the marble's pops climb a semitone per piece, so a run plays a tune | planned |
| Rebirth | MVP: cash-only reset, a checklist of required pieces | planned |
| Sub upgrades | MVP: piece tiers, rarities, mutations; marbles | planned |
| Earns offline | MVP: 50% of income per second, up to 4 h | planned |
| Plot ownership | MVP: 6 play mats a server | planned |
| Owner dev skip | MVP (dev panel) | planned |
| TP buttons at the top | MVP | planned |
| Stat ladder passes | MVP: x2 Cash, x4 Cash | planned |
| Top-up | MVP | planned |
| Pay to speed up time | MVP: Refill Stock (owner-requested exception) | planned |
| Pity | MVP (cash crates) | planned |
| Starter pack | MVP | planned |
| Free spin, free x2 after 10 min, daily, playtime gifts, quests | MVP (StudStart preset) | planned |
| Limited-stock shop with restock timer | MVP (new row) | planned |
| Sell shop | MVP (new row) | planned |
| Achievements, cosmetics, limited OP item, events | post-launch | planned |

## 4. Decisions and why
**Loop and building**
- Snap to end, not free placement: no aiming, so building works on phones; the run always
  connects, so every piece pays.
- Marbles follow a scripted path along the run, never physics: Roblox physics loops fail at
  random and lag on phones. Contraptions animate by timing, not collisions.
- Each piece banks its income, capped at 60 s, and the marble collects it: the marble's lap is
  the action that pays, so the per-second income still rewards watching.
- Height is a light constraint: pieces that would go below the floor run flat on it; drops,
  spirals and loops need height, and a lift piece (always buyable) gets it back.
- Pick up a piece returns it and everything after it to the inventory; pieces are never lost.
  Sell returns 50% of the cash price.
- Rebirth keeps the run, the inventory and the marbles; only cash resets.

**Store**
- Refill Stock (R$ 19) restores the pieces already shown to full stock. A new random draw for
  Robux would be a paid random item; a fixed, shown set is not. The free restock is every 2
  minutes and a common is always in stock, so nobody is ever blocked. This sells a wait made on
  purpose, which the checklist warns against; the owner asked for it.
- Robux piece buys (Rare 19, Epic 49, Legendary 99) are always Normal, no mutation roll.
- Marble crates are cash only (no paid random items); odds shown, pity included.
- No rebirth skip (tycoon rule).
- Shop stock is rolled per player from (user, UTC window), so the countdown is real and the
  server can recompute any window.

**Places**
- One place, 6 plots a server (server size 6).

## 5. Numbers
Planned prices (R$, all ids 0 until launch):

| Item | R$ |
|---|---|
| Refill Stock (repeatable) | 19 |
| Robux piece buy | Rare 19 / Epic 49 / Legendary 99 |
| x2 Cash pass | 149 |
| x4 Cash pass (needs x2) | 249 |
| Fast Marbles (x2 speed) | 99 |
| Lucky Mutations | 249 |
| +1 Marble Slot | 129 |
| x2 Cash boost, 15 min | 29 |
| Cash packs S / M / L (15 / 60 / 240 min of income) | 29 / 99 / 299 |
| Starter Pack (48 h) | 99 |
| Offline x2 on return | 29 |
| Galaxy Marble (anchor, fixed) | 699 |

Pacing targets: first pop under 5 s, first buy 10-20 s, next buy 1-3 min of income, mat full
at rebirth 0 in about 25-35 min, first rebirth 30-45 min, rebirths 2 and 3 at about 1.5 h and
3 h of play.

Prototype sim after the retune (10 seeds): rebirth 1 at about 37-40 min, rebirth 2 at about
81 min, rebirth 3 at about 190 min; the naive bot (on-screen guide only) never stalls. Rebirth
costs 140K / 4.8M / 180M / 300M / 800M.

## 6. Results
None yet.

### Round 9 owner notes (2026-12-08)
Playtest rules, each now on its topic page:
- Teleport and nav buttons never have a cooldown; the top buttons did nothing for ~3 s ([[UI and HUD Rules]]).
- Player words on labels: "My Plot", "Clear plot" (not "My Run" / "Clear run") ([[UI and HUD Rules]]).
- The build menu's "Toy Shop" shortcut closes the menu and teleports the player in front of the shop ([[UI and HUD Rules]]).
- Top row uncluttered: friends boost on the right; Free Rewards is a plaza chest with a floating label that opens on walk-up ([[UI and HUD Rules]], [[Retention and Live-ops]]).
- A Dev Gallery under the map shows every piece, toy and pet in labelled rows for art QA ([[Design Process]]).
- The R$ 699 Galaxy Marble must be the strongest marble; cash boosters a felt edge; the capsule stays Cash-only ([[Monetization and Pricing]], [[Owner Preferences]]).
- A "watch the marbles" follow-camera button, orbit still allowed ([[Camera and Controls]]).

## 7. What we'd do differently
- **Gadgets first.** The first prototype had only plastic track pieces; the owner expected
  Rube Goldberg contraptions (dominoes, pulley, bowling ball -> lever -> bell, boxing glove, RC
  car). Spec the gadget roster in the plan. Rule: [[Tycoon and Idle]] (build-a-track section).
- **The prototype took too long.** Several agents worked on its looks and a second view pass.
  It should have been one quick file, then Gate A and the Roblox build. Rule: "Working
  preferences" in `Personal/Environment.md`.

### Owner prompts (2026-12-02..12)
About 55 owner messages from the pitch to the ad test (20 on the first PC, 35 on this one). The
game notes and where each rule now lives, and the process friction, are in
[[Agent and Workflow Lessons#A game took 55 owner prompts]]. Late rules from this game: the watch
camera is a hard toggle and no camera is taken from a new player ([[Camera and Controls]]); a
wrong animation is worse than none ([[Juice and Feel]]); icons show their model
([[Icons and Images]]); the actor sits where it acts and nothing sinks ([[3D Models and Meshes]]);
straight arrows aimed at the goal and 100 Cash at the shop instead of a free toy
([[Onboarding and First Minute]]); Studio starts as a fresh player ([[Testing]]).
- **The teardown wasn't fed to the plan.** Section 1's teardown lists pads, teleport buttons,
  rebirth and odds, yet the owner described each again later. Rule: [[Design Process#References]].

## 8. Reusable code
None yet.
