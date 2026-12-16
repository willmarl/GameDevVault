---
tags: [genre, moc, planning]
---
# Genre Index

The genre picker. Choose the genre whose **core loop** matches the pitch, then read that page:
it has the loop, the systems with MVP defaults, pacing targets, monetization, retention, camera,
server size, store genre, build order and risks. The row-by-row feature defaults for every genre
are in [[Genre Feature Checklist]].

Pages marked **shipped** are built on a game we made (see the case study). The others are
researched from the top Roblox games and not yet tested by us.

## Compare the genres
| Genre | Core loop | Camera | Server size | Store genre -> subgenre | Run or session | Main monetization | Page |
|---|---|---|---|---|---|---|---|
| **Incremental simulator** (shipped) | Hit or step for +1, push through zones, cash in, buy a multiplier, rebirth | Free 3D | small, ~12 | Simulation -> Incremental Simulator | ~7 min sessions; first rebirth 2-5 min | Stat ladder passes (x2, x4, x8...), boosts, packs, spins | [[Incremental Simulator]] |
| **Roguelite survivors** (shipped) | Move, auto-attack a growing horde, level-up cards, survive the clock, bank for the meta shop | Fixed RTS tilt | match = lobby size, up to 6; hub bigger | Survival -> None (or RPG -> Action RPG) | 5-30 min runs (length modes) | Revive, x2 currency, XP pass, unlock skips, starter pack | [[Roguelite Survivors]] |
| **Obby and platformer** | Jump stage to stage, respawn at checkpoints, reach the end | Default third person | ~20-30 (tower obby rounds 8-15) | Obby & Platformer -> Classic / Tower / Runner | 15-60 s stages; ~8 min tower rounds | Skip Stage, VIP, cosmetics | [[Obby and Platformer]] |
| **Tycoon and idle** | Claim a plot, droppers make cash, buy the next button, rebirth | Default third person | = plot count, ~6 | Simulation -> Tycoon / Idle | first plot 30-60 min | x2 Cash, Auto-Collect, VIP, cash packs | [[Tycoon and Idle]] |
| **Factory and automation** | Mine, place belts and machines on a grid, chain recipes, deliver to unlock tiers, raise items per minute | Top-down build view plus default third person | = plot count, ~6-8 (start; test the tick) | Simulation -> Tycoon (or Strategy) | first tech tree 45-90 min (target); timed challenge 3-10 min | x2 output, Auto-Collect, VIP, bigger plot, boosts, belt and machine skins | [[Factory and Automation]] |
| **Tower defense** | Place and upgrade units by a path, survive waves, earn units between matches | Free, zoomed out / top-down to place | lobby 20-30; match 1-4 | Strategy -> Tower Defense | 15-30 min matches | Cosmetics (strategy) or summons with pity (collection), battle pass | [[Tower Defense]] |
| **Shooter and combat** | Fight in short rounds, level up, unlock and show off cosmetics | First person / over the shoulder | 2-10 duels, 12-20 FFA, 50-100 BR | Shooter -> Deathmatch / BR / PvE; Action -> Battlegrounds & Fighting | 30-90 s rounds, 3-10 min matches | Cosmetics only: skins, cases, season pass | [[Shooter and Combat]] |
| **Open-world action RPG** | Roam level zones around a safe hub, knock down and recruit creatures, bank loot at safe points, gear up, team up for portal bosses | Chase camera (vehicle) / free 3D | ~12-16 open world; boss party 1-4 | RPG -> Action RPG (or Open World & Survival RPG) | 20+ min sessions; 3-5 min trips between banks; 2-6 min bosses | x2 currency / XP passes, boosts, storage, cosmetics (paint, skins), private servers; no Robux-only power | [[Open-World Action RPG]] |
| **Stealth and hide** | Sneak past patrols with vision cones, grab loot, bank it in a saved hideout, survive the night for a streak | Free 3D | ~8 hideouts (rounds 8-16) | Survival -> (check at launch; not in [[Game Details Form]]'s list) | ~4 min nights, ~20 min sessions | Streak-save ladder, currency passes and packs, consumables, cosmetics | [[Stealth and Hide]] |

The camera rows are explained in [[Camera and Controls]]; the store genres and their rules (the
genre locks after a save) in [[Game Details Form]]; the monetization patterns in
[[Monetization by Genre]].

## Which systems each genre needs
**M** = MVP, **P** = post-launch, **o** = optional (decide per game), **-** = not needed. The
full list is
[[Genre Feature Checklist]].

| System | Sim | Rogue | Obby | Tycoon | TD | Shooter | ARPG | Stealth | Where it's explained |
|---|---|---|---|---|---|---|---|---|---|
| Hub world | M | M | o | - | M | o | M | - | [[World and Level Layout]] |
| Separate match place (reserved servers, teleports) | - | M | - | - | M | o | o | - (o for round games) | [[Multiplayer and Places]] |
| Combat and enemies | - | M | - | - | M | M | M | - (seeker NPCs instead) | [[Combat and Enemies]] |
| Prestige / rebirth | M | - | o | M | - | - | - | o | [[Progression Systems]] |
| Meta shop between runs | - | M | - | - | M | o | - | - | [[Progression Systems]] |
| Account level | o | M | - | - | M | M | M | o | [[Progression Systems]] |
| Pets / collectibles | M | M | P | o | M | - | M | o | [[Progression Systems]] |
| Daily reward, spin, events | M | M | P | M | M | P | M | M | [[Retention and Live-ops]] |
| Leaderboards | M | M | M | M | M | M | M | M | [[Leaderboards]] |
| Pacing bot | M | M | o | M | M | - | M | M | [[Economy and Balance]] |
| Server-side hit checks and anti-cheat | o | M | o | M | M | M | M | M | [[Security and Exploits]] |

## Picking a genre
- **Pick the genre of the core loop,** not of a side system: a roguelite with a pet shop is
  still a roguelite.
- **Mixing genres:** take the main genre's page and add rows from the second (a simulator with a
  boss, a TD with a roguelike tower). Drop any row that fights the main loop.
