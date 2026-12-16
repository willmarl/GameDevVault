---
tags: [genre, checklist, planning]
---
# Genre Feature Checklist

The features popular Roblox games share, with a default per genre. Every new game's plan
(`/plan-roblox`) walks this list row by row and sets each row to **MVP**, **post-launch** or
**N/A** for that game, with a one-line reason. The owner collected the first rows from games they
played; the genre columns come from our games and from research (see each genre page).

**Key:** **M** = MVP, **P** = post-launch, **o** = optional (decide per game), **-** = N/A.
Genres: **Sim** = [[Incremental Simulator]], **Rogue** = [[Roguelite Survivors]],
**Obby** = [[Obby and Platformer]], **Tyc** = [[Tycoon and Idle]], **TD** = [[Tower Defense]],
**Shoot** = [[Shooter and Combat]], **ARPG** = [[Open-World Action RPG]] (researched),
**Stealth** = [[Stealth and Hide]] (researched).

## Social and growth
| Feature | How | Sim | Rogue | Obby | Tyc | TD | Shoot | ARPG | Stealth | Notes |
|---|---|---|---|---|---|---|---|---|---|---|
| **Like + join group for a reward** | A "FREE REWARDS" chest in the hub: "Like the Game!" only asks; "Join the Group!" prompts and is checked on the server, once per account | M | M | M | M | M | M | M | M | Never reward likes (manipulation, no API). [[Retention and Live-ops]] |
| **Friend boost** | A bonus per friend in the server (e.g. +10% of the main stat, max 5) | M | - | o | o | o | - | o | M | A stat bonus breaks PVP fairness; in fair games give a cosmetic or currency bonus instead |
| **Favourite prompt** | After 30 min of play, at most every 3 days, only when no menu is open | M | M | M | M | M | M | M | M | [[Retention and Live-ops]] |
| **Gifting** | Buy a pass or product for another player in the server | M | M | P | P | P | P | P | P | [[Monetization and Pricing]] |
| **Leaderboards** | Three all-time boards: **Top Spenders, Time Played or a level, Top <the core loop>** | M | M | M | M | M | M | M | M | Sim: Wins, main stat. Rogue: Level, Survivor. Obby: stage or best time. Tyc: cash earned, rebirths. TD: highest wave. Shoot: kills, wins. [[Leaderboards]]: owner kept off, mock rows for the trailer |
| **Feedback mailbox** | A world object (or menu row) that opens "Share your feedback" | M | M | P | M | M | P | M | M | [[Analytics and Data]] |
| **Parties and matchmaking** | Join with friends; a lobby pad, an elevator or a queue to a match server | - | M | - | - | M | M | M | - | [[Multiplayer and Places]] |

## Feel ("juice")
| Feature | How | Sim | Rogue | Obby | Tyc | TD | Shoot | ARPG | Stealth | Notes |
|---|---|---|---|---|---|---|---|---|---|---|
| **+N pop-ups** | A floating "+N" on every gain, sized by value; kinds stack in one column, never overlap | M | M | o | M | M | o | M | M | [[Juice and Feel]], [[Economy and Balance]] |
| **Screen confetti** | A burst on big moments: level-up, rebirth, legendary, purchase, a win | M | M | M | M | M | P | M | M | StudKit Motion; respect reduced motion. [[Juice and Feel]] |
| **Pitch ramping / musical combo** | Pickups in quick succession climb a semitone each and reset after a pause | M | M | o | o | o | - | o | P | A combo counter feeding PlaybackSpeed. [[Sound and Music]] |
| **Robux purchase effect** | A special screen effect and sound on every Robux purchase, bigger for OP items | M | M | M | M | M | M | M | M | Paid items get fancier VFX. [[Juice and Feel]] |
| **Thank-you line in the shop** | The shop ends with a short thank-you to supporters | M | M | M | M | M | M | M | M | [[Monetization and Pricing]] |
| **Hit feedback** | Hit markers, damage numbers, a hit sound, a flash on the target | - | M | - | - | M | M | M | - | [[Combat and Enemies]] |
| **Suspicion meter** | Seekers fill a visible "?" then "!" meter over their head before a catch, never an instant catch; faster when close, running or carrying, slower when crouching | - | - | - | - | - | - | - | M | The stealth replacement for hit feedback; one shared detection module tested by bots. [[Stealth and Hide]] |

