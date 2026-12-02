---
tags: [case-study, game]
status: live; ad test done, continue/stop verdict pending D7
---
# DigPower

## 1. Summary
**"+1 Strength Excavator"**, the studio's first game: an [[Incremental Simulator]] where
swinging-arm excavators dig a mine of stud rocks. Every bucket hit adds Strength. Win pads at the
end of each zone pay wins, and wins buy better excavators, pets and trails. Rebirth trades
Strength for a permanent multiplier. Built 2026-11-20 to 11-23 and public on 2026-11-23.

Sub-pages: [[DigPower - Catalogue and Pacing]] (the 50-item store, the pacing targets, the
balance history) and [[Ads Tests]] (the $25 launch test).

## 2. IDs and repos
| What | Value |
|---|---|
| Repo | private `willmarl/DigPower`, local `Documents\roblox\DigPower`; the UI kit is its own private repo, `willmarl/StudKit` |
| Checks | `lune run tools/check`: about 9,000 checks |
| Content rating | Minimal; the full sheet is `docs/content-rating.md` (from `docs/content-rating.json`), summary on [[Content Rating]] |
| Page title | `[⛏️] +1 Strength Excavator` (an update tag in brackets, then the name) |
| Store | 50 items: 12 passes + 38 products; ledger `docs/robux-ids.tsv` |
| Uploaded meshes | the bucket and the rocks (ids in the game repo) |
| Sounds | 50 audio assets, ledger `art/sound/uploads.json` |
| Ad test | $25, 2026-11-23 to 11-27 ([[Ads Tests]]) |
| Trailer | 20 shots; full (40 s), short (15 s) and vertical (9:16) cuts, plus a brand-only cut with the game's own music for Roblox's video slot (`docs/trailer.md`) |
| Analytics | `analytics.json`, `data/analytics.db`, `docs/releases.md` ([[Analytics and Data]]) |
| Key docs | `docs/plan.md` (the build diary), `docs/balance.md`, `docs/pricing.md`, `docs/trailer.md`, `docs/content-rating.json`, `art/thumbnails/STUDY.md` |

## 3. What we built vs the checklist
Against [[Genre Feature Checklist]] (state at launch, 2026-11-23, plus the 11-24 to 11-28
patches):

| Area | Built | Not built |
|---|---|---|
| Core loop | swinging arms (up to 7 at set levels), 11 mine zones with win pads, the Excavator Yard (8 tiers per world), rebirth with level caps, World 2 (a quarry spiral with its own hub and Yard) | |
| Sub upgrades | digging-animal pets from wooden / steel / golden crates, trails, a hex Tech Tree paid in Ore, the Practice Pit (AFK) with Robux nodes | Arm Length (removed) |
| Social | friend boost (+10% Strength per friend, max 5), favourite prompt (30 min), gifting, community chest, feedback mailbox, three global boards | |
| Juice | "+N" pop-ups, purchase flash, thank-you line, tread marks that fade | |
| Retention | 7-day daily (day 7 an exclusive excavator), free spin every 30 min, early free x2 boost, medals with titles, studio mail, stored reward crates | playtime gifts |
| Monetization | stat-ladder passes x2 to x64, boosts, packs scaled to progress, spins, limited excavators, top-up on darkened buys, pity every 50th crate | subscription, rewarded video ads |
| Live-ops | events scheduled: Starcrown (space) 2026-12-07, Hacker 2026-12-28 | |
| Extras | a hop easter egg hidden in the Tech Tree (a hidden cell, click it x10, then a normal buyable upgrade with a funny line; visual only, the hitbox stays on the ground) | |

## 4. Decisions and why
**Loop and feel**
- Gain per hit, not per second: it feels physical and makes an AFK area possible.
- The arm swing is the toy. Damage lands when the bucket hits. Extra arms swing in an offset
  wave, and gain per hit is divided by the square root of the arm count (x2.6 at 7 arms, not x7).
- HP, not "weight": HP says a determined player can chip through; weight reads as a hard gate.
- Zones respawn only when the player claims a win pad.
- A hex Tech Tree (each direction a niche, like Dragon Quest 11) was a hit with the owner,
  though the genre rarely has one: each hex is one plain effect, all buyable, no respec.

