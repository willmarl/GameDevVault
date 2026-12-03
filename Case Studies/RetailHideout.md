---
tags: [case-study, game]
status: scrapped 2026-12-03 after Gate B (the hiding was abstracted into assigned hideouts; map too small; the owner doubted the loop). Lessons: Design Process, "Before the plan"
---
# RetailHideout

## 1. Summary
A [[Stealth and Hide]] game with a steal layer: after closing time, hide in a giant fictional
mega-store, grab loot off the shelves into a saved hideout, and keep a Night Streak alive while
cartoon night guards sweep the aisles with flashlight cones. One store per server (8 hideouts),
a shared Day / Night clock, a suspicion meter instead of an instant catch. Rivals can steal from
unlocked hideouts or tip the guards off to the server's leader. Started 2026-12-02.

Working titles (final at Gate D): Closing Time Hideout, Overnight in the Mega Store, Don't Get
Caught: Store Night.

### Owner decisions (2026-12-02)
| Question | Answer |
|---|---|
| Shape | **Saved hideout + night clock**: persistent hideout and loot, one store per server, a shared Day / Night clock, a Night Streak as the "how long you lasted" number |
| PvP | **Steal + snitch, with safeguards**: new-player shield, no offline stealing, no paid steal tools or lock escapes |
| Guards | **Cartoon night security**: flashlight cones, "?" then "!", caught = escorted out, no violence |
| Map | **One mega-store with departments**: each department is a loot tier |
| Snacks | **Snacks as power-ups, no hunger or thirst meter**: a 3-slot pocket, eating one gives a short boost, crunchy ones make noise in the open |

## 2. IDs and repos
| What | Value |
|---|---|
| Repo | private `willmarl/RetailHideout`, local `<workspace>\RetailHideout` |
| Plan | `docs/plan.md` |
| Prototype | `prototype/index.html` (view) + `prototype/core.js` (namespace and tick loop) + `prototype/core/world.js` (map, guards, detection, noise) + `prototype/core/game.js` (clock, economy, steal, tip-off, bots) + `prototype/sim.js` (test bots, Node); contract `prototype/API.md` |
| Universe / place | not created yet (Gate C) |
| Store | all ids 0 until launch |

## 3. What we built vs the checklist
Against [[Genre Feature Checklist]] (plan state, 2026-12-02; every row is planned, nothing built
yet):

| Feature | Plan | Status |
|---|---|---|
| Like + join group reward | MVP (StudStart `freerewards`) | planned |
| Friend boost | MVP, +10% Views per friend, max 5 | planned |
| Favourite prompt | MVP | planned |
| Gifting | post-launch | planned |
| Leaderboards | MVP: Best Streak, Total Views, Top Spenders | planned |
| Feedback mailbox | MVP (a suggestion box by the entrance) | planned |
| +N pops, confetti, purchase effect, thank-you line | MVP | planned |
| Pitch ramping | post-launch | planned |
| Rebirth | post-launch ("New Season"; save fields reserved) | planned |
| Sub upgrades | MVP: item rarities, slots, sneakers, lock, decoys | planned |
| Achievements | post-launch | planned |
| Earns offline | post-launch (50% for up to 4 h) | planned |
| Plot ownership | MVP: 8 hideouts a server, saved, rebuilt on join | planned |
| Owner dev skip | MVP (skip to night or morning, give Views, blind guards) | planned |
| Minimap | post-launch (MVP has a HUD arrow to the hideout) | planned |
| Death / result screen | MVP: the Caught screen and the Morning Report | planned |
| TP buttons at the top | MVP, day only (a teleport at night would break stealth) | planned |
| Stat ladder passes | MVP: x2 then x4 Views | planned |
| Top-up | MVP | planned |
| Limited-stock shop | MVP: the Bargain Bin, Views only | planned |
| Sell shop | MVP | planned |
| Revive / continue | MVP: the streak save | planned |
| Cosmetics, season pass, limited OP item, events | post-launch | planned |
| Starter pack | MVP | planned |
| Free spin, free x2 after 10 min, daily, playtime gifts, quests | MVP (StudStart preset; dares are the nightly quest) | planned |
| Phase clock, suspicion meter, streak with a streak save, steal layer, tip-off bounty | MVP (new rows) | planned |

## 4. Decisions and why
**Loop**
- A dare is needed for streak +1: staying in the hideout all night keeps the streak but does not
  grow it, so AFK cannot farm it.
- Hideouts are safe from guards: the hideout is home; the danger is going out.
- Catches are never instant: a suspicion meter fills ("?" then "!"), faster when close, running
  or carrying, half as fast when crouching. One shared detection module, tested by bots.
- Day is a safe breather (no grabbing from shelves); the night is the risk. Teleport buttons
  work by day only.
- The clock is never sold (no paid time skips).
- Views is the currency (the stream fiction); the streak multiplier goes in 0.5 steps.
- No rebirth in the MVP: the six departments carry the first hours. Offline earnings post-launch.
- Server size 8 equals the hideout count, so a full server never lacks a hideout.
- A 2D top-down prototype is the fastest way to prove the stealth maths; the Roblox game is free 3D.

**PvP**
- Steal any time (unlocked hideouts only); tip-offs at night only, because they need guards on
  duty.
- The carrier is slowed, glowing and cannot hide; the owner gets an alert; one tag returns the
  item; a guard catch returns it too.