- **Fit the owner's constraints:** a young audience, mobile first, a small team of agents. Long
  content pipelines (hundreds of obby stages, many maps) cost more than systems; collection
  games need a steady stream of new units.
- **Don't build on someone else's IP** (anime characters, brands): moderation and takedown risk.
- No page yet for horror, roleplay and social, fighting-only, party and minigames, or story and
  adventure. Driving-based RPGs are covered by [[Open-World Action RPG]]; pure racing still has
  no page. For those, research the top games the way the researched pages do, then write the
  genre page before planning.

## Case studies
- [[DigPower]]: an incremental simulator ("+1 Strength Excavator").
- [[HarvestHex]]: a roguelite survivors game ("Harvest Hex: Scythe Survivors").
- [[SpiritDrift]]: an open-world action RPG where you are a car (in progress).
- [[BuildMarbleRun]]: a build-a-track tycoon, a toy marble run (in progress).
- [[ToyFactory]]: a factory and automation game with a timed Build-Off mode (in progress).
- [[RetailHideout]]: a stealth game with a steal layer (in progress).
- [[SailHome]]: an incremental simulator built as a water speed obby: you drive a toy boat through numbered stages that need more Speed (in progress; the first design, a wave-smashing distance run, was dropped at Gate A)..
- [[HaulBrawl]]: an objective shooter where a grab gun's output is the score (in progress).
- [[DinoDig]]: an incremental simulator of the dig-and-sell kind: dig down through the ages, sell fossils, hatch dinosaurs that dig with you (planned).
- [[GooBlast]]: an incremental simulator built as a blast-jump speed obby with TF2-style movement: every launch pays +1, every rebirth adds a sticky (planned).
- [[RailRaid]]: an inverse tower defense: a 3D printer prints an attack train and you lay its track live through turret forts (planned).
- [[ScrapSpire]]: a beatable incremental with automation: bots build a 100-floor Spire of crunched junk, the finale prints Sudo, a machine that wipes the world, and Gems make the next climb faster (planned).
- A metal-detector search-and-clear game (pond to ocean, a lost USB stick) was planned and parked on 2026-12-14 before any build: a clone of a cleaning sim without a named improvement, on a theme that hides the progress. No case study; the research is in [[Incremental Simulator#Clean-to-100% simulators]].
