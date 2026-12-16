---
tags: [genre, tower-defense]
---
# Tower Defense

Enemies walk a path in waves; the players place and upgrade units (towers) beside it to stop
them before they reach the base. On Roblox the genre splits in two: strategy-first games where
everyone has the same towers, and collection games where units come from summons (gacha). The
collection games are among the biggest earners on the platform (research).

We haven't shipped one yet. Claims marked (research) come from genre write-ups and the top
games; treat them as starting values to test.

Compare with the others in [[Genre Index]]; per-genre feature defaults are in
[[Genre Feature Checklist]].

## Reference games (research)
| Game | What it does |
|---|---|
| Tower Defense Simulator | Strategy first, no gacha: 20+ towers with upgrade paths; lobby elevators per mode and map; earns from cosmetics (tower skins, trails, seasonal items) |
| Tower Defense X | Strategy first, the closest to Bloons TD |
| Toilet Tower Defense | Meme units; earns heavily from crates (unboxing) |
| All Star Tower Defense | Summon gate with rotating banners; Story Mode, an Infinity Tower, timed Raids |
| Anime Vanguards | Banners that rotate hourly, pity, dungeons, roguelike "worldlines", co-op up to 24; ~32-min average session; a major update about every 6-7 weeks |
| Anime Defenders | Gacha plus branching skill trees, enchants and relics |

Store genre: Strategy -> Tower Defense ([[Game Details Form]]).

## The loop
**In a match**
1. Pick a loadout (e.g. 5-6 units) in the lobby, join a match (an elevator or a queue).
2. A wave walks the path. Killing enemies pays match cash.
3. Spend match cash placing units and upgrading them (each unit has 3-5 upgrade levels; some
   have two paths).
4. Waves get harder; bosses on set waves. Win by clearing the last wave; lose when the base's
   HP runs out.

**Between matches**
5. Earn the meta currency (coins or gems) and XP by mode and difficulty.
6. Buy or summon new units, level them, evolve them.
7. Unlock harder modes and maps. Repeat.

## Design rules
- **Placement is the skill.** The path has corners and chokepoints worth fighting over; each map
  forces different spots.
- **Unit roles:** single-target, splash, slow or stun, detection (hidden enemies), support or
  buff, and an **economy unit** (a farm that pays cash per wave). Every wave mix should need at
  least two roles.
- **Enemy types:** fast, armoured, flying, hidden, splitting, boss. Introduce one per few waves.
- **Readable upgrades:** each level shows the numbers it changes (damage, range, rate).
- **Targeting options** per unit: first, last, strongest, closest.
- **Difficulty modes** (easy to hardcore) with rewards that grow with difficulty; an endless
  mode for the top players.
- **Speed-up** (x2 wave speed) and **skip wave** for early waves.
- **Co-op splits the work:** in a 4-player match each player gets their own cash and placement
  cap, or the map gets wider.

## Inverse tower defense
(planned, [[RailRaid]]) The roles swap: the player is the attacker and routes units *past* the
towers to a goal, and the towers are the level. Mechanic references: route-the-convoy strategy
games, and base-raid mobile games for the async PvP.
- **The route is the skill,** not placement. Give the attacker real route choices (several ways
  around, walls to break, a laser that punishes straight lines) and a few active abilities
  (smoke, shield, a speed burst).
- **The unit mix is the second skill:** a queue the player sets (tank, shield, repair, decoy,
  gunner, wall-breaker, scout for hidden mines), produced over time from a budget, so the order
  matters.
- **Stars, not a win/lose:** 1 for reaching the goal, 2 for half the loot, 3 for destroying the
  core. A naive player should 1-star the next level 2 times in 3.
- **Every level must have a legal route:** a validator checks it, including every player-built
  defence.
- **Async PvP:** players build a defence on their plot, and others raid a saved snapshot
  ([[Genre Feature Checklist]], "Async base raids"). The defender loses nothing (kid-friendly);
  trophies come only from server-run raids; revenge on join.
- **Nothing paid changes damage or defence in PvP;** a paid revive is campaign only. Cosmetics
  carry the store.
- One place works: private raid arenas far from the hub, built from level data at raid start, so
  there are no teleports.

