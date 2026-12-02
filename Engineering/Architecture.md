---
tags: [engineering, architecture]
---
# Architecture

How to lay out the code of any Roblox game so it stays testable, cheap to change and safe from
exploiters. Tools and repo setup: [[Toolchain]]. Saves: [[Data Saving]]. Several places:
[[Multiplayer and Places]]. Web terms: [[Glossary]].

## The shape
| Layer | Where (Rojo) | Runs on | Holds |
|---|---|---|---|
| Config | `src/shared/Config/*` | both | every number: costs, odds, timings, caps, ids, names |
| Pure rules | `src/shared/*` | both + Lune | maths with no Instances or services: economy, levels, layout, packing |
| Services | `src/server/Services/*` | server | the authority: saves, purchases, combat, rewards; the transport for remotes |
| Controllers | `src/client/Controllers/*` | client | input, camera, rendering, effects, sound |
| UI | `src/client/UI/*` | client | the HUD and windows (the UI kit, [[UI and HUD Rules]]) |
| Entry points | `Main.server.luau`, `Main.client.luau` | each side | require and `Start()` each module in order; nothing else |

Rules:
- **The server decides, the client draws.** Anything that pays, damages, saves or spends is
  computed on the server. The client sends intent ("pick card 2", "I'm at x, z") and renders
  what the server says ([[Security and Exploits]]).
- **Rules are pure modules.** No `game:GetService` in them, no Instances. The server, the client
  and the Lune checks all call the same function, so a number is defined once and tested without
  Studio ([[Testing]]).
- **Services are thin.** A service loads data, calls the pure rule, writes the result and fires
  the remote. If a service is hard to test, move its logic into a pure module.
- **Unsure decisions go in config, not structure.** A wrong guess then costs a number change, not
  a rewrite.
- **Each place has one entry point** that starts the modules in a fixed, commented order
  (error reporting first, then assets, saves, world build, gameplay, live features).
- **Block spawning until the world is built:** `Players.CharacterAutoLoads = false`, build,
  then `true`.

> Example (DigPower): `Main.server.luau` starts `ErrorService` first so a crash in the world build
> is reported, then `Analytics`, `MeshService`, the world, then each service.
> Example (HarvestHex): the match's `Main` sets `workspace PlaceRole = "match"` and starts
> `DataService`, `Analytics`, `StoreService`, `MapBuilder`, `MatchService`... in order.

## Remotes
One module creates every remote on the server and finds them on the client, from three lists:
`EVENTS` (RemoteEvent), `UNRELIABLE` (UnreliableRemoteEvent), `FUNCTIONS` (RemoteFunction). Each
entry has a one-line comment: direction, arguments, reply.

| Kind | Use for | Notes |
|---|---|---|
| RemoteFunction (client -> server) | actions that need a yes/no: buy, equip, pick | reply `{ Ok, Reason? }`; never invoke the client from the server |
| RemoteEvent | state pushes (a save snapshot, a toast, a death screen) | reliable and ordered |
| UnreliableRemoteEvent | high-rate state that the next message replaces (positions) | may drop; about 900 bytes a message, so chunk |

- Every client -> server remote is a public endpoint: validate every argument ([[Security and Exploits]]).
- Push state, don't poll: after every save change the server fires one snapshot event.
- Hot messages (many per second, many players) use `buffer` wire formats, not tables: positions as
  `i16` (studs x 8), ids as `u16`, angles as `u8`. One codec module packs and unpacks both ways and
  is tested in Lune.
- On the client, decode a hot message once and hand the result to every renderer that subscribed
  (an event bus). Subscribers treat it as read-only.

> Example (HarvestHex): `Shared/Remotes.luau`; `Shared/FxCodec.luau` packs each 20 Hz batch of
> cuts, kills, swings, hits and spawn events into one buffer; foes go 10 times a second over an
> UnreliableRemoteEvent, split under the size limit; `Controllers/FxBus` fans it out.

## State: attributes or snapshots
- **Attributes** on the Player, character or Workspace are the cheap way to share live values the
  server owns (a stat, a busy flag, "PortalOpen"). They replicate automatically. A UI hook that
  reads an attribute and then listens must read it again right after connecting ([[Roblox Gotchas]]).
- **Snapshots** suit a structured save: the server fires the whole small table after each write.
- Keep them consistent: a limit shown in the UI and enforced on the server reads **one shared rule**
  on both sides, never a config number on one and a computed one on the other.

> Example (HarvestHex): a +50 Pet Storage pass raised the server's limit while the window still read
> the config's 50, so a buyer saw STORAGE FULL. Fix: both read `Meta.petStorage(d)`.

## One multiplier stack
Every bonus to one stat goes through one function with named sources (upgrade, pass, pet, friends,
event, Premium, account level...). The HUD can show the breakdown, and a new pass is one more entry.
- Reserve slots for the store from day 1 (pass, boost, friends, Premium), even at x1, so the MVP
  ships without Robux but the code doesn't change when the store arrives.
- When two sources grant the same perk (an upgrade and a pass), each buy path checks the other.

> Example: DigPower `Shared/Economy.luau` (`STRENGTH_SOURCES`, `Economy.stat`); HarvestHex
> `Shared/Meta.boost` and `RunMath.stats`.

## Simulations: one shared step
For a game with a real-time simulation (a survivors match, a tower-defense wave, a race), put the
whole state in a plain-data `World` table and advance it with one `Step(world, dt)` that the server
and the test bots both call. The server is only the transport: positions in, effects out.
- Systems register in a fixed order (weapons, director, foes, projectiles, pickups, boss...).
- Behaviours are tables keyed by config (`beh = "charge"`), so a new enemy kind adds a function,
  not a branch in the loop ([[Combat and Enemies]]).
- Seed the RNG and log the seed so a bug is replayable.

> Example (HarvestHex): `src/shared/Sim/*` (World, Step, Director, Foes, Weapons, Boss, Pvp);
> `MatchService` steps it at 20 Hz. The Lune pacing bots run the same Sim.

## Signals and hooks
- Use a `BindableEvent` (or a small signal) per service event (`SessionService.Ticked`).
- Hooks that run inside a save change (`DataService.BeforeRelease`, after-update hooks) must not
  yield; pcall each so one bad hook only logs.

## Avoid require cycles
- A tiny shared module for "who owns what" (entitlements) that every service can require.
- When two Sim systems need each other, inject the function (`Weapons.pvp = Pvp`) instead of
  requiring both ways.

## Dev-only code
Dev actions (add currency, skip the clock, reset a save) are routed through one table, mounted
only in Studio and, live, only for admins or the owner. Details: [[Testing]] "Dev panel".

## Asset ids in tables
Every image, sound and mesh is looked up through a config key (`Images.icon("coin", standIn)`),
with id 0 until uploaded and a stand-in meanwhile. Uploading then changes a table, not code
([[Asset Pipeline Overview]]).

## Starter code to copy
The generic modules worth copying into a new game (save layer, store pipeline, leaderboards,
warm-up, mesh loader, check harness, analytics tool...) are listed per game in its case study:
[[DigPower]] "Reusable code", [[HarvestHex]] "Reusable code". Copy the generic parts, never the
game content.
