---
tags: [genre, rpg, open-world, vehicles, researched]
---
# Open-World Action RPG

A shared open world split into level zones around a safe hub. The player roams, fights wild
creatures in real time, levels up, gears up and pushes into the next zone; creatures can be
defeated for XP or recruited, and dungeon portals open boss fights for small groups. Typical
references on Roblox: Blox Fruits (open-world ARPG, level-gated seas, raids), Loomian Legacy and
Creatures of Sonaria (creature collecting), Dungeon Quest and Doors (party runs in their own
servers), and the driving games (Driving Empire, Car Crushers 2, Midnight Racing: Tokyo, A Dusty
Trip) for the vehicle side.

**Status: researched, not shipped.** Nothing here is tested on a game we made yet; the Spirit
Drift prototype is the first try. Treat every number as a starting value to measure.

Pick this genre when the fun is roaming a big world, getting visibly stronger, and choosing
what to fight and collect. If the fun is only racing (laps, times, a grid start), this is the
wrong page: pure racing has no page yet ([[Genre Index]]). The per-genre feature defaults are in
[[Genre Feature Checklist]].

## The loop
1. **Leave the safe point** (the hub or a checkpoint) and roam a zone that matches your level.
2. **Fight wild creatures** in real time. Weak hits and big hits knock them down.
3. **Decide:** finish a downed creature for XP and drops, or recruit it (pay, talk, or beat a
   challenge).
4. **Carry the risk:** currency and loot picked up in the field are *unbanked* until you reach a
   safe point. Death loses part of them, never gear.
5. **Bank and spend** at the safe point: heal, store, buy gear, spend stat points, swap the
   party.
6. **Push outward:** the next zone ring is harder and pays more. Dungeon portals and roaming
   bosses are the peaks; nearby players team up for them.
7. **Collect:** a dex of creatures, gear sets and cosmetics is the long tail.

> Example (Spirit Drift): the player IS a car. Spirits are knocked down by a weakness hit or a
> fast crash/drift slam, then negotiated with (pay scrap, chat, race them) or finished for XP.
> Contracted spirits are instant-swap forms on 1-4, each with **Q** (an area around you) and
> **F** (a cone in front). Gas stations are the safe points; Downtown is the hub (design notes:
> `Documents\roblox\SpiritDrift\docs\design.md`).

## What makes it fun
- **Something to fight within 10 s of leaving the hub.** An empty first street is the genre's
  main failure ("does it feel empty like City Trial?"). Spawn the first zone dense.
- **Movement is the toy.** In a vehicle game the drive must be fun with no enemies at all:
  drift, boost, jumps, a satisfying crash. Polish it before adding systems ([[Juice and Feel]]).
- **Getting stronger must be felt,** so the world doesn't scale to the player. Zones are fixed
  bands; going back to an old zone is a power lap. Level sync only inside group content.
- **Readable matchups:** a small element set with obvious weaknesses (fire beats ice). Bosses
  that want a specific element are what make collecting matter.
- **Risk until you bank** gives every trip a decision: push on or drive back. Keep the loss small
  (a share of unbanked currency) so kids aren't punished.
- **Kids don't min-max:** stat points and gear can be simple. Spend the effort on feel and on
  creature variety.

## Vehicles as the player
How the top driving games do it, and what to pick. (Camera rules in
[[Camera and Controls]]; movement checks in [[Security and Exploits]].)

**Feel target: Mario Kart 8, tuned with the owner in a Drive Lab.** Drifts that never cancel while
the button is held (steering only tightens or widens the arc), a hop on the drift button with no
steer, mini-turbo tiers shown by wheel sparks (no drift bar on the HUD), boost pads, ramps with air
time. Feel can't be specified in words: build a test loop (straight, hairpin, S-bends, sweeper,
banked turn, ramp, boost pads, overpass) with 4 named presets and live tunables, and narrow down
with the owner by comparing pairs.
> Example (SpiritDrift): Gate B (2026-11-30): "i want it to drive like mario kart 8 physics ...
> create several scenarios of different sections and just binary search/trial and error".