## Systems checklist (MVP defaults)
| System | MVP default |
|---|---|
| Lobby and matchmaking (elevators or a queue to a reserved server) | MVP ([[Multiplayer and Places]]) |
| Path, waves, enemies (data-only) | MVP ([[Combat and Enemies]]) |
| 6-10 units with 3-5 upgrade levels | MVP |
| Loadout (5-6 slots) | MVP |
| 2-3 maps, 2-3 difficulties | MVP; endless and raids post-launch |
| Meta currency and unit shop | MVP |
| Summons (gacha) with pity | Optional design choice; post-launch at the earliest, policy-gated (below) |
| Unit levels, evolutions, traits | Post-launch |
| Daily reward, quests, battle pass | Post-launch ([[Retention and Live-ops]]) |
| Trading | Post-launch; only with care (scams, policy) |
| Leaderboards | Highest wave in endless, wins, Top Spenders ([[Leaderboards]]) |

## Monetization
Two models (research):
- **Strategy model:** the towers are earned; Robux buys cosmetics (tower skins, effects), a VIP
  pass, x2 coins, extra loadout slots, and premium towers that are sidegrades, not must-haves.
- **Collection model:** a premium currency buys summons from rotating banners with a pity
  counter, plus a battle pass and limited event units. It earns the most, and it is a **paid
  random item:** odds shown, hidden where policy restricts it, and it changes the content rating
  ([[Policy and Safety]], [[Content Rating]]). Our own rule set allows it only with a fixed-reward
  fallback where restricted.
- Match products: a revive for the base (one per match), x2 speed, a skip.
- Rules: [[Monetization and Pricing]], [[Monetization by Genre]].

## Retention
- New units, maps and events on a steady cadence; the top games ship a major update every 1-2
  months (research).
- Limited and returning event units; evolution quest lines.
- Daily quests and a battle pass; a Discord or group community.
- Harder modes as the long-term goal (hardcore, endless records).

## Session and pacing targets
| Target | Window |
|---|---|
| First match | under 10 min, winnable by a new player on the easiest mode |
| A normal match | 15-30 min (top-game average session ~32 min, research) |
| First new unit | after the first or second match |
| Unlock the second difficulty | within the first session |

Simulate waves with a bot: for each map and difficulty, find the cheapest placement that wins,
and check a new player's starter loadout can win easy mode ([[Economy and Balance]]).

## Camera and controls
- A free 3D camera you can zoom far out and tilt over the map, or a top-down view while placing
  ([[Camera and Controls]]).
- Placement with a ghost preview that turns red where placing is invalid, rotate, confirm.
  On phones, tap to place with a confirm button (no drag-only placement).
- The HUD: the loadout bar at the bottom, cash and wave top, the selected unit's upgrade panel
  at the side.

## Engineering notes
- **Enemies are data, not Humanoids:** position = distance along the path; the server moves them
  as numbers and clients draw them. Hundreds of Humanoids kill the frame rate
  ([[Combat and Enemies]], [[Performance and Mobile]]).
- **Placement is validated on the server:** the spot, the cost, the unit cap, the owner.
- **Targeting and damage on the server,** at a fixed tick; clients play effects.
- Count Parts per enemy model on phones; pool the models.
- Each match is a reserved server; the loadout and difficulty travel with the teleport
  ([[Multiplayer and Places]]).

## Server size
Lobby servers can be large (20-30). **Matches: 1-4 players** in most games (the TDS hardcore
elevator caps at 3), up to 24 in a few raid-style modes (research, not yet tested by us).

## Build order
1. One map, one path, one enemy, one tower; waves on a timer; cash per kill.
2. 6 units with upgrades, 5 enemy types, a boss, win and lose.
3. The lobby and the match place, the loadout, saves.
4. Meta currency, the unit shop, 2 more maps, difficulties.
5. Store, daily reward, store page ([[Launch Checklist]]).
6. Post-launch: summons (if chosen), events, endless mode.

## Risks
- Using another franchise's characters (the anime TDs): IP and moderation risk. Make our own.
- A gacha economy that needs constant new units to stay alive.
- Too many enemies for phones.
- Co-op where one strong player solos everything and the others watch.