- Tip-off bounty scales with the victim's streak, so leaders are the targets and a streak-0
  newcomer is worth nothing. The snitch makes a noise ring too.
- Safeguards: a 3-night new-player shield, no stealing from offline players, no paid steal
  tools, no paid lock escape (the press called that pattern cruel).

**Store**
- One free streak save (Slip Away) a UTC day, then a paid ladder behind a real 8 s countdown:
  the free one teaches the paid one, and it sells at the most painful moment.
- Never sold: steal tools, lock escapes, catch immunity, paid random items.
- The Bargain Bin (day shop) stocks 3 items for Views per player per day window; night loot is
  the risky, free, better way.

## 5. Numbers
Planned prices (R$, all ids 0 until launch):

| Item | R$ |
|---|---|
| Slip Away (streak save), per night | 19 / 39 / 79 |
| x2 Views pass | 149 |
| x4 Views pass (needs x2) | 249 |
| +4 Fort Slots pass | 129 |
| Silent Sneakers pass | 99 |
| Decoys x5 | 29 |
| Snack Box (2 Sugar Rush, 2 Energy Drink, 1 Popcorn) | 29 |
| x2 Views boost, 15 min | 29 |
| Views packs S / M / L (15 / 60 / 240 min of income) | 29 / 99 / 299 |
| Starter Pack (48 h) | 99 |
| Golden Throne (anchor, fixed Legendary item) | 699 |

Clock: Day 45 s (75 in the plan; cut after the AI playtest found the first day dead), Closing 15 s,
Night 240 s, Morning 10 s.

Pacing targets: first grab under 15 s, first Views under 5 s after placing, first upgrade under
2 min, first night survived within 6 min, next buy 1-3 min of income; departments 2 to 6 at about
5 min / 15 min / 40 min / 1.5 h / 3 h; caught rate when doing the dare 25-35% fresh and 15-25%
upgraded (10-15% before the strict guards); median best streak after 1 h 3-5; at least 1 close call a night; PvP at most 1 item
lost per 10 min in a full bot server, bounties under 20% of income.

## 6. Results
**Gate A (2026-12-02):** the owner liked the loop but found the guards far too lenient: the meter
filled only 1.6x faster point blank than at the cone's edge, so they walked right past guards'
faces, and after a "!" they just ran off. Fixes, then approved:
- the meter scales with a power-6 curve on distance (x12.5 point blank to x0.2 at 28 studs:
  about 0.2 s to fill at 3 studs, 6 s at the edge), and a "!" within 4 studs is a catch on the
  spot;
- guards chase at 20 against a 22 sprint for 8 s (was 18 for 6 s), so escapes come from breaking
  line of sight.
Test bots after both (10 seeds x 60 min): caught on 28% of nights fresh, 24% upgraded; best
streak 4; 2 close calls a night.

**M1 and M2 (2026-12-02):** the solo loop (M1) and PvP (M2) are on `main`. Checks: 1961 passed,
0 failed; Studio smoke 14/14 (M1 alone: 1581 and 12/12). The PvP sim (4 and 8 players): 0.7-0.8
items lost per player per 10 min (target: at most 1), tip-off bounties about 1.2% of income
(target: under 20%).

The M1 AI playtest's top findings, and the fixes:
- the first day was dead time: the first item is now grabbable by day, with a guide and a beam;
- the camera fell to first person inside the hideouts: the stock-room walls became pass-through
  bodies with invisible colliders (spawn camera 8.6 -> 12.5 studs; no camera script);
- the streak was missing from the phase pill in some states: the pill always shows it;
- losing the streak was unclear: the Caught screen says "Streak 3 lost" or "Streak 3 kept";
- "00:00" showed in the Morning pill (a floored countdown and a write-order race), Hide and Grab
  disagreed, and several fort labels overlapped: one clock format, one label at a time.
Two security reviewers then found holes in the steal layer, all fixed: a locked fort could be
robbed from inside, an owner rejoining mid-carry duplicated an item, a thief could teleport home
with loot, and two friends could farm the tip-off bounty (details: [[Stealth and Hide]]). One
risk is documented, not fixed: the owner's and the thief's saves are written separately, so a
server crash between the two could duplicate one item.
**Status:** waiting at Gate B (the owner plays two or three nights, then two players).

## 7. What we'd do differently
- **Tune detection against a "walk past its face" test first.** A linear nearness curve passed
  every bot target and still felt toothless to a human. Rule: [[Stealth and Hide]] (the meter
  scales steeply with distance; chases are escaped by breaking line of sight).

- **Ask a security reviewer to attack the steal layer before the playtest.** The "you can always
  get out" door rule, give-back and the bounty each had a hole that bots never hit. Rules:
  [[Stealth and Hide]]; lesson: [[Design and Balance Lessons#A locked base could be robbed from inside|A locked base could be robbed from inside]].
- **Measure the camera in the real room early.** Solid walls close to the spawn collapsed the
  default camera to first person ([[Camera and Controls]]).

## 8. Reusable code
| What | Where | Notes |
|---|---|---|
| Prototype data -> Luau exporter | `RetailHideout/prototype/tools/export-luau.js` | dumps a JS prototype's map and CONFIG as `--!strict` Luau tables, so the Roblox port reads the tuned numbers instead of copying them |
