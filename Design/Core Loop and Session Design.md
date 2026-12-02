---
tags: [design]
---
# Core Loop and Session Design

The core loop is the 10-60 seconds a player repeats: an action, a reward, a way to spend it, and
a reason to do it again. Every genre page states its loop ([[Genre Index]]); this page holds the
rules that fit any loop.

## The shape of a loop
| Part | Question it answers | Examples |
|---|---|---|
| The verb | What do I do? | dig, swing, run, place, shoot, jump |
| The reward | What did I get? | a number goes up, a drop, a stage cleared |
| The spend | What can I do with it? | a tier, an upgrade card, a tower, a cosmetic |
| The goal | Why go again? | the next tier, a longer run, a boss, a leaderboard |
| The meta | What stays between sessions? | permanent upgrades, levels, unlocks ([[Progression Systems]]) |

## Rules for the verb
- **The animated verb is the toy.** Polish its motion and feel before adding systems
  ([[Juice and Feel]]).
- **Something moves in the first second,** and early rewards come every few seconds
  ([[Onboarding and First Minute]]).
- **Reward the action, not the clock.** Gain on the hit or the step, not per second: it feels
  physical, and an idle/AFK option can then be a separate, slower source.
- Damage or gain lands when the tool visibly connects, not on a hidden timer.
- **Soft gates beat hard gates.** An obstacle with HP says "a determined player can chip
  through"; a weight or level requirement reads as a wall.
- One main upgrade path reads better than several small ones. Cut a system that isn't
  satisfying, even after it is built (an upgrade that filled the screen and felt jarring was
  removed).

## Know the audience
Most Roblox players are children and young teens.
- **Keep each system one plain idea.** A tech tree, overclock or luck stat can be too much:
  one plain effect per node, or hide the system until later.
- **Kids don't min-max.** Reward tables can be hand-picked; don't over-engineer optimal
  play.
- **Patience is short.** A 30-minute run is long for a kid: offer shorter modes
  ([[Roguelite Survivors]]).
- **Beware game-dev blindness** ([[Design Process]]): would a kid enjoy hitting the same thing
  for 10 minutes?

## Session design
- Know the session target for the genre (a run length, a stage count, a play-time window): the
  genre page has the numbers, and [[Economy and Balance]] measures them.
- Give every session an end point that feels like progress: a run banked, a tier bought, a
  daily reward claimed.
- **Nothing happens for 15 s = broken.** A big moment (a boss, an event, a portal) must arrive
  visibly and at once. A threat the player can't see feels like a bug.
- Core stations (the idle area, the shop, the upgrade row) are always there. Never make a core
  feature a first-session-only extra.

## Multiplayer rules for any loop
- Pickups go to whoever grabs them first; kill credit goes to the killer.
- A shared threat (one boss for the server) scales with the number of players it can hurt.
- Playing solo means playing alone, as the genre does. Skip AI bot players in the MVP: they are
  post-launch at best.
- Hub, lobby and match setup: [[World and Level Layout]], [[Multiplayer and Places]].

## Build order
1. Graybox the verb and the reward. Playtest until 10 minutes are fun.
2. Add the spend and the goal (the first ladder, [[Progression Systems]]).
3. A pacing bot before tuning by hand ([[Economy and Balance]]).
4. Then the hub, the art pass, retention and the store ([[Milestones and Gates]]).

MVP = this loop with no Robux, but the code is shaped for the store from day one: one
multiplier stack, reserved save fields ([[Architecture]], [[Monetization and Pricing]]).

> Example (DigPower): +1 Strength per bucket hit, zones of rising HP, win pads, a vehicle
> ladder. The arm swing was the toy; an "Arm Length" upgrade was removed for filling the
> screen. See [[Incremental Simulator]] and [[DigPower]].
>
> Example (HarvestHex): move, weapons swing on their own, cut wheat for XP, pick 1 of 3 cards,
> survive to the boss. See [[Roguelite Survivors]] and [[HarvestHex]].
