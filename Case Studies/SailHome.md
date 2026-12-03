---
tags: [case-study, game]
status: scrapped (parked 2026-12-02 after three Gate A rounds: v3 water speed obby worked but felt generic, no hook)
---
# SailHome

## 1. Summary
**Parked (2026-12-02):** the owner played the v3 prototype and found it a generic game with no
hook of its own. Lesson: a new game needs a one-sentence twist a kid would retell, on top of a
familiar loop, before any prototype ([[Design Process]]).

**Current direction (v3):** an [[Incremental Simulator]] built as a **water speed obby** (see
[[Incremental Simulator#Speed obby simulators]] and [[Obby and Platformer]]): the player drives a
toy boat through a beach waterway of numbered stages, each with a Speed Required gate, and gets
faster every run. The v1 design below (distance runs) was rejected at Gate A; section 6 has the
history. The rest of this page describes v1 unless it says v3.

**v1 design:** an [[Incremental Simulator]] built on **distance runs**: a tiny toy (the player's own avatar,
shrunk) rides a rubber duck through ever-bigger waves to get home. The family left the toys on the
beach and the tide swept them to a deserted island. Every wave shows a number; the player smashes
any wave their Strength beats (+1 Strength each), scoops up Shells, and the first wave too big
tumbles them back to the last island dock. Shells buy better toy boats, junk parts and toy pals
(other lost toys); rebirth resets Strength for a permanent multiplier. Islands are the worlds:
the MVP is Island 1 (ten zones ending in a Storm Wall) and Island 2. Started 2026-12-02 from the
owner's pitch; mechanics referenced from +1 games, distance-run upgraders and wave-escape games
(nothing copied, an original cast).

The run is the same distance-run loop as the owner's live flight game FlyHigher: go further each
run, land or wash up, buy, go again. That is why the plan treats the run's end as the riskiest
moment (section 4 and section 7).

Working titles (final at Gate D): Toy Tide, +1 Strength Duck Voyage, Sail Home: Lost Toys.

### Owner decisions (2026-12-02)
| Question | Answer |
|---|---|
| Waves | **W1, waves are walls:** every wave shows a number; smash any wave your Strength beats; the first one too big tumbles you back |
| Wash-back | **J1, island hopping:** a wave only washes you back to the last island you reached |
| Currency | **C1, Shells** |
| Avatar | **Tiny you rides the toys:** your own avatar shrunk to toy size |
| Pets | **Other lost toys,** dug out of sand buckets |

## 2. IDs and repos
| What | Value |
|---|---|
| Repo | local `Documents\roblox\SailHome` (from StudStart; no remote yet, the owner names the git account at Gate A) |
| Plan | the approved `/plan-roblox` plan, `docs/plan.md` |
| Prototype | `prototype/index.html` (three.js chase-cam view) + `prototype/core.js` (every rule and number, no DOM, runs in Node) + `prototype/sim.js` (pacing and naive bots); contract `prototype/API.md` |
| Art direction | `art/` contact sheet |
| Universe / place | not created yet (Gate C) |
| Store | all ids 0 until launch |

## 3. What we built vs the checklist
Against [[Genre Feature Checklist]] (plan state, 2026-12-02; nothing built yet). MVP rows: group
reward, friend boost (+10% Strength per friend, max 5), favourite prompt, gifting, leaderboards
(Top Spenders, Top Shells, Top Strength), feedback mailbox (a bottle mailbox), juice rows, pitch
ramping (a smash streak climbs a semitone per wave), rebirth, sub upgrades (boats, junk parts,
toy pals), islands as checkpoints, owner dev skip, run-result card, stat ladder passes, top-up,
pity (sand buckets), free spin, free x2 after 10 min, daily, **playtime gifts** (a plan choice
above the Sim default), and the two new rows: **journey progress bar** and **story collectibles**
(message bottles with an album).
Post-launch: achievements, offline earnings (the lazy river pays while away), cosmetics (wakes),
limited OP item, starter pack, quests, AFK-area minigames, events.
N/A: parties, tech tree, account level, roster rows, revive (a paid continue at a run's end feels
bad to kids), season rows, sell shop and the other tycoon rows.

## 4. Decisions and why
**The run end (the wash-up)**
- A tumble of at most 1.5 s, then the dock and a **result card** that counts up the Shells, shows
  "new best" and the gap to the wave that beat you, offers the next buy in one tap, and
  auto-sails after 3 s. The pattern is in [[Incremental Simulator#Distance runs]].
- **Why it is the riskiest part:** in a distance-run game players often leave right after a run
  ends, because the run end is the natural stopping point and a bad one feels like a loss. The
  plan therefore measures it first: the prototype tracks the time from run end to the next sail
  and how often the card offers a buy, and Gate A has the owner A/B the card before any Luau is
  written. In Roblox, `WashUp` and `QuitAfterWashUp` events exist from the first build
  ([[Analytics and Data]]).
- **Soft gate across runs:** each smash adds Strength, so the wave that beat you is closer next
  run, and the card shows the gap shrinking.

**Waves and steering**
- Smash when Strength >= the wave's number; some crests have a **weak spot** that shows half the
  number, so steering is the skill ("go for the small number").
- The default input only steers (stick, A/D): nothing to hold, phone first.
- +1 Strength per smash, so the wall softens every run. Names are Strength and Shells ("only
  grows" and a word every kid knows; sea glass and gems confuse kids).

**Upgrades**
- One main ladder (toy boats on dock pads) plus three short junk-part ladders (faster sailing,
  more Shells per pickup, a **Firework** rocket start through cleared water so runs stay short as
  the best distance grows). One main upgrade reads better than many.
- Rebirth resets Strength only; boats, junk, pals and islands are kept.
- Nothing random is sold: sand buckets cost Shells; Shell packs are the only chance-adjacent item
  and the content rating counts them.

**Places and camera**
- One place, server size 12, Islands 1 and 2 along one ocean; each client draws only its own
  waves, shells and bottles; other boats are visible with no collisions.
- Server-authoritative 1D sim per run from steering input (~5 Hz), the client predicts the same
  shared module; Strength and Shells change only on the server.
- A chase camera only while sailing (forward-only lanes); free 3D again at the dock.
- The sea is stylized and the cheapest thing that works on phones; researched in M0, built first
  in M1 with an fps budget.

**Prototype split:** `core.js` (rules), `index.html` (view), `sim.js` (bots), like
[[BuildMarbleRun]], so Node bots run headless and two builders work in parallel.

## 5. Numbers
Planned prices (R$, all ids 0 until launch): x2 Strength 4, then x4 / x8 / x16 / x32 / x64
9 / 17 / 39 / 79 / 149 (each needs the previous); x2 Shells 79; Rapids x9 / x18 / x36 / x100
69 / 149 / 299 / 799 (anchor); +2 Toy Pal slots 99; 15-min boosts 29; Mega Splash 19; Skip
Rebirth 49; Shell packs 29 / 129 / 449; spins 19 / 49 / 79 / 149; a gift product per pass.

Pacing targets (the test bots' asserts): first smash <= 3 s after the first sail, first run end
8-15 s, first boat upgrade 30 s - 2 min, first rebirth 2-5 min, second 15-30 min, Island 2 at
4-6 h active, run length fresh 8-20 s / mid 20-40 s / high <= 60 s, **time from run end to the
next sail <= 6 s**, a buy offered on >= 7 of the first 10 run ends, each run beating the last on
>= 80% of the first 20.

## 6. Results
- **v1, Gate A, 2026-12-02: rejected.** All 19 bot pacing targets passed (the sim ran green
  over 5 seeds). The owner's words: "only able to go left and right in small restricted area and
  its just repetitive go over wave". The loop was one steering axis plus a number check, so there
  were no choices, and the bots can't measure fun. Lesson:
  [[Design and Balance Lessons#Bots passed, the loop wasn't fun|Bots passed, the loop wasn't fun]].
  Files: `prototype/` and `docs/m0/` in the repo.
- **v2, two quick feel prototypes (open sea and obstacle runs).** The owner picked open sea, then
  turned down an open-sea plan: their other game ([[SpiritDrift]]) is already an open-world RPG,
  and they don't want two games of the same type. Kept in `prototype/v2/`.
- **v3, the owner's choice:** a water speed obby, half obby and half incremental, based on a 95 s
  recording of a speed-simulator obby (mechanics only; none of its character or look). The boat
  ladder, Shells, the toy story, the lazy river as the AFK area and rescued toy pals stay from
  v1. The player drives the boat on a wide track, with real jumps, free respawns at checkpoints
  and tricks per boat that open shortcut lanes. Gate A is run again on `prototype/v3/obby.html`;
  the plan is `docs/plan.md` in the repo.

## 7. Risks
| Risk | Early test |
|---|---|
| Players leave at the run end | The prototype's run-end metrics and the owner's A/B of the card at Gate A; `WashUp` / `QuitAfterWashUp` in Roblox from the first build |
| The ocean looks wrong or lags on phones | M0 research; M1 builds the ocean first with an fps budget; a phone test at Gate C |
| Runs get long as the frontier moves out | The Firework start and the run-length targets in the bot |
| Every run looks the same | Weak spots, shell lanes, bottles, zone landmarks; Island 2 in the MVP |
| The genre fades fast | Islands 3-5 planned as updates; an events config from launch |
| Too close to a famous toy movie | An original cast; a drift check reviews names and art |
| Two projects on one agent budget | Small rosters, a current handoff note, the owner's priority call at Gate A |

## 8. What we'd do differently
- Play a 5-minute feel prototype of the verb before building the economy sim and its tuning. v1's
  sim was thorough and the loop was still rejected ([[Design Process]]).
- Check the owner's other games before choosing a genre, so two games don't share a type.
- Make each tier change how the game plays, not only a multiplier ([[Progression Systems]]).

## 9. Reusable code
None yet.