**Physics model: build a custom arcade car, not a VehicleSeat car.**
- `VehicleSeat` + wheel constraints (or A-Chassis) gives sim-like handling, many parts and
  fiddly tuning; its default mobile control puts throttle and steer on one thumbstick, which
  developers replace with their own buttons anyway.
- **A raycast car** is the usual arcade choice: one invisible box body, four downward raycasts
  as springs (suspension), and forces for drive, grip and steering (`VectorForce` or
  `LinearVelocity`, `AlignOrientation` to keep it upright). Wheels and body shell are massless
  visuals placed by the client. Drift = cut sideways grip while held, a boost on release.
- One collider, few parts: cheap to replicate and to draw many of ([[Performance and Mobile]]).
> Example (Spirit Drift): arcade raycast car; drift is a held button with a release boost, as in
> the prototype.

**Network ownership: the driver's client simulates its own car; the server checks it.**
- Call `SetNetworkOwner(player)` on the car's root part when it spawns (it covers the assembly).
  Server-owned cars feel laggy to drive; DevForum vehicle threads agree on this.
- An idle server-owned raycast car costs server time per tick: despawn or anchor cars nobody
  drives.
- **Speed checks per car, not per character:** a client-owned car can run at its own top speed
  and slip past a walk-speed guard. Use the car's max speed from its gear, plus slack, with the
  same "last good position" guard as characters; snap back on a breach.
- **Damage, knockdowns and pickups use the server's view:** speed for a crash knockdown comes from
  the server's own position deltas, clamped to that car's max, never from a client-reported
  speed or `AssemblyLinearVelocity` taken on trust.
- **Roblox Server Authority** (client prediction + rollback) is the official long-term fix for
  movement exploits. Its engineers noted drift in some constraint/BodyMover vehicles; check its
  status when the build starts and switch only if vehicles behave.

**Player cars don't collide with each other** in a PvE game: put cars in a collision group that
ignores itself. No griefing, no physics flings, no ownership fights at a portal crowd.

**The player still has a character.** Keep an invisible character seated in the car, so
streaming focus, prompts and chat bubbles keep working; the car's root is what the player owns.

**Creatures are server data, not physics parts.** A crash is a server distance-and-speed check
between the car and a creature row; the client predicts the bump (camera shake, a small
slowdown, a hit flash) and the server confirms ([[Combat and Enemies]]). A "push the boss off
the platform" fight is data too: the boss has a position and a knockback velocity, and it
falls when it leaves the platform radius.

**Mobile controls.**
- Left thumbstick steers; pulling it down brakes and reverses. An **Auto-Gas** option (on by
  default on touch) holds the throttle so one thumb drives.
- Right side: a big **Drift** button, **Q** and **F** above it, the four form portraits (1-4)
  in a row above those. Nothing overlaps the thumbstick zone.
- Gamepad: triggers for gas and brake, a shoulder for drift.

**Camera.** A chase camera behind and above the car on a spring, FOV widening with speed,
holding the travel direction a little during a drift. The mouse or a right-thumb drag can orbit;
the camera eases back behind after ~1.5 s idle. A look-back key on PC.