**Controls and camera**
- A free 3D camera. The HTML prototype was top-down; the owner didn't like it.
- No manual aiming: the arms act where the excavator faces, the turret follows the camera and
  WASD only drives the treads. A "Face Forward" toggle (turret locks to the goal, camera stays
  free) lives in Settings, for one-hand play on phones.
- The arm animates only when a rock is in front of it, and never on a locked rock.
- Excavator rig: named attachments (TurretPivot, BoomBase, BucketTip), smooth motion paths (no
  triangle paths), IK, hydraulics as linear-actuator cubes, a bucket with a real cavity facing
  the cab. Vehicle budget about 120 parts including 7 arms.

**Progression**
- Rebirth is a HUD button with a Before / After window, never a place. It resets Strength and
  Level, keeps wins, vehicles, pets and the current world. First rebirth at 10 wins (Level 10
  cap), the second 150 wins (was 300), the third 500, then a rounded formula.
- Excavators are bought in order on pads: red locked, yellow next, blue owned, green equipped.
  Buying is instant, so a rich player rolls over the row. An Equip Best pad in front.
- Zone strips use [6 empty, 4 win pad, 6 empty] floor squares at every tier, room for two
  vehicles.
- Multipliers in steps of 0.5 or doubling ("x1.1" doesn't sell).
- Exclusive vehicles (day 7, limited) re-equip from an inventory tab, not a new HUD button.
- A Worlds window from the portal (room for World 3); World 1 is a victory lap but never
  out-earns World 2 per minute.

**Hub and UI**
- Built from the owner's Blender mockup. Every station is 2-5 s of driving from spawn. North is
  the mine; around the spawn: the Yard, the Practice Pit, crates, the attractions row (prize
  pedestal, spin wheel, free-rewards chest), the boards, the portal, the mailbox, and the
  limited lot in front of the mine. The yard ramp's run-up opened the spin wheel until one was
  moved.
- The mine is a tall-walled shaft with a roof seen only from the hub, so the free camera works;
  floating zone labels (name + HP) sit ahead of you under a raised ceiling. World 2 copies the
  hub with stronger tiers around a quarry spiral with barriers (nobody drops into deeper zones),
  its rim dressed with seeded props. Old signs were removed when a world was rebuilt.
- The left HUD is a 2x6 grid at most, with short labels ("Medals", not "Achievements").
  Toasts slide in from the top right like Kindle bookmarks. Daily and Spin sit top right.
- Three boards: Top Spenders, Top Wins, Top Strength (the owner cut a longer list).
- Server size 12, not 50: every phone draws every excavator.

**Store and policy**
- The owner left prices to the agent. The R$ 4 / 9 / 17 x2-x8 Strength ladder was the owner's.
- Nothing random is sold except wheel spins (odds on the wheel, a fixed reward where paid random
  items are restricted). The content rating still counts the x2 Luck potion and the Win Packs
  (wins open crates) as chance-based.
- Content rating: submitted 2026-11-23, Roblox label Minimal. The full answer table is in
  `docs/content-rating.json`.

**Tried and removed:** the Arm Length upgrade (the huge arm filled the screen and wasn't
satisfying), black screens before trailer shots (now red slates), a loading screen (held live
players 10-15 s), 36-40 stud zone strips with corner bays (looked like rocks not respawning).

## 5. Numbers
See [[DigPower - Catalogue and Pacing]]: the catalogue with every id, the pacing targets and how
they were met, the rebirth and level tuning rounds.

## 6. Results
- **The store was proven** end to end by a real 4-Robux x2 Strength purchase on the owner's alt
  (the alt stays on the boards).
- **QA quirk:** teleporting back into a dig area makes the arms re-dig.
- **Public 2026-11-23 19:24Z**, with the $25 ad test running to 11-27 ([[Ads Tests]]). Rating
  Minimal, but "Ages 16+" until 100 highly engaged players have played.
- **Ad test:** $22.64 spent, ~744 new players at ~$0.03 each, D1 3-6%, sessions 6-8 min,
  R$ 392. Players were cheap; retention was the weak spot (the dashboard's D1 peer band was
  ~7-16%, [[Benchmarks]]).
- **Funnel, first 100 players (11-24):** 97% dug, 87% reached the first pad, 72% bought the
  first upgrade, 54% reached zone 3, **9% did the cheap first rebirth**. The guide stopped at the
  first upgrade, and the pacing bot (scripted to rebirth) hid the gap. The 11-24 nudge: a banner
  step "Get 10 [wins] to Rebirth: x2 Strength! n/10", then "Rebirth now" pointing at the button,
  which pulses with a glow ring until the first rebirth (event `RebirthWindowFirstOpen`). The
  daily first-rebirth share then read 6% (11-24), 10% (11-25), 19% (11-26, partial).
- **Small UI finds:** the XP bar showed whole numbers (`17/80`) and players saw nothing happen
  until it showed decimals; the owner hunted for the Tech Tree's close X (only in the corner)
  until a second X went beside the header (11-28).
- **The second arm:** the pacing bot logged it at 2 min, but that came from averaged spin XP and
  the rebirth took it away; live LevelReached put the arm players kept at 16-19 min. Fixed
  2026-11-28 with a cheaper early XP curve (Level 10 = 225 XP).
- The owner found the 3-30 minute middle stretch slow; the 11-24 and 11-28 patches smoothed it.
  The 11-28 patch came after the ads ended, so it isn't credited to the ad cohorts.
- **The board incident (11-27):** a friend's Robux purchase vanished from Top Spenders after one
  DataStore error put a live server into local mode ([[Monetization and Policy Lessons]]).
- **Verdict:** pending the D7 read of the ad cohorts (due ~12-01 to 12-02). The owner said more
  work depends on it.

**Backlog if it continues:** playtime gifts (claim at 5 / 10 / 15 min, the top pick); two phone
UI bugs (the More row overlaps the new-player hint; the Tech Tree says "scroll to zoom" on
touch); a monthly "Dig Pass" subscription (check eligibility first); rewarded video ads (limited
reach).

## 7. What we'd do differently
- Guide every core mechanic once, rebirth included, and read the live funnel in the first days
  ([[Design and Balance Lessons]]).
- Pick the final name before the trailer and thumbnails ([[Launch and Marketing Lessons]]).
- Upload meshes and warm up first draws before the first phone test ([[Studio and Tooling Lessons]]).
- Measure the power spike players keep, after any reset, not the first touch ([[Design and Balance Lessons]]).
- Build the top-up and the "owner off the boards" rule in from the start ([[Monetization and Policy Lessons]]).
- Fix retention before buying more players ([[Launch and Marketing Lessons]]).

## 8. Reusable code
Generic, safe to copy into a new game (never its content):

| What | Path in DigPower |
|---|---|
| Check harness + Loader | `tools/check.luau`, `tools/lib/Loader.luau` |
| Pacing bot | `tools/pacing.luau`, `tools/lib/PacingSim.luau`, `Config/Pacing.luau` |
| Save layer | `src/server/Services/DataService.luau` + ProfileStore |
| Store pipeline (receipts, gifting, paid-random policy) | `StoreService`, `Shared/StoreMath`, `Config/Store` |
| Leaderboards (owner excluded, mock rows, scrollable top 50 + Your rank) | `GlobalBoardService`, `LeaderboardService`, `Shared/BoardPanel`, `Controllers/BoardRankController` (StudKit `WorldBoard` with `visible` + `into`) |
| Retention (daily, wheel, favourite, friends) | `RetentionService`, `Shared/LiveMath`, `Config/LiveOps` |
| Community chest | `CommunityService`, `Config/Community` |
| Uploaded-mesh loader | `MeshService`, `Config/Meshes` |
| First-hit warm-up | `Controllers/WarmUpController` |
| Trailer director + assembler | `TrailerService`, `TrailerController`, `Config/Trailer`, `tools/trailer/assemble.luau` |
| Default-avatar toggle | `AvatarService` |
| Icon generator (also in StudKit `tools/icons/`) | `tools/icons/` |
| Analytics database + report (the tool is shared in StudKit) | `analytics.json`, `tools/analytics.py` (shim), `docs/releases.md` |
| Audio pipeline | `tools/audio/`, `art/sound/README.md` |
| Number formatting | `Shared/Format.luau`, `Economy.niceRound` |
| Top-up (cheapest covering pack on a buy you can't afford) | `Shared/TopUp.luau`, `client/UI/TopUp.luau`, `Shared/WinPack.luau`, `Shared/OrePack.luau`, `tools/lib/TopUpChecks.luau` |

HarvestHex ported several of these and has newer versions of some ([[HarvestHex]] section 8).
