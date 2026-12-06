---
tags: [genre, obby]
---
# Obby and Platformer

An obstacle course: jump, dodge and climb from stage to stage. Progress is the stage number, and
failure sends the player back to the last checkpoint (or, in a tower obby, to the bottom). It is
one of Roblox's oldest and biggest genres, and mobile is its biggest platform.

We haven't shipped one yet. Claims marked (research) come from DevForum posts, creator guides
and the top games; treat them as starting values to test, not as findings.

Compare with the others in [[Genre Index]]; per-genre feature defaults are in
[[Genre Feature Checklist]].

## Subgenres (Roblox's list)
| Subgenre | What it is | Reference games |
|---|---|---|
| **Classic Obby** | A long linear course of numbered stages with checkpoints, saved across sessions | Mega Easy Obby, Troll Obby (400+ stages), themed "Escape the X" obbies |
| **Tower Obby** | Round-based: a tower of random sections, no checkpoints, a timer | Tower of Hell (8 random sections from a pool of ~330, an 8-min timer) (research) |
| **Runner** | Auto-run or speedrun courses; time is the score | speedrun obbies |

Store genre: Obby & Platformer -> the subgenre above ([[Game Details Form]]).

## The loop
1. **Spawn at the saved stage.**
2. **Clear the obstacles** to the next checkpoint pad. A higher pad raises the stage; a lower pad
   does nothing.
3. **Fail** (a kill brick, a fall): respawn at the checkpoint.
4. **Milestones** every few stages: a badge, coins, a cosmetic, a themed new area.
5. **Finish:** a win room, a completion badge, a trophy on the board. Often a harder course or a
   prestige loop after it.

A tower obby swaps steps 1-3 for a round: a fresh random tower each round, the climb from the
bottom, the first to the top wins, the timer resets the round.

## Design rules
- **The difficulty curve is the main tool** (research). A guide's split: stages 1-5 easy, 6-15
  moderate, 16+ hard. Never put the hardest jump first. Nearly every new player must reach the
  first checkpoint.
- **Checkpoint every 3-5 obstacles** in a classic obby (research). Checkpoint spacing decides how
  punishing a failure feels.
- **Stage count at launch: 20-50** (research): under 20 feels like a demo; over 50 needs themes or
  a curve or it feels grindy. Add stages in updates.
- **Kill bricks are obvious:** Neon, one colour (red), the same everywhere. Never a hidden death.
- **Playtest every stage to completion,** on a phone, before shipping. An impossible stage is the
  worst bug in the genre.
- **Bright colours** for a young audience; a theme per section of stages.
- **A breather after a hard stage** (research): a short easy stage or a small boost keeps players
  going.
- **Build your own stages;** don't copy another game's stages (toolbox props are fine).
- Consider turning off player collision, so players don't knock each other off (research).

## Systems checklist (MVP defaults)
| System | MVP default |
|---|---|
| Checkpoints and stage save | MVP: the stage number saved per player in the data store ([[Data Saving]]) |
| Stage counter on the HUD | MVP: small, top of screen |
| Stage selector (go back to any cleared stage) | Post-launch |
| Skip Stage product | MVP (below) |
| Leaderboard | MVP: highest stage (or completions, or best time for a runner) |
| Badges | Every 5-10 stages plus completion (a few badges a UTC day are free per game, 5 in 2026, then they cost Robux: [[Open Cloud Recipes]]) |
| Coins per checkpoint | Optional (research: ~10 per checkpoint), spent on cosmetics |
| Win room / finish reward | MVP |
| Daily reward, spin | Post-launch ([[Retention and Live-ops]]) |
| Trails, pets, capes (cosmetic) | Post-launch |
| Speed / gravity coils | Only in a tower or round-based obby (research: elsewhere it reads as pay-to-win) |

## Monetization
- **Skip Stage** is the top seller of the genre (research). A repeatable developer product, kept
  cheap (DevForum advice: R$ 20 or less; our ends-in-9 rule gives R$ 9 or 19). It adds one stage
  on the server and respawns the player there.
- Players must be able to finish the whole course for free (research). Never paywall a stage.
- **VIP pass** (a trail, a VIP lounge or a shortcut room), **cosmetics** (trails, capes, pets).
- **Coin packs** only if coins buy something.
- In a tower obby: timed power-ups (speed, gravity, jump) bought with coins or Robux.
- Watch for abuse: a cheap "donation" product bought 10 times instead of one skip (research).
- Pricing rules: [[Monetization and Pricing]], [[Monetization by Genre]].

## Retention
- New stages and themed areas in updates; a badge for each section.
- A leaderboard on the stage number or completions; a speedrun timer for runners.
- Friends: an invite button, co-op stages that need two players (optional).
- Daily reward and limited cosmetics post-launch ([[Retention and Live-ops]]).

## Session and pacing targets
| Target | Window |
|---|---|
| First checkpoint | within ~30 s for nearly every new player |
| A stage | 15-60 s of play when cleared first try |
| A themed section (5-10 stages) | one session |
| Tower obby round | ~8 min (research) |

Measure where players fail: log deaths per stage ([[Analytics and Data]]). A stage with a far
higher death rate than its neighbours is a difficulty spike to smooth.

## Camera and controls
- The default Roblox third-person camera; shift-lock allowed ([[Camera and Controls]]).
- Mobile is the main platform: keep the HUD out of the bottom-left (the thumbstick) and bottom
  right (the jump button), and make it collapsible (research).
- Test jumps with the touch jump button; a jump that needs frame-perfect timing on a phone is
  too hard.

## Engineering notes
- **One SpawnLocation for stage 0;** checkpoints are anchored Parts named by stage number in a
  folder. On respawn the server teleports the player to their stage's pad (+4 studs up).
  Per-stage SpawnLocations scatter respawns to the wrong stage (research).
- **The stage number is the single source of truth** on the server; save it on leave and in
  BindToClose, load it on join ([[Data Saving]]).
- **Kill bricks run on the server.**
- **Moving platforms:** anchor them. Tweening an anchored part's CFrame doesn't carry a standing
  player; drive it with physics constraints or set its velocity so players ride it (research,
  not yet tested by us).
- **Test leave-and-rejoin** on every build: the most common save bug (research).
- Validate a stage jump on the server (no skipping from stage 3 to 40 without the product)
  ([[Security and Exploits]]).

## Server size
Classic obbies run medium servers (~20-30) so the course feels alive but doesn't crowd a narrow
platform (research, not yet tested by us). A tower obby runs small rounds (about 8-15 players per
tower).

## Build order
1. The checkpoint system, the stage save, the respawn, the kill brick.
2. Ten stages on the difficulty curve; playtest on a phone.
3. Skip Stage, the stage board, the win room.
4. Stages to 20-50, themed sections, badges.
5. Cosmetics, VIP, daily reward, store page ([[Launch Checklist]]).

## Risks
- A difficulty spike that stops everyone at one stage.
- Phone controls that make a stage impossible.
- A crowded genre: the hook is the theme, the stage variety and a fresh twist.
- Save bugs that send a returning player back to stage 0.