## Progression
| Feature | How | Sim | Rogue | Obby | Tyc | TD | Shoot | ARPG | Stealth | Notes |
|---|---|---|---|---|---|---|---|---|---|---|
| **Prestige: Rebirth** | Resets the main stat and level, keeps the second currency; the first is easy; a UI button, not a place | M | - | o | M | - | - | - | P | Rogue: the meta shop and account level are the meta. [[Progression Systems]] |
| **Sub upgrades** | Tool tiers, weapons, pets: each its own ladder feeding one multiplier stack | M | M | - | M | M | o | M | M | [[Progression Systems]] |
| **Tech / upgrade tree** | Only if the game has many small upgrades; else ladders. Full screen: a close X beside the header too | o | o | - | o | o | - | P | - | Keep each node one plain effect |
| **Achievements / medals** | Claimed by hand; claimed rows stay; titles shown over the player | P | M | M | P | P | P | P | P | Obby: badges per section. [[Retention and Live-ops]] |
| **Account level** | XP from every session, a badge over the head, rewards every few levels, no stat bonus | o | M | - | - | M | M | M | - | [[Progression Systems]] |
| **Earns offline** | Banked gains while away, capped (e.g. 8 h), shown on return with a x2 Robux option | o | - | - | M | - | - | - | P | Idle and tycoon. [[Tycoon and Idle]] |
| **Big roster** | 15+ weapons and 12+ passives (or units); a run or loadout holds a fixed number; each looks distinct | - | M | - | - | M | M | M | - | A thin roster makes every run the same |
| **Evolutions** | Max weapon + its partner passive + a chest = an evolved weapon; recipes shown | - | M | - | - | o | - | P | - | The build-chasing hook |
| **Unlock goals** | VS-style goals ("reach Lv 7 with X", "survive 10:00") unlock items; a Robux tier skips one; a Collection window | - | M | - | - | o | o | o | - | Never Robux-only |
| **Run length modes** | Short to full runs picked on the start pad, longer pays more, a reward table beside the picker | - | M | - | - | o | o | - | - | When a run passes ~10 min |
| **Checkpoints and stage save** | The stage number saved; respawn at the checkpoint | - | - | M | - | - | - | M | - | [[Obby and Platformer]] |
| **Plot ownership** | One plot per player that builds as they buy, saved and rebuilt on join | - | - | - | M | - | - | - | M | [[Tycoon and Idle]] |
| **Build mode with a grid** | A toggle that tilts the camera top-down over your plot: hotbar, a ghost piece, tap to place, drag to lay lines, big Rotate / Remove / Undo buttons | - | - | - | o | M | - | - | - | M for factory games; the server checks every cell. [[Factory and Automation]] |
| **Item simulation as data** | Moving items (belt items, drops) are data on a fixed server tick; clients draw only what is near, interpolated; no physics parts | o | - | - | o | - | - | - | - | M for factory games; a dropper tycoon with many droppers too. [[Factory and Automation]], [[Performance and Mobile]] |
| **Co-op build permission** | The plot owner lets friends in the server build on their plot; the save stays the owner's | - | - | - | o | - | - | - | - | M for co-op factory games. [[Factory and Automation]] |
| **Steal layer** | Carry items out of a rival's unlocked base: lock timer, slowed glowing carrier, owner alert, one tag returns it, new-player shield, no offline stealing | - | - | - | o | - | - | - | M | Every anti-grief pattern on the genre page; no paid steal tools or lock escapes. [[Stealth and Hide]] |
| **Async base raids** | Players build a defence on their plot; others raid a saved snapshot of it (no live defender), matched by a trophy count; the defender loses nothing and earns trophies on a defence; a revenge raid on join | - | - | - | o | o | - | - | o | M for inverse tower defense. Server-validated layouts and server-only trophy sims; a validator proves a route exists. [[Tower Defense#Inverse tower defense]], [[RailRaid]] |
| **Live route under fire** | The player lays the attackers' path in real time, ahead of a moving nose (snap to the open end), while defences fire; a "Plan first" mode lays it in a short prep and re-routes only at switches | - | - | - | - | o | - | - | - | M for inverse TD built on a train or a conveyor; prototype both modes and let the owner pick by play. [[Tower Defense#Inverse tower defense]] |
| **Tip-off bounty** | Point a seeker NPC at a rival in the open (a cooldown, and the snitch makes noise too); the bounty scales with the victim's streak, so leaders are targets and new players are not | - | - | - | - | - | - | - | M | Night only; shielded players cannot be tipped off. [[Stealth and Hide]] |
| **Stat-gated zone doors** | A "<Stat> Required" door at each zone entry; inside a zone the stages are built for the zone's expected stat, so the gate is the soft wall | o | - | o | - | - | - | - | - | M for speed obby sims. Skip Stage never skips a gate. [[Incremental Simulator#Speed obby simulators]] |
| **Catch walls while learning** | Padded backstops end every long jump in the first zone, so overshooting is safe until the player has cleared a stage; harsh from zone 2 | o | - | o | - | - | - | - | - | Launch and blast-jump obbies; "punishing rules off until the first success". [[GooBlast]] |
| **Expert shortcuts for genre veterans** | Hidden higher, faster lines that only real-game techniques reach (crouch jumps, air strafing); never required, rewarded with a collectible and a title | - | - | o | - | - | o | o | - | Movement-skill games; a homage that never gates phones. [[GooBlast]] |
| **Owner dev skip** | Owner-only hidden menu: jump to the end game with max gear, god mode | o | M | o | o | M | o | M | M | When a run passes ~10 min or has a boss. [[Testing]] |
| **Physics props you grab** | Players move unanchored props with a tool; weight sets how fast a prop follows and how hard it hits; the server checks speed and range; a prop budget for phones | - | - | - | o | o | o | - | o | M for objective shooters ([[Shooter and Combat#Objective shooters (aim isn't the skill)]], [[HaulBrawl]]); network ownership vs Server Authority is unproven by us. [[Security and Exploits]], [[Performance and Mobile]] |
| **Story collectibles** | A collect-all set that tells the game's story in pieces (e.g. messages in bottles), with an album showing found and missing | o | P | P | P | P | - | o | o | Rare free finds, never Robux-only; M when the story is the pitch. [[Progression Systems]] |
| **Collection book** | A book of every find per area, found vs missing, with a one-time set reward | o | o | - | o | o | - | o | o | M for dig-and-sell sims. [[Incremental Simulator#Dig-and-sell simulators]] |
| **Beat the game + meta currency** | A finite 1-2 h playthrough with a real ending; beating it pays a kept currency (Gems) for permanent hub boosts, so each next playthrough is faster; best time and wins counted | o | - | - | o | - | - | - | - | Replaces rebirth when the game has an ending; never sell the ending or a skip to it. [[Incremental Simulator#Beat-the-game climbs]], [[ScrapSpire]] |
| **Physical stations, minimal HUD** | Every shop and upgrade is a walk-up station with an [E] prompt (a terminal opens a tree; floor pads with price signs buy machines); the play HUD is only the currency, what you carry, the goal bar and prompts; the hub keeps a small HUD | o | o | - | o | o | o | o | o | M when the owner wants an immersive game. Reference: a hub + match factory game's terminal and buy-pads. [[ScrapSpire]] |
| **Save slots on the start pad** | The host picks a save file (e.g. 3 slots: New / Continue, each showing its progress) on the match pad | - | o | - | o | - | - | o | - | M for long runs that span sessions. [[Multiplayer and Places]], [[ScrapSpire]] |
| **Printed or bought vehicles to cut travel** | The world spreads resources outward; vehicles bought or printed in the run shorten trips and carry more; a chase camera while driving | o | - | - | o | - | - | M | - | M when gathering spans a large map. [[Camera and Controls]], [[ScrapSpire]] |
| **Machine chain instead of a hand verb** | Raw loot goes into a hopper, a machine processes it over time, the player carries the output (1 at first), and upgrades add machines, belts and cranes until automation carries it | o | - | - | o | - | - | - | - | The owner's "dump scrap in a container and the machine slowly makes cubes" ([[ScrapSpire]]); [[Factory and Automation]] |

## HUD
| Feature | How | Sim | Rogue | Obby | Tyc | TD | Shoot | ARPG | Stealth | Notes |
|---|---|---|---|---|---|---|---|---|---|---|
| **Run loadout bar** | Every weapon and passive slot with levels | - | M | - | - | M | M | M | - | [[UI and HUD Rules]] |
| **Minimap** | Player facing, home, other players; tap to enlarge | o | M | - | - | - | o | M | P | Large roaming maps only, not the hub |
| **Death / result screen** | Stats, plus Spectate, Back to Hub and a paid Revive | - | M | - | - | M | M | M | M | [[UI and HUD Rules]] |
| **TP buttons at the top** | Teleport to key places (Race, Plot, Shop) | o | - | o | o | - | - | o | M | When walking somewhere takes over ~10 s. [[World and Level Layout]] |
| **Phase clock** | One server-wide day/night or round clock from server time, a shared countdown on the HUD | - | - | o | o | - | o | o | M | Never sell the clock. [[Stealth and Hide]] |
| **Zone score at the whistle** | The score is what sits in a zone when the clock ends, shown live per team; for objective modes | - | - | - | o | o | o | - | - | M for objective shooters, so a miss still scores. [[Shooter and Combat#Objective shooters (aim isn't the skill)]], [[HaulBrawl]] |
| **Journey progress bar** | Distance and run games: a strip at the top while a run is on, showing you, your best, the next landmark and the goal | o | - | o | - | - | - | - | - | M for distance runs (sail, fly, launch); Sim is o because plain zone games have no run. [[Incremental Simulator#Distance runs]] |
| **Depth bar** | A vertical bar on the HUD showing you, your best depth, the next layer and the bottom | o | - | - | - | - | - | - | - | M for dig-and-sell sims; the vertical variant of the journey progress bar. [[Incremental Simulator#Dig-and-sell simulators]] |

## Monetization
| Feature | How | Sim | Rogue | Obby | Tyc | TD | Shoot | ARPG | Stealth | Notes |
|---|---|---|---|---|---|---|---|---|---|---|
| **Stat ladder passes** | Cheap x2 of the main stat or currency, then x4, x8...; each needs the previous; cheaper per unit as it grows | M | M | - | M | o | - | o | M | Shoot: never sell power. [[Monetization by Genre]] |
| **Top-up on insufficient funds** | A darkened buy offers the cheapest pack that covers the gap | M | M | o | M | M | o | M | M | Needs a currency-pack economy. [[Monetization and Pricing]] |
| **Pay to speed up time** | Skip a wait (hatch, craft, cooldown) for Robux, priced by time left | o | - | - | o | o | - | - | - | Only where waits exist; never sell a wait you made on purpose (owner-requested exception: the restock refill in build-a-track tycoons, [[BuildMarbleRun]]) |
| **Limited-stock shop with restock timer** | Per-player stock rolled per UTC window, a shared countdown; a paid refill restores the shown set only, never a paid new random draw | o | - | - | M | o | - | o | M | M for build-a-track tycoons; one shared stock rule on server and UI. [[Tycoon and Idle]] |
| **Sell shop** | Sell owned items for part of their price (e.g. 50%), so old items fund better ones | o | - | - | M | o | - | o | M | M for build-a-track tycoons, where a piece limit fills. [[Tycoon and Idle]] |
| **Skip Stage** | A cheap repeatable product that adds one stage | - | - | M | - | - | - | - | - | [[Obby and Platformer]] |
| **Revive / continue** | A paid revive on the death screen, rising price per use, a countdown | - | M | - | - | o | - | o | M | [[Roguelite Survivors]] |
| **Streak with a streak save** | A consecutive-success count multiplying the main currency in 0.5 steps; a paid save on the fail screen, priced like a revive ladder behind one free daily use | - | o | o | - | - | - | - | M | Needs a required action each round so AFK cannot farm it. [[Stealth and Hide]], [[Monetization and Pricing]] |
| **Cosmetics** | Skins, trails, effects, emotes | P | P | M | P | M | M | M | P | The main income where power can't be sold |
| **Season / battle pass** | A goal ladder per season, free and paid tracks | - | P | - | - | P | P | P | P | [[Retention and Live-ops]] |
| **Timed challenge with star thresholds** | Same kit and map for everyone, a fixed clock, a score by steady output; 1-3 stars against fixed thresholds so it works solo; live matches add placement bonuses | - | o | o | o | o | - | - | - | M for factory games with a competition mode. [[Factory and Automation#Timed challenge variant]] |
| **Seasons** | 2-4 week UTC windows that reset a ladder, rotate challenges and carry the season pass; permanent progress never wipes | - | P | - | o | P | P | P | P | M when competition is the hook. [[Retention and Live-ops]] |
| **Pity** | Every Nth roll without a Legendary is a Legendary | M | o | - | - | o | o | o | - | If there are random rolls; paid random items show odds ([[Policy and Safety]]) |
| **Limited supply OP item** | A global stock that rotates every few days, with rainbow text | P | - | - | P | P | - | - | P | Rainbow text. [[Retention and Live-ops]] |
| **Starter pack** | A one-time bundle whose stated value is the true sum, for a limited time | P | M | o | P | P | P | P | M | [[Monetization and Pricing]] |

## Retention
| Feature | How | Sim | Rogue | Obby | Tyc | TD | Shoot | ARPG | Stealth | Notes |
|---|---|---|---|---|---|---|---|---|---|---|
| **Free spin every 30 min** | A wheel with odds shown; extra spins for Robux; Spin waits for Collect; crate prizes stored | M | o | P | o | o | - | o | M | No casino words ([[Content Rating]]). [[Retention and Live-ops]] |
| **Free x2 boost after 10 min** | After 10 min in a session, a free x2 of the main stat for 10-15 min; teaches the paid boost | M | o | - | M | o | - | o | M | [[Onboarding and First Minute]] |
| **Daily reward** | A 7-day calendar, day 7 a great reward; opens itself for returning players; Skip Day / Unlock All for Robux | M | M | P | M | M | P | M | M | [[Retention and Live-ops]] |
| **Playtime gifts** | 7 gifts over the first hour of play each UTC day, a HUD button with a countdown | P | P | P | P | P | o | P | M | [[Retention and Live-ops]] |
| **Daily / weekly quests** | 3 daily + 4 weekly goals from lifetime counters, paying scaled rewards | P | P | - | P | M | M | M | M | [[Retention and Live-ops]] |
| **AFK-area minigames** | Small 2D games (runner, flyer, catcher) with bests and a Top 10, shown only where players park to train | P | - | - | o | - | - | - | - | [[Retention and Live-ops]] |
| **Events** | Themed 2-week events with a hub build, a currency, a crate and a multiplier; scheduled weeks ahead | P | P | P | P | P | P | P | P | [[Retention and Live-ops]] |

## How to use it
- `/plan-roblox` copies the rows into the plan with this game's genre column as the starting
  value, then sets each to MVP / post-launch / N/A with a reason.
- **Keep the MVP / post-MVP list as a standing file** in the game repo (the owner re-reads it to
  answer "what's left?"), and state the milestone count in the plan up front.
- A game that mixes genres takes the union of the columns and drops the rows that fight the core
  loop (a stat friend boost in a PVP game).
- New finds go here: add a row when the owner or a playtest spots a common feature, and fill
  every genre column.
- Each game's own status against this list lives in its case study ([[DigPower]],
  [[HarvestHex]]).
