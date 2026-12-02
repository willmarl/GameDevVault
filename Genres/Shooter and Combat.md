---
tags: [genre, shooter, combat]
---
# Shooter and Combat

Player-versus-player games where skill decides the fight: first-person or third-person shooters
(arena duels, deathmatch, battle royale, PvE), and melee "battlegrounds" fighters built on
combos. The top games sell cosmetics, not power.

We haven't shipped one yet. Claims marked (research) come from write-ups of the top games; treat
them as starting values to test.

Compare with the others in [[Genre Index]]; per-genre feature defaults are in
[[Genre Feature Checklist]].

## Reference games (research)
| Game | What it does |
|---|---|
| RIVALS | Round-based 1v1 to 5v5 duels, first to 5 rounds, one life a round. 52 weapons over primary, secondary, melee and utility; 30 maps, 21 modes. Ranked from level 50 with hidden MMR and map bans. Cosmetics only: skin cases (R$ 249), a season pass, bundles; weapons and skins also earned with keys. Input-based matchmaking (phones meet phones). A major update about every 5 weeks |
| Arsenal | Fast free-for-all gun game (each kill swaps your weapon). Cosmetics (characters, skins, kill effects, melee) from an earned currency or Robux |
| Phantom Forces | Team shooter with weapon unlocks by level and attachments |
| The Strongest Battlegrounds | Melee fighter: characters with movesets, combos, blocks, ragdoll. Almost no progression by design; light monetization (kill sounds, cosmetics, character passes) |
| Fling Things and People (Horomori) | Physics sandbox, not a shooter: one shared island, left-click puts a grab line on any prop or player, right-click throws, the wheel sets grab range (2-20 studs, 30 with a pass). Protected building plots where others cannot grab you. About 3.8 billion visits and 25k concurrent on one snapshot (research). Proof that grabbing and throwing is fun on all devices; it has no score or teams |
| Paint War (Beleron Studios) | Two teams (Cyan, Red) paint floors and walls with gear; the most painted territory when the timer ends wins (research). A Splatoon-style objective mode on Roblox; small, no player counts shown, so treat as a pattern, not proof of demand |
| Paint Wars (ChampnFrank Games) | Auto-assigned teams cover the arena floor in team colour before time runs out; most painted floor wins, no power-ups (research). Same pattern as above; both show the genre is open but thin |
| Base Wars | Team shooter where facility captures and carrying the enemy flag home are the biggest point sources, ahead of kills (research). An objective-over-kills scoring pattern in a conventional shooter |

Store genre: Shooter -> Deathmatch Shooter / Battle Royale / PvE Shooter; or Action -> Battlegrounds
& Fighting ([[Game Details Form]]).

## The loop
**In a match**
1. Spawn with a loadout. Fight. Score kills, rounds or objectives.
2. Respawn (deathmatch) or wait for the next round (round-based).
3. The match ends on a score or a timer; results show XP, currency and stats.

**Between matches**
4. XP raises the account level; levels unlock weapons or modes.
5. Earned currency (keys, coins) and Robux buy cosmetics: skins, wraps, charms, kill effects,
   emotes.
6. A season pass gives a goal per season. Ranked play is the long-term goal.

## Design rules
- **Power is never sold** (research: the top shooters are cosmetics only). Anything that changes
  damage, health or speed is earned in play, and even then sidegrades beat strict upgrades.
- **Time to kill** decides the feel. Fast TTK (Arsenal) rewards aim; slower TTK with abilities
  rewards positioning. Pick one and tune every weapon against it.
- **Weapon variety by role** (close, mid, long, explosive, melee, utility), balanced by numbers in
  one config, re-tuned from live stats (kills, picks, win rates per weapon).
- **Short rounds and fast requeue:** players should be back in a fight within seconds.
- **Spawn safety:** no spawning in sight of an enemy; a short spawn shield.
- **Maps:** small arenas for duels, lanes and cover for team modes; readable silhouettes against
  the background.
- **Fighters (battlegrounds):** a basic attack string (M1 combo), 4 moves per character, a block
  or parry, a dash. Depth comes from combos and timing, not unlocks (research).

## Objective shooters (aim isn't the skill)
For games where casual players should beat sharp aimers. Reference for the mechanic: Splatoon's
Turf War.

**The principle:** the weapon's output IS the score, so a miss still helps. Ink that misses every
player still paints the floor, and the paint is the score. Pick a weapon whose output is
something countable (paint, moved props, captured ground), then score where that output is when
the clock ends. Hitting players matters only because it interrupts the other team's output.

