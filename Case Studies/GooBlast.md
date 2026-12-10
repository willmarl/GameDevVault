---
tags: [case-study, game]
status: planned (plan approved 2026-12-08; M0 next)
---
# GooBlast

## 1. Summary
An [[Incremental Simulator]] built as a **blast-jump speed obby** (see
[[Incremental Simulator#Speed obby simulators]] and [[Obby and Platformer]]). The player lays
sticky goo bombs, jumps and pops them to launch themselves through themed stages. Every launch
pays +1 Blast, and every rebirth adds one more sticky.

The movement and controls follow TF2's demo sticky-jumping, by mechanic only (nothing copied): the
Source movement numbers at 16 HU = 1 stud, air strafing, and crouch jumping. The stickies are
toned down so a big stack can't throw you into the skybox.

Started 2026-12-08 from the owner's pitch. Working titles (final at Gate D): +1 Boom Jump, Goo
Blast Obby, +1 Sticky Launch.

**Hook:** "blow yourself sky-high with goo bombs: every boom makes you +1 stronger, and every
rebirth gives you one more bomb."

### Owner decisions (2026-12-08)
| Question | Answer |
|---|---|
| Camera | **Shoulder cam + centre crosshair** (first-person as a Settings toggle); a stated exception to the free-3D default |
| Sticky count | **+1 sticky per rebirth,** fired one at a time: tap = 1, hold = rapid-fire to the max (MVP cap 10). The owner rejected a one-click volley and a fixed max of 2 |
| Self-damage | None; only hazards fail you |
| Theme | Cartoon goo bombs, bright themed zones |
| Fail rule | **Back to the stage start, plus a paid Revive here prompt,** like the +1 obby sims the owner played. Overshoot fails too (zone 1 excepted: catch walls). Replaces the genre page's "infinite free revives" default |
| TF2 techs | Crouch jump, air strafe and ramp slides are in the physics as an Easter egg: never required, rewarded with Expert shortcuts and goo jars |

## 2. IDs and repos
| What | Value |
|---|---|
| Repo | local `Documents\roblox\GooBlast` (StudStart `new GooBlast --preset simulator`, M0) |
| Plan | `docs/plan.md` (the approved `/plan-roblox` plan) |
| Prototype | a Studio graybox feel course (M1, Gate A): a spatial verb, so not HTML ([[Design Process]]) |
| TF2 numbers | movement from EngineerLab `src/shared/Config/Player.luau`; blast numbers researched in M0 into `docs/tf2-constants.md` |
| Universe / place | not created yet (Gate C) |
| Store | all ids 0 until launch |

## 3. What we built vs the checklist
Against [[Genre Feature Checklist]] (plan state, 2026-12-08; nothing built yet).
- **Main MVP rows:**
  - group reward, friend boost (+10% Blast, max 5), favourite prompt, gifting;
  - leaderboards: Top Spenders, Top Wins, Top Blast;
  - juice rows, plus pitch ramping on rapid-fire;
  - rebirth (+1 sticky), launcher tiers (8);
  - zone medals, stage save, owner dev skip;
  - **death/fail card with paid Revive** (moved from N/A to MVP);
  - TP buttons, journey progress bar;
  - stat ladder passes, top-up, Skip Stage, cosmetics (goo skins), starter pack;
  - spin, free x2, daily;
  - goo jars (light).
- **New rows from this game:**
  - **Catch walls in the first zone;**
  - **Expert shortcuts for genre veterans;**
  - **Stat-gated zone doors.**

## 4. Pacing targets (plan)
| Target | Window |
|---|---|
| First +1 | ≤ 5 s |
| First checkpoint | ≤ 30 s |
| First Wins | ≤ 45 s |
| First rebirth | 2-5 min |
| Kept spike (2nd sticky) | 4-9 min |
| Second rebirth | 15-30 min |
| Zone 5 clear | 4-6 h |
| AFK pit vs active | 50-70% |

**Geometry check:** every jump is clearable with the zone's expected stickies, and every landing
accepts the expected count ±1.

## 5. Results
None yet.

## 6. History
- 2026-12-08: plan approved after four rounds of owner questions:
  1. camera, sticky count, self-damage, theme;
  2. sticky count again;
  3. the loop wording and jump-map obstacles;
  4. the fail rule and TF2 techs.

- 2026-12-09..10: Gate A in Studio (no HTML prototype: the verb is spatial). Owner changes:
  - Q flips first person / free third person (click or tap to aim), no shoulder cam;
  - ground snaps in both views, TF2 air strafe only in first person, no wall climb;
  - "goo" renamed to sticky bomb; firing at max pops the OLDEST sticky (FIFO);
  - no slick goo, no chaser maze: plain obby hazards;
  - zones are realistic biomes (Plains, Harbor, Desert Canyon, City Rooftops, Volcano, Sky
    Clouds), overshoot in zone 1 is a skip; the hub is an original demolition yard.
- 2026-12-10: Gate A passed after the owner played the hub + Zone 1. Next: Blast per stud of
  height, stud art, top-centre revive bar, wider Zone 1 with win pads and a tutorial stage.

## 7. Lessons
- **Owner (2026-12-10):** the test course was too abstract to judge feel; the owner needed
  the real hub and first zone ("I can't really gauge my part with the current build"). For a
  spatial verb, build zone 1 for Gate A, not a lab course.
- **Owner (2026-12-10):** a +1 stat that pays per launch crawls next to "+1 per step" games;
  paying per stud of height makes the counter climb fast and big stacks pay off, without a
  spam farm (tiny pops gain no height).
- **Owner (2026-12-08):** a stat-driven launch obby can still punish overshoot. The risk is the
  exact-count trial-and-error loop ("like Super Meat Boy"). The answers:
  - landings sized for ±1 sticky;
  - short stages;
  - every launch on the retry still pays +1, so the replay is training.

## 8. Reusable code
None yet. It will reuse EngineerLab's Source-style movement controller (Friction, Accelerate,
AirAccelerate) plus a new Launched state.
