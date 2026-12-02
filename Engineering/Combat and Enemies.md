---
tags: [engineering, combat]
---
# Combat and enemies

How to build hits, weapons, enemy crowds and bosses that are server-authoritative and still run on
a phone. The simulation layout: [[Architecture]] "Simulations". Crowd cost: [[Performance and Mobile]].
How it should feel (hit flash, numbers, distinct weapon looks): [[Juice and Feel]]. Genre rules
(survivors bosses, rosters): [[Roguelite Survivors]], [[Shooter and Combat]], [[Tower Defense]].

## Who decides what
| Thing | Server | Client |
|---|---|---|
| Enemy positions, HP, AI | owns them as plain data | draws pooled models smoothed toward snapshots |
| Hits and damage | computes every hit | flash, damage number, burst, sound |
| Projectiles | simulates them | draws them from spawn events |
| Player position | checks it ([[Security and Exploits]]) | moves its own character |
| Your own cuts / hits on scenery | confirms them | may **predict** them and show at once |

## Enemies as data
- An enemy is a row in a table (`id, kind, x, z, hp, state`), not a Model on the server. The server
  has no enemy Parts at all; clients draw only the enemies near them.
- Kinds live in config (HP, speed, contact damage, size, colour, behaviour key). Behaviours are a
  table keyed by `beh` (walk, charge, ranged, elite, boss); each sets a velocity and a contact
  multiplier. A new kind is a config row plus maybe one function.
- Send enemies to each client 10 times a second over an UnreliableRemoteEvent: only the ones near
  that player, packed in a buffer (id, kind, x, z, angle, hp 0-255, flags), chunked under the size
  limit. Flags carry telegraph states (winding up, charging).
- The client keeps a pool of models per kind, moves them toward each snapshot (smoothing), and
  recycles them.

- **Path enemies (tower defense, lane games):** an enemy is a distance along the path plus its
  stats, with no Humanoid; position = the path sampled at that distance. Towers target by "furthest
  along" from the data ([[Tower Defense]]; research, not yet tested by us).

> Example (HarvestHex): `Shared/Sim/Foes.luau`, `Config/Enemies`, `FxCodec.packFoes`,
> `Client/Controllers/EnemyRenderer.luau` (pooled FoeRig models with motion).

## Spawning and difficulty
- A **director** spawns each player's waves on the clock from a script in config (minute -> kinds,
  rates, elites). For time-length modes, map real time onto the scripted minutes so a 5-minute mode
  plays the whole script; keep spawn rates per real second.
- **Caps:** a foe cap per player and per server. Size them from a phone frame test, not by feel.
- **Before tuning difficulty curves, check whether the cap is already full** for a strong build.
  When it is, more HP, damage or spawns can't add pressure (and tougher foes only make runs
  longer); change the cap or the enemy mix instead.
- Tune with test bots over 5+ seeds and report the spread, never one run ([[Economy and Balance]]).
- Elites drop the reward that matters (a chest, an evolution). If elites can't die in a short
  mode, scale their HP per mode, or the reward never appears.
- Never spawn enemies in a reserved area (a PVP centre, a safe spawn); they may follow a player in.

## Hits and weapons
- Weapons fire on their own timers in the server step; hit tests are geometric over the data
  (sector, circle, line), not Touched events.
- **Damage lands when the animation hits.** Share the swing clock (phase, start time, rate) as
  attributes so every client animates the same swings and the server lands the hit at the same moment.
- **Fake contact by timing, not physics.** Parent the item to the tool after X ms, play the hit
  effect on the swing's landing; don't simulate collisions between a tool and the world.
- **Attack rate has a cap; overflow becomes a damage multiplier.** Then a stronger player never
  swings slower, and the hit sound's tempo never drops as power grows (a new arm or weapon must not
  lower the beats per minute).
- Each hit sends (target id, damage) in the effect batch: the client flashes the target and shows
  a number. "Quiet" hits (damage-over-time clouds) flash without a number.
- Projectiles are spawn events (kind, id, slot, a few floats); each projectile kind defines what
  its floats mean in one codec table and in its renderer.
- Client-side prediction for your own hits on cheap targets (scenery, crops): hide them at once,
  show them again if the server doesn't confirm within ~0.6 s.
- **Aimed weapons (shooters):** the client predicts the shot (tracer, hit marker) at once and sends
  the shot (origin, direction, time); the server validates it against its own view (fire rate, ammo,
  range, the origin near the server's character position, a raycast or a lag-compensated check) and
  only then applies damage ([[Shooter and Combat]], [[Security and Exploits]]; research, not yet
  tested by us).
- Hazards on the ground are warning circles first and hit after a delay; the circle is the telegraph.
- Cap live weapon effects per device (an age-ordered budget per category: projectiles, trails,
  swing arcs, particles); evict the oldest when full ([[Performance and Mobile]]).

## Telegraphs
Every big attack is readable before it lands: a red lane before a charge, a circle before a blast,
a wind-up pose. The same flags drive the renderer for normal enemies and bosses.

## Bosses
- **Phases** by HP: walk and a telegraphed charge; then ground hazards; then faster charges, denser
  hazards and summons.
- **A boss must arrive visibly.** If it rises somewhere the player isn't looking, the player sees
  nothing and the game feels broken. Spawn it just off the widest screen's edge next to its target,
  stand still about 1 s (banner, sting, an edge arrow, no contact damage that second), then charge.
- **A shared boss scales with players** it can hurt; keep its stats capped after the scripted end
  so late summons and hazards don't keep growing.
- For survival-style "you can't win, you survive" bosses: fast (faster than the fastest player),
  heavy hits, **hunts one player at a time** and retargets on death, leave or revive; if it ever
  falls, a bigger wave rises; a timer ends the match ([[Roguelite Survivors]]).
- Trailer and cinematic runs turn boss hunting and weapon effects off so the hero shot is clean
  ([[Trailer]]).

> Example (HarvestHex): `Shared/Sim/Boss.luau` (portal, the Rust Reaper's phases and the hunt:
> 44 studs/s against a fastest farmer of 33.6, a hit of 400 x the damage scale capped at half max HP).

## PVP inside a PVE game
- Only two flagged players can hurt each other; flags come from leaving your safe area and stay a
  few seconds after you return.
- A PVP death costs a share of run loot to the killer and sends the victim home, without ending the run.
- After a PVP death, a short invulnerability window.
- Soften permanent power in PVP (square root of meta multipliers) so paid power can't dominate.
See [[Multiplayer and Places]] for lobby-level PVP choices.

## Death and analytics
Record the cause of every death (the killer's display name, a bounded list) and the time bucket,
so analytics show what ends runs ([[Analytics and Data]]).