**Design rules**
- **One number drives several stats.** A single value (a prop's weight) sets points, damage,
  follow speed and carry slowdown, so a big score costs speed and visibility.
- **Heavy hits are slow and can't be flicked.** Big damage needs a slow, telegraphed swing, so it
  rewards timing and position, not flick aim.
- **The core action needs no precise aim.** A grab or paint action snaps to the nearest target in
  a wide cone; aim is for the optional attack.
- **A late comeback event** (a big prize or a zone swap near the end) keeps the team behind
  playing.
- **KOs interrupt the objective, they don't decide it.** A hit makes the target drop what it
  carries; a knockout only costs time. Kills never appear in the score.
- **Pillar numbers the sim asserts** ([[Economy and Balance]], [[Testing]]): an objective team
  with poor aim beats an aim team with perfect aim 70%+ of matches; sharp aim over casual aim
  with the same roles 55-70%; the team behind at 2:00 still wins 25%+.
- Rules are one config; the prototype sim runs thousands of bot matches before any Roblox code.
- **A physics gun uses Garry's Mod's controls,** which players already know: hold left click to
  grab, the mouse wheel moves the prop closer or farther, right click freezes it in place, and a
  curved beam bends from the gun to a lagging prop. Freezing is a strategy layer of its own (a
  frozen fort); an enemy unfreezes one by holding the gun on it for a few seconds. Throwing goes
  on another key (E). Medium props must be throwable, not only the light ones.
  > Example (HaulBrawl): Gate B, 2026-12-02. The build had right click = launch and E = pin; the
  > owner expected Garry's Mod and found a crate (25 kg) too heavy to throw.

**Roblox engineering notes (research, not yet tested by us)**
- **Physics props:** two ways to move a grabbed prop. Network ownership gives the holder smooth
  motion (`SetNetworkOwner` plus a force-capped constraint); the server checks speed, range and
  position every step and takes ownership back on a violation. Server Authority (opt-in via
  `Workspace.AuthorityMode`, needs StreamingEnabled) keeps props server-owned and predicts on the
  client, which resists cheats; constraint movers under it are undocumented.
- **A spike first:** compare both at about 150 ms simulated latency on a phone-class frame budget
  before building ([[Roblox Gotchas]], [[Performance and Mobile]]).
- **Prop budget:** 150-250 simple-collision props is the starting guess for phones.
- **Hits come from mass and velocity near characters, checked on the server**
  ([[Security and Exploits]]).

> Example (HaulBrawl): a 4v4 grab-gun game where the score is the kg in your base at the whistle;
> see [[HaulBrawl]].

## Systems checklist (MVP defaults)
| System | MVP default |
|---|---|
| Weapons with client feedback and server hit checks | MVP ([[Combat and Enemies]]) |
| 1-2 modes, 3-4 maps | MVP |
| Matchmaking or join-in-progress servers | MVP ([[Multiplayer and Places]]) |
| Account level and weapon unlocks | MVP |
| Kill feed, scoreboard, results screen | MVP |
| Cosmetic skins with an earned currency | MVP (the economy starts at launch) |
| Season pass | Post-launch |
| Ranked mode | Post-launch, once there are enough players |
| Cases (paid random cosmetics) | Post-launch, policy-gated (below) |
| Anti-cheat basics (server validation, rate limits) | MVP ([[Security and Exploits]]) |
| Leaderboards | Kills, wins, level; Top Spenders ([[Leaderboards]]) |

## Monetization
- **Cosmetics:** weapon skins, wraps, charms, kill effects, emotes, character skins, bundles.
- **A season pass** that returns more than its cost in currency when completed (RIVALS: about 5x,
  research), so it pays for the next one.
- **Cases** (random skins) are paid random items: odds shown, hidden where policy restricts
  them, a direct-buy alternative, and they change the content rating ([[Policy and Safety]],
  [[Content Rating]]).
- **Private servers** for squads, and a VIP pass with cosmetic perks.
- Never: damage, health, aim help or paid weapons that beat free ones.
- Rules: [[Monetization and Pricing]], [[Monetization by Genre]].

## Retention
- Regular content (maps, weapons, modes) on a steady cadence (research: RIVALS ships a major
  update about every 5 weeks).
- Daily and weekly challenges paying currency; seasons with a pass.
- Ranked tiers; friends and parties.
- Limited-time modes and event skins ([[Retention and Live-ops]]).

## Session and pacing targets
| Target | Window |
|---|---|
| Join to first fight | under 20 s |
| A round (duel) | 30-90 s |
| A match | 3-10 min |
| First unlock | after the first match |
| Ranked unlock | after many hours (RIVALS: level 50, research) |

## Camera and controls
- First person or over the shoulder (shift-lock) ([[Camera and Controls]]).
- **Mobile:** an aim stick and a fire button on the right, optional auto-fire on target, and
  matchmaking by input type so phones meet phones (research). Test every weapon on a phone.
- Gamepad support from the start for consoles.
- Crosshair, hit markers and a damage direction indicator.

## Engineering notes
- **The client predicts, the server decides.** The client draws the shot and the tracer at once;
  the server checks the hit (raycast from the player's server position, a range and line-of-sight
  check, a fire-rate check) with a small lag allowance ([[Combat and Enemies]],
  [[Security and Exploits]]).
- **Rate-limit every remote** (fire, reload, ability).
- **Projectiles** with travel time are simulated as data (a fast-cast style module), not as
  physics parts.
- Rounds run in a match place or a reserved server; the lobby is a separate place in bigger
  games ([[Multiplayer and Places]]).
- Watch the network: test with simulated latency and packet loss (the Roblox network simulator).

## Server size
- **Duels and small teams:** match servers sized to the mode (2-10 players).
- **Deathmatch / free-for-all:** about 12-20 per server.
- **Battle royale:** 50-100, with a bigger map and StreamingEnabled.
(Research, not yet tested by us.)

## Build order
1. One weapon, one map: move, shoot, hit, die, respawn, with server checks.
2. 6-8 weapons, the kill feed, scoreboard, one mode, matchmaking.
3. Account level, unlocks, results screen, saves.
4. Skins and the earned currency; store page ([[Launch Checklist]]).
5. Post-launch: season pass, ranked, cases, new maps.

## Risks
- Cheaters: one aimbot empties a server. Server checks are an MVP feature.
- Too few players to fill matches at launch: start with join-in-progress modes, add ranked later.
- Violence and content rating: keep it stylised, no blood or gore, to stay in the Mild band
  ([[Content Rating]]).
- Phone controls that can't compete.