## Zones and level gating
- **Each level band gets its own environment** (ground, buildings, props, sky and fog), blended at
  the borders, so moving up feels like travelling somewhere new (WoW's zones).
  > Example (SpiritDrift): suburbs for Lv 1-3, an abandoned rustbelt for 4-6, a wasteland for 7-10
  > (owner, Gate B 2026-11-30); plus race-track roads: long curves, overpasses, elevation, ramps.
- **Rings of rising level around the hub**, each ring a band of levels (WoW-style). Signs and the
  map show the band; the HUD warns when the zone is far above you.
- **Gate softly with danger, hard only for big jumps.** Blox Fruits gates whole seas by level
  (the Third Sea from level 1500) and raids from ~1100; Dungeon Quest gates each difficulty by
  level. A soft gate (enemies that out-level you) keeps exploration open; a hard gate suits a new
  world.
- **Each ring pays more per minute** than the one inside it (the rule is in
  [[Economy and Balance]]), so moving out always feels right.
- **Safe points every ~60-90 s of travel**, at fixed spots per ring, so banking is a choice, not
  a long trip.
> Example (Spirit Drift, pending the owner's yes): Maple Hills Lv 1-3, Birchwood Estates Lv 4-6,
> Oakridge Heights Lv 7-10 around a hand-built Downtown; gas stations heal, bank scrap and act as
> checkpoints.

## Procedural seeded worlds in multiplayer
A Dusty Trip generates its road as you play and warns players not to move until generation is
stable: generation must finish before anyone drives on it.

- **One seed per server.** The server picks the seed at boot and sets it as an attribute; every
  client and the server build the same streets from it. Fixed parts stay hand-built (the hub,
  zone ring boundaries, safe-point spots) so level gating and onboarding don't change per server.
- **Generate before anyone can reach it:** players spawn in the hand-built hub while the suburb
  generates, and the exits open when it's done.
- **Your own RNG, not `math.random`.** `math.random` shares state between scripts. `Random.new(seed)`
  is per object, but a Roblox engineer warned its results can differ across platforms for some
  inputs, so write a small integer hash/PRNG in Luau for anything that must match on every
  device.
- **Chunked generation:** split the world into chunks; each chunk's seed is a hash of
  (world seed, chunk x, chunk z), so any chunk can be built alone, in any order, on any machine.
  Road graph first (streets, intersections, cul-de-sacs, lots), then lots, then decoration.
- **Who builds what:**
  - **The server** builds the data (road graph, lots, safe points, portal spots, spawn tables) and
    the **coarse collision** (road surface, curbs, house blocks) as real parts, so the server's
    checks and every client's physics agree. StreamingEnabled sends it to clients.
  - **Each client** adds decoration (trees, fences, mailboxes, lawn clutter) locally from the same
    seed, only near the camera, and recycles it. Decoration has no collision that matters to play.
  - Same split as HarvestHex's wheat ([[Roguelite Survivors]] "Field and world").
- **Streaming for a fast camera:** a car covers far more ground than a walker, so the streaming
  radius must cover ~3 s of top speed ahead. Client-side physics only runs in streamed areas,
  even for parts the client made, so keep the road under the car streamed in. House models
  stream `Atomic`; nothing stays `Persistent` unless a script truly needs it everywhere.
- **Instance budgets (starting values, measure on a phone):** coarse collision ~3-6 parts per
  lot; decoration drawn within ~250 studs; other cars past ~150 studs drop to a low-detail shell;
  creature models pooled, about 6-8 parts each. Count parts, not triangles
  ([[Performance and Mobile]]).
- **Prove determinism:** a Lune test builds seed N twice and compares a hash; in game, each client
  hashes its road graph and reports a mismatch to analytics ([[Testing]],
  [[Analytics and Data]]).
> Example (Spirit Drift): one seeded suburb per server to start, seeded chunks only if servers
> get crowded; curvy streets, T and 4-way intersections, cul-de-sacs as portal sites; Mario-Kart-
> style item boxes on the roads (server positions, server pickup check, free and random, never
> sold).

## Dungeons, raids and group bosses
- **Boss gimmicks deal big damage, never instant wins,** and boss arenas hand out FIXED,
  boss-appropriate items (not random boxes), so the right element helps but is never required.
  > Example (SpiritDrift, owner at Gate B): pushing the boss off the platform does heavy damage;
  > the arena's item boxes always give the item that suits that boss.
- **The pattern on Roblox:** a lobby or portal groups players, then they play the boss apart from
  the open world. Doors and Dungeon Quest send the group to its own server (pick a map and
  difficulty, form a party, teleport in); Blox Fruits runs raids in the shared server.
- **Two shapes:**

| Shape | Good | Bad |
|---|---|---|
| **In-server pocket arena** (a hidden platform far from the map, one per portal) | No teleport, no load screen; you come back to the same server, seed and unbanked loot; friends stay together | The open-world server pays for the fight; a cap on live arenas per server |
| **Reserved server** (a "Dungeon" place, `ReserveServer` + `TeleportAsync`, [[Multiplayer and Places]]) | The fight gets a whole server; big raids possible | Load screens both ways; the return may land in a different server (another seed); unbanked loot must be saved across the trip |

- **Default for an MVP: the pocket arena** for short mission bosses (2-6 min, 1-4 players). Move
  to reserved servers only for long raids or if arenas cost too much.
- **A portal stays open ~30 s** and announces itself to the whole server (a minimap ping and a
  banner), because with a big map "nearby" is rarely anyone.
- **Level sync down, not up:** inside a dungeon, stats are capped to its band so friends of
  different levels can play together and paid power can't trivialize it.
- **One gimmick per boss** (push it off the platform, hit it only with ice, chase it through
  traffic): readable, and a reason to own a certain form. Boss rules: [[Combat and Enemies]].
> Example (Spirit Drift, pending): cul-de-sac portals open mission-style bosses for whoever is
> nearby, with WoW-style level sync only in dungeons.

## Progression ladders
General rules: [[Progression Systems]]. For this genre:
- **Character level** from XP, with stat points per level (a few named stats, one plain effect
  each). Unlike other genres, the level IS power here.
- **Gear slots** with tiers per zone band; better gear drops or is sold in later rings. Gear is
  never lost.
- **Creature roster:** recruited creatures level with you (shared XP keeps swapping worth it).
  Launch with enough that each element has 2-3 choices; a thin roster makes every party the same.
- **Skills of your own** later (a trainer, a tree), kept apart from what creatures do.
- **Fusion or evolution** of creatures is the long-term hook (post-launch).
> Example (Spirit Drift): engine, wheels and chassis as gear; STR/MAG/VIT/LUK points; EXP share
> to every contracted spirit; a driving-technique skill tree (drift boost, nitro, jump, ram) and
> spirit fusion later.

## Pacing targets
Proposed, not measured: tune them with a pacing bot ([[Economy and Balance]]).

| Target | Window |
|---|---|
| First fight after spawning | <= 10 s of leaving the hub |
| First recruit | <= 2 min |
| First use of a second form or creature | <= 3 min |
| A trip between safe points | 3-5 min |
| First group boss | ~10-15 min into the first session |
| Session length | 20+ min (GameAnalytics: the 19+ min tier is where hits sit; median Roblox session 9.8 min, top 1% 21.1) |
| Second zone | end of session 1 or early session 2 |
| Last zone of the launch map | ~6-10 h |
| Roster complete | 15+ h, with rare creatures as the tail |

- **Every ring pays more per minute** than the one before; check it with the bot.
- Read D1 and session time first after launch (Roblox's own advice). GameAnalytics' medians are
  D1 10.3%, D7 1.6%; the top 1% reach D1 22.2%, D7 9.1% ([[Benchmarks]]).

## Multiplayer shape and server size
Technique: [[Multiplayer and Places]].
- **Server size ~12-16.** Blox Fruits runs 12-player servers for a large ARPG world. Every phone
  draws every car, its form effects and the creatures around it, and the zone rings split the
  players further. Measure on a phone before raising it ([[Performance and Mobile]]).
- **PvE only, so power can be sold** (see Monetization). No player-vs-player damage, no car
  collisions between players.
- **Loot to whoever grabs it first, kill credit to the finisher;** a downed creature can be
  claimed by the player who knocked it down for a few seconds before anyone can finish it.
- **Shared bosses scale with the players they can hurt.**
- **Party EXP:** a small bonus for driving near friends is fine in PvE.

## HUD and UI
General rules: [[UI and HUD Rules]].
- The party bar (forms 1-4 with portraits, element icons, Q/F cooldowns) bottom right on PC,
  above the buttons on touch.
- HP and the unbanked currency (marked as at risk) top left; the zone name and level band on
  entering a zone.
- A minimap with safe points, portals and other players; a full map on M or a tap.
- The death screen: what was lost, "Respawning at <safe point>", no paid revive needed.
- Stats, gear and party open from the HUD anywhere; buying happens in the hub.

## Monetization
Rules: [[Monetization and Pricing]], [[Monetization by Genre]].

**What counts as pay-to-win in PvE.** Top PvE games sell power: Blox Fruits sells 2x Money and
2x Boss Drops passes (its passes total about R$ 5,500), Loomian Legacy sells training and catching
speed-ups, Creatures of Sonaria sells Robux-only creatures. Players accept power against content.
The lines to hold:
- **Speed, not exclusivity:** a paid item makes you get there faster; every power has a free path.
- **No Robux-only creature stronger than the earnable ones.** A paid creature is a cosmetic
  variant or a shortcut to one that can also be earned.
- **Group content stays fair:** level sync caps paid power inside dungeons, so a payer helps the
  group without making it pointless.
- **The core verbs stay free:** never sell a guaranteed recruit or a boss skip.
- **Paid random items show odds** and pass [[Policy and Safety]].

| Kind | Pattern |
|---|---|
| Passes | x2 currency, x2 XP (check both against the pacing bot), extra storage for creatures and gear, fast travel between safe points, VIP cosmetics |
| Products | Currency packs scaled to the zone, 15-30 min boosts (XP, currency, luck), insurance that keeps unbanked loot on the next death |
| Cosmetics | Paint, rims, trails, horns, neon, creature skins: the main income that never touches balance |
| Other | Private servers (Blox Fruits charges about R$ 200 for 30 days), a group bonus (Driving Empire gives +15% cash), a starter pack after the first session, a gift per pass |

## Retention and live-ops
[[Retention and Live-ops]] has the general list. For this genre:
- **The dex:** a collection screen with silhouettes for unseen creatures; rare and roaming
  creatures announced server-wide.
- **Daily bounties** ("knock down 5 fire creatures", "win a race against a spirit") and a 7-day
  calendar.
- **A weekly rotating boss** with its own drop; events with a themed creature and a cosmetic.
- **Return to a different world:** a new seed per server keeps roaming fresh while the zones and
  the hub stay familiar.

## Server, store page and trailer
- **Store genre:** RPG -> Action RPG (alternatives: RPG -> Open World & Survival RPG, or
  Action -> Open World Action). The genre locks after a save ([[Game Details Form]]).
- **Server size:** ~12-16 for the open world; a reserved dungeon place, if used, at its party
  maximum (4).
- **Trailer:** the hook is movement plus transformation: a drift into a crash knockdown, a swap
  mid-drift, a boss pushed off its platform ([[Trailer]]).

## Build order
1. An HTML prototype (2D top-down is enough) with a bot: is roaming and fighting fun for 5+ min?
   Does swapping feel like transforming?
2. The vehicle (or movement) graybox on Roblox: the drive must be fun on a phone with no enemies.
3. Seeded generation of one zone, determinism test, streaming and a part budget on a phone.
4. Creatures as data, knockdown, recruit or finish, forms and their two abilities.
5. Hub, safe points, banking, saves, gear and stat points; zone rings and the pacing bot.
6. Group bosses (pocket arena first), level sync, portals with server-wide announcements.
7. Store, art, sound, store page, analytics, phone check ([[Launch Checklist]]).

## Risks
- **An empty world:** a big map with few players and sparse creatures feels dead. Dense first
  zone, server-wide portal pings, a small server.
- **Content cost:** zones, creatures and bosses are a pipeline; collection games need a steady
  stream of new units ([[Genre Index]]). Procedural streets help; creatures and bosses don't
  generate themselves.
- **Vehicle feel on a phone** is the make-or-break: test the drive on a real device early.
- **Client-owned movement:** speed and teleport exploits; per-car checks from day one
  ([[Security and Exploits]]).
- **Determinism bugs:** one device building a different street breaks collisions for that player.
- **Paid power creep:** every new pass makes the bot's fresh save faster; recheck the zone pacing.

## Sources
Researched 2026-11-30; most are guides and DevForum threads, not official figures.
- Blox Fruits: [private servers, 12 players](https://blox-fruits.fandom.com/wiki/Private_Servers),
  [shop and passes](https://blox-fruits.fandom.com/wiki/Shop),
  [sea requirements](https://progameguides.com/roblox/all-sea-requirements-in-blox-fruits-explained-roblox/),
  [raid level](https://robloxden.com/game-codes/blox-fruits/guides/how-to-raid-in-blox-fruits-full-guide-code-easiest-raid-etc).
- Loomian Legacy: [LoomiBoost and Game Pass](https://loomian-legacy.fandom.com/wiki/LoomiBoost_and_Game_Pass).
  Creatures of Sonaria: [Robux creatures](https://www.sportskeeda.com/roblox-news/creatures-sonaria-all-robux-creatures-dev-creatures).
- Dungeon Quest: [lobby and difficulty](https://allthings.how/dungeon-quest-reborn-beginner-guide-lobby-npcs-gear-and-difficulty/),
  [level gates](https://www.sportskeeda.com/roblox-news/dungeon-quest-dungeon-types-enemies-and-more).
  Doors: [lobby](https://breezewiki.discard.no/doors-game/wiki/Lobby).
- Driving games: [Driving Empire vs Midnight Racing Tokyo](https://earnaldo.com/blog/midnight-racing-tokyo-vs-driving-empire),
  [Car Crushers 2](https://www.sportskeeda.com/roblox-news/roblox-car-crushers-2-gameplay-features-more),
  [A Dusty Trip](https://roblox.com/games/16389395869/a-dusty-trip-ROCKET).
- Vehicles: [raycast vehicle](https://devforum.roblox.com/t/raycast-vehicle/1906980),
  [scripted suspension server load](https://devforum.roblox.com/t/minimising-load-on-server-with-scripted-suspension/479791),
  [A-Chassis ownership](https://devforum.roblox.com/t/a-chassis-car-collisions-lag/1443583),
  [mobile VehicleSeat buttons](https://devforum.roblox.com/t/mobile-buttons-for-vehicleseat/1791563),
  [vehicle anticheat](https://devforum.roblox.com/t/making-my-anticheat-work-in-vehicles-and-on-parts-with-velocity/876883),
  [network ownership docs](https://create.roblox.com/docs/scripting/security/network-ownership),
  [Server Authority docs](https://create.roblox.com/docs/projects/server-authority),
  [Server Authority deep dive](https://devforum.roblox.com/t/server-authority-tech-deep-dive-engineering-insights/4624565).
- Seeds and streaming: [seeded Random across devices](https://devforum.roblox.com/t/results-from-seeded-random-object-are-different-on-different-devices-despite-using-the-same-seed/2195975),
  [math.random shared state](https://devforum.roblox.com/t/mathrandom-is-different-for-every-client-even-though-i-used-the-same-mathrandomseed/1822960),
  [instance streaming](https://create.roblox.com/docs/workspace/streaming),
  [ModelStreamingMode](https://create.roblox.com/docs/reference/engine/enums/ModelStreamingMode).
- Benchmarks: [GameAnalytics 2025 Roblox report](https://www.gameanalytics.com/reports/2025-roblox-report),
  [Roblox retention analytics](https://create.roblox.com/docs/production/analytics/retention).
