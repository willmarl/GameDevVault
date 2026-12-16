---
tags: [genre, simulator]
---
# Incremental Simulator

The "+1" simulator: every hit, step or swing adds to a number that only grows, and the number
opens the next zone. The player pushes as far as the number allows, cashes in, buys a
multiplier, and resets for a permanent bonus. Typical references: a hill-climb runner
(+1 Speed per step, AFK treadmills), a scythe harvester (+1 per crop hit, an extra scythe every
few levels), a digging simulator (+1 Strength per bucket hit).

Pick this genre when the fun is watching a number climb and the world opens up as it does.
Compare with the others in [[Genre Index]]; the per-genre feature defaults are in
[[Genre Feature Checklist]].

## The loop
1. **The verb gives the main stat.** Every hit or step adds to it. Gain comes from the action
   (a hit, a footstep), never from a per-second timer: that is what makes an AFK area possible
   and makes gain feel physical.
2. **The track** has zones of rising HP. The player pushes as far as the stat allows.
3. **Win pads** at the end of each zone pay the second currency (wins). Stepping on one pays and
   sends the player back. Zones respawn only when the player claims a pad.
4. **Spend wins** on the next tool or vehicle tier (a multiplier), pets (multipliers), trails.
5. **Rebirth** resets the stat for a permanent multiplier (below).
6. **AFK area:** the player trains while idle at a fraction of active gain. Robux nodes there are
   a classic sale.
7. **Worlds:** World 2 continues the HP curve with its own hub and a stronger tier ladder.

> Example (DigPower): a digging excavator. Strength from bucket hits, wins from pads at
> 1, 3, 7, 15, 30, 50, 75, 100, 150, 250, 400, then World 2. See [[DigPower]].

## What makes it fun
- **Something moves in the first second and a "+1" pops.** A new reward every ~2 s early on.
- **The animated verb is the toy.** Polish the swing or the stride before adding systems.
- **Damage lands when the tool hits,** not on a timer. Extra tools (arms, scythes) land in an
  offset wave. Divide gain per hit by the square root of the tool count, so 7 tools add ~2.6x,
  not 7x.
- **Attack rate never drops as power grows.** A new tool or upgrade must not lower the hits per
  second or the rhythm of the hit sound: the late game should sound like a machine gun, not
  slow down.
- **HP, not "weight".** HP says a determined player can always chip through; weight reads as a
  hard gate.
- **Name the main stat so it sounds like it only grows.** "Power" or "Energy" sounds like a
  resource that drains; use Strength, Speed, XP.
- **Keep systems one plain effect each.** The audience is young. A tech tree can work (a hex map
  with one niche per direction was a hit) if each node is one plain effect, everything is buyable
  eventually and there is no respec. Otherwise use ladders.
- **Kids don't min-max.** Reward tables can be simple and a little arbitrary; spend the effort
  on feel, not on an optimal-path puzzle.
- **Remove an upgrade that isn't satisfying.** One main upgrade (the tool or vehicle) reads
  better than several weak ones.
  > Example (DigPower): an "Arm Length" upgrade filled the screen and wasn't fun; it was cut.

## Progression ladders
General ladder, prestige and level rules are in [[Progression Systems]]. For this genre:

**Tool or vehicle tiers**
- Physical purchase pads in the hub, each with a spinning display model that uses the same
  sub-models as the equipped version (no old primitive part on a display).
- Bought **in order.** Pad colours per player: red = locked, yellow = the next you can buy,
  blue = owned, green or teal = equipped.
- Buying is instant (no dwell or debounce): a rich player rolls across the row and buys them all.
- An **Equip Best** pad in front, so nobody steps on a lower tier by accident. Equip by walking
  onto a pad; no HUD equip button.
- World 2 has its own row with stronger tiers; its first tier doesn't need all of World 1's.
- Robux or exclusive tiers (a day-7 reward, a limited one) are re-equipped from an inventory tab,
  without a new HUD button.

**Rebirth**
- A HUD button that opens a Before -> After window, never a place in the world.
- Resets the main stat and the level; **keeps wins,** tiers, pets and the current world (the
  player lands in that world's hub).
- The first rebirth is cheap so everyone learns it in minutes (about 10 wins, from a level cap
  of 10). The second costs much more (DigPower: ~300 wins), then a formula, rounded
  ([[Economy and Balance]]).
- **Smooth steps** (the general rule is in [[Economy and Balance]]): keep each rung within a few
  times the one before, and cut slow early rungs after live play.
  > Example (DigPower): the third rebirth jumped from 150 to 1,900 wins (12.7x) and felt jarring.
- A level cap per rebirth (10, then higher): rebirth is how the cap rises.
- Sell a Skip Rebirth for Robux (this genre only; tycoons should not, see [[Tycoon and Idle]]).
- Guide the first rebirth on screen ([[Onboarding and First Minute]]): players don't find it.

**Levels and extra tools**
- Levels from hits; an extra tool at set levels, capped (DigPower: up to 7 arms).
- Derive the level thresholds from the pacing targets, never pick them by hand.

**Multipliers**
- Steps of **0.5** (x1.5, x2, x2.5) or doubling (x2, x4, x8). "x1.1" doesn't feel worth
  buying; tune the economy around the steps, not the other way round.
- In a pass ladder only the highest pass counts (x64 means x64, not x2·x4·...·x64). Say so in
  the shop.
- **Show an all-time stat** (the sum across rebirths) on the HUD and the board, so a reset never
  feels like lost progress.

**Worlds**
- A portal opens a Worlds window (room for World 3).
- World 2 continues the HP curve and pays more per minute. Going back to World 1 is allowed as an
  overpowered "victory lap", but World 1 must never out-earn World 2 per minute.
- **Wins per minute rise with every zone tier** (the general rule, "the reward rate rises with
  the tier", is in [[Economy and Balance]]). Check it with the pacing bot.
  > Example (DigPower): the ruby zone paid more wins per minute than the golden one above it.

## Pacing targets
The method (pacing bots, naive bot, seeds, parity) is in [[Economy and Balance]]. These targets
worked for this genre (genre rules of thumb, from FlyHigher's `docs/research.md`, confirmed on
DigPower):

| Target | Window |
|---|---|
| First wins | <= 15 s (the first zone is tiny) |
| First tool upgrade | 30 s - 2 min |
| First rebirth (an easy one) | 2 - 5 min |
| The first *kept* power spike (after the easy rebirth) | 4 - 9 min (players average ~7 min a session) |
| Second rebirth | 25 - 45 min |
| A new zone | every 1-2 sessions (30 min each) |
| World 2 unlock | 4 - 6 h active |
| Whole tech tree | >= 12 h |
| AFK area vs active | 50 - 70% of active stat per second |
| World 1 vs World 2 per minute | World 1 never out-earns World 2 |

- Keep zone data in one reference table: tier, HP, strip width, wins. Every zone is narrow enough
  that a new player crosses the first in seconds.
- **The AFK area must feel worth it.** If parked gain falls short of 50%, let one AFK hit count
  as several.
- **Levers:** rebirth base cost, zone HP and widths, pad wins, tier multipliers, the square-root
  tool exponent, the level cap per rebirth. Change one, rerun the bot, read the table.
- Mark milestones *after* the easy rebirth: a spike that the rebirth takes away is not the one
  players keep ([[Design and Balance Lessons]]).

> Example (DigPower): the full pacing numbers and the 50-item store are in
> [[DigPower - Catalogue and Pacing]].

## Distance runs
When the "zone" is distance on a forward run (sail, fly, launch), the HP zones become **walls
along the run**: the player advances until the next wall is bigger than their stat, the run ends,
and the next run goes a little further because the stat grew on the way.
- **A run-result card right where the run ends,** not a separate menu: the rewards counted up, a
  "new best" line, the gap to what beat you ("wall 50: you're at 41", shrinking run by run), the
  next buy in one tap, and an auto-restart countdown (about 3 s) so one tap, or none, starts the
  next run. Players often leave right after a run ends, so this moment gets the most polish and
  the most analytics ([[Analytics and Data]]).
- **Targets** (add them to the pacing table and assert them in the bot): run length 8-20 s
  fresh, 20-40 s mid, at most 60 s late; **time from run end to the next run <= 6 s**; the card
  offers a buy on most early run ends; each run beats the last on most of the first 20.
- **A speed or start boost** (a rocket start through ground already cleared) keeps runs short
  as the best distance moves out; without one, run length grows with the frontier.
- A **journey progress bar** during the run (see [[Genre Feature Checklist]]) shows your best,
  the next landmark and the goal.
- A chase camera is fine during a run if the lanes are forward-only; state it in the plan
  ([[Camera and Controls]]) and free the camera again at the run end.

> Example (SailHome): waves are the walls and a toy duck is the vehicle; a Firework junk part is
> the start boost and the wash-up card is the run-result card. See [[SailHome]].

## Speed obby simulators
*Researched from one reference (a screen recording of a speed-simulator obby), not yet shipped.*
Half obby, half incremental: the player drives or runs a course, and the stat decides how far
they get. Plan it with [[Obby and Platformer]] (stage numbers, checkpoints, kill bricks) next to
this page.
- **A course of numbered stages** (the reference has 10) with a stage bar on screen. Each stage
  opens with a banner showing a **recommended level** and a **Speed Required** gate.
- **Speed pickups along the path** add to the stat, and the stat also climbs over time. The
  stat is the number that only grows.
- **A capped real speed versus the stat.** The stat can reach millions while the character's real
  speed follows a capped curve, so the course stays playable. Some jumps need a minimum real
  speed.
- **A custom speed cap setting** (a slider) lets the player slow down for the tricky parts.
- **Wins are paid at a stage's end,** and the Speed Required gate is the soft wall: when the stat
  is too low, the player loops the stages they can do (training laps).
- **Skip Stage and Wins pads** are the obby-standard products. Skip Stage must skip obstacles,
  never a Speed Required gate, or it cheapens the stat ladder.
- **Infinite revives:** a fall costs nothing, with a free instant respawn at the checkpoint.
- **Rebirth, trails and auras** are the meta (a permanent multiplier plus cosmetics), plus a
  friend boost.
- **A timed race event** with other players on one course is a natural live-ops beat.
- **Obstacle kinds seen:** spike rows, a loop, narrow walkways over water, a maze, swinging
  hammers, gaps to jump and a laser line over lava.
- Borrow the mechanics only; the reference uses another company's character, so keep the
  theme, cast and art original ([[Design Process]]).

> Example (SailHome): the third design is a toy boat on a beach waterway, with stages gated by
> Speed Required, boats whose tricks open shortcut lanes, and free respawns. The first design (a
> wave-smashing run with one steering axis) failed at Gate A. See [[SailHome]].

- **A paid revive instead of free respawns** is the other common shape. A fall sends you to the
  stage start, and an 8 s "Revive here" prompt is offered (free once, then an escalating price
  that resets on a stage clear). This works when stages are short (15-60 s) and **every action on
  the way back still pays the stat**, so the replay doubles as training.
  The prompt is a small panel hanging top-centre (title, a shrinking timer bar, a Robux price
  button and "No"), not a centred modal: the player still sees the course.
- **Launch obbies (blast or slingshot jumps)** need the real launch on a capped curve of the stat,
  with landings sized for the expected loadout ±1. A geometry check proves every jump is
  clearable and never needs one exact count.
- **Pay the stat per unit of the verb, not per action,** when actions are slow. A launch every
  5-10 s paying +1 crawls next to "+1 per step"; +1 per stud of height gained climbs as fast and
  makes the big launch the big payout. Measure it on the server and cap it by the physics, and
  pay nothing under a small threshold so tiny repeated actions never farm.

> Example (GooBlast): sticky-bomb jumping with TF2-style movement. +1 Blast per stud of height a
> launch gains (owner, 2026-12-10), Wins from a pad at every stage end, +1 sticky
> per rebirth, fall = stage start + paid revive, catch walls only in zone 1, and TF2 techs as
> optional Expert shortcuts. See [[GooBlast]].

## Dig-and-sell simulators
*Researched from teardowns of popular dig and mining sims (2026-12-02), not yet shipped.*
Dig blocks, fill a bag, sell, buy a better tool. Depth is the frontier, and the best depth is the
number that only grows.
- **The loop:** the player digs blocks whose HP rises with depth. A bag fills, a trip up sells
  the load, and the coins buy the next tool or bag. Show the best depth on the HUD and the board.
- **Tool tiers change the dig shape,** not just the speed: 1 block, wider, a column, 3x3. Each
  tier plays differently ([[Progression Systems]]).
- **Cost steps of about 2-3x per tier,** as in the genre's top games.
- **The trip back must be cheap.** A free surface lift and a "back down" button, with at most
  6 s of overhead (assert it in the bot). **Sell Anywhere** is the genre's standard pass.
- **Eggs come from two places:** found while digging (a rare egg block, one guaranteed early)
  and bought with coins at nests. Never sell eggs for Robux.
- **Pets that change how you dig** (a power per species: show hidden finds, carry a load to the
  shop, break a wider area) beat pure multipliers. One plain power each.
- **A collection book of finds** (see [[Genre Feature Checklist]]): found and missing per area,
  and a one-time reward for a full set.
- **The sell moment gets a result card,** like the run card in
  [[Incremental Simulator#Distance runs]]: coins counting up, "NEW!" on first finds, and the
  next buy in one tap.
- **Give each player their own dig site** in a shared world, so veterans cannot strip the
  shallow layers and nobody takes your finds. Rebirth refills it.
- **Only blocks touching air exist as parts** (the exposed shell). Hold the rest as data (a seed
  and the set of dug cells) and roll block contents from a hash of the seed and position, so the
  client and server agree. Check the part count per site on phones ([[Performance and Mobile]]).
- **Rebirth keeps tools and resets coins and the pit.** Resetting tools makes every cycle re-buy
  the whole ladder and the late game stalls.
- **Never let a player run out of rock they can dig.** A small site holds only so much value, and
  a bot that empties every layer its tool can dig stalls for hours. Backfill dug-out areas, or
  keep the next rebirth reachable from what the pit can still pay. Check it with a long bot run.
- **Pace by tool purchases, not the first touch of a layer.** Players reach the next layer about
  one tier early, digging slowly into it with the old tool.
- **Make the last tool open the next world** (it cracks the bottom layer) as a clear final goal.

- **Port a tuned prototype's rules 1:1 and prove it with a parity check.** The prototype exports a fixture (block hash, cell contents, costs) and a check in the game's test runner recomputes it, so the game plays the balance the sim tuned. Map the 2D prototype's lanes to the 3D site's extra axis to keep the fossil/ore supply equal.

> Example (DinoDig): backfill a lift stop whose rock is mostly dug with fresh rock; the last
> shovel (Mega Scoop) cracks the 350 m bedrock and opens the Lost Valley.

> Example (DinoDig): fossils are the finds, a museum counter is the shop, and dinos with powers
> (Sniff, Carry, Smash) dig beside you. See [[DinoDig]].

## Clean-to-100% simulators
*Researched from guides and public stats of the cleaning sims that trended in 2026 (2026-12-14), not
yet shipped. Mechanics come from third-party guides; details marked "one source" are thin.*
A finite space full of visible mess. The player clears it to 100%, and the percentage is the number
that only grows. One reference had 60M visits, 17-minute sessions and a top-100 earning rank within a
month of release.
- **The loop:** pick up the mess into a bag, sell at a nearby basket, buy an upgrade, clear the room.
  Rooms sit inside a map (bedroom, corridor, upstairs, garage, backyard), and later rooms pay more.
- **Four cheap upgrade tracks plus a tool ladder:** bag size, collection power, walk speed and reach,
  each with many levels, beside a tool ladder that runs from a hand tool at a few coins to vacuums at
  a million. Every sell trip buys something.
- **A fresh economy per map:** tools, bag and cash reset on a new map, and helpers carry over (one
  source). Each map is its own 30-40 minute incremental, so the fast early growth repeats and a map
  can be tuned and added alone. One reference shipped ten maps in 24 days.
- **No rebirth and no idle earning.** Automation is light: companions that help collect, and paid
  Auto-Sell or a robot. Nothing clears a room for the player.
- **Side goals per map:** a few hidden lost items, rare variants of the mess, badges, a speedrun mode.
- **Small servers** (6 players), with a friend making a map up to twice as fast.
- **What it sells:** a short pass list (Auto-Sell, a bigger bag, a small VIP bonus) and many products
  in three durations (5 minutes, this map, forever), plus "next tool" and "clean this room" skips.

**Why it hooks**
- The room itself changes, not only a number: the mess is visible and so is the cleared floor.
- A finite percentage pulls the player to finish.
- Power grows enormously inside one sitting (one item by hand, then hundreds a second).
- Nothing can go wrong, and a new map replays the best part.

**Known weaknesses of the trend**
- Week-one retention is weak, and players can think the game ended after the first level: signpost
  the next map early.
- A room of about 200 identical items feels repetitive: vary the items or the tool.

**Rules for a new game of this kind**
- **Visible mess is the hook. A theme that hides the work fights the formula.** If the things to
  collect are buried, underwater or otherwise out of sight, the room no longer changes as the player
  works, and visible progress has to be faked back in.
- **A new theme on the same skeleton is a clone.** Name what the game does better than the reference
  before planning ([[Design Process#Before the plan: the cheap checks]]).
- **Check the theme's pull with live numbers.** Detector and treasure games drew large launch visits
  and then emptied (one had 131M visits and about 150 playing), while cleaning games held five-figure
  player counts at the same time.

> Example (a metal-detector pitch, 2026-12-14): planned as search-and-clear on this skeleton (pond,
> lake, sea, ocean; a lost USB stick as the story), then parked by the owner before any build: it read
> as a clone without a named improvement, and buried treasure hid the progress.

## Beat-the-game climbs
(planned, not shipped) An incremental with an ending. One playthrough is a finite climb to a goal
(a tower's top floor, a last machine) of about **1-2 h** on a fresh save. Beating it ends the
playthrough with a payoff, a time and a **kept meta currency** (Gems). Gems buy permanent boosts
in the hub (walk speed, strength, carry, starting workers), so every next climb is faster. The
meta currency takes the place of rebirth; the reset is the story.
- **Targets:**
  - first climb 60-120 min (median about 90);
  - the second at most 70% of the first;
  - a maxed-Gem climb in 15-20 min, after about 12-15 climbs.
  - Run the pacing bot over climbs 1 to 15, not just one.
- **Hands first, then automation:** the player does each verb by hand before a worker takes it
  over, one job at a time. Bots alone earn 50-70% of active play.
- **Section rewards every few floors** (a new resource tier, a new worker), so the middle of a
  1-2 h climb never drags; the bot prints the gap between buys per section.
- **Never sell the ending** or a skip to it. Sell the economy speed (stat ladder, a x2 meta
  currency), worker slots and an anchor worker tier.
- **An ending worth replaying:** a short cutscene (the one camera take-over, unskippable the first
  time only), then the hub. Leave story hints that change per climb (collectibles, marks on a
  wall) so the replay feels like a loop, not a wipe of progress.
- Leaderboards: wins (endings reached) and a lifetime height or count; a fastest-time board only
  if paid boosts are excluded from it.

> Example (ScrapSpire, planned 2026-12-15): build a 100-floor Spire from crunched junk, print
> bots that take over each job, then print the Colossus at the top. It wipes the world, an implied
> betrayal, and you wake in the Bunker with Gems. See [[ScrapSpire]].

## Hub and track layout
General hub rules are in [[World and Level Layout]]. For this genre:
- **Compact hub:** every station 2-5 s of travel from spawn (measure it with a script).
- **A compass template** that worked: the goal (track or mine) north, upgrades west, the AFK area
  east, misc (pets, spin wheel, free-rewards chest, leaderboards) south, the event plaza in the
  middle. Leave empty plots for later features.
- **The AFK area is always there,** not a first-session extra.
- **The AFK area fits the game's theme.** It is the game's own verb in a safe place (a sifting
  sandbox for a dig game, a practice field for a harvest game), not a generic AFK pit that
  could belong to any game.
- **The AFK area is spots you stand in, and that's all.** Step into a spot and the gain runs by
  itself, with the character playing the game's verb in a loop (a swing, puffs, "+N" pops), so a
  parked player never stands there doing nothing. Each spot floats its name, multiplier and unlock.
  Tiers get visibly fancier, and the Robux tiers glow most, the top one a showpiece (DigPower's
  Practice Pit effects). No separate practice toy or arcade prop in the area.
  > Example (DinoDig): the owner turned down the first Sifting Sandbox (screens, a practice dig bed,
  > an arcade cabinet) as not making sense: "just stand in it and it auto digs (have digging
  > animation so im not just awkwardly standing), each sandbox tier is fancier". Rebuilt as six Dig
  > Sandboxes in M8 ([[DinoDig]]).
- **Mini games wear the game's own theme.** Reused mini games keep their gameplay (physics,
  scoring, caps, server checks, save keys) but get the game's look: the player or vehicle, the
  hazards, the pickups, the backdrop, the names and the card art. A drone and drills from a
  mining game look wrong in a dinosaur game. StudStart keeps all of that in one data module per
  game (`minigames/shared/MinigameSkin.luau`), and its doctor warns while a game still uses the
  default skin.
  > Example (DinoDig): the owner: the mini games "were tailored to Strength Excavator game ...
  > theme, can you make the mini games theme dino related. like instead of drone that flying
  > dinosaur ... make the mini game play the same just reskin it." Reskinned in M9 ([[DinoDig]]).
- **Mini games open from a button that appears only inside that area,** never on the main HUD.
  A HUD button for something you can only do in one place is clutter everywhere else.
  > Example (DinoDig): the owner: the AFK area wasn't fitting the theme; a sifting or sandbox
  > area to practise digging would, with the mini games only a button that shows inside it.
  > Built as the Sifting Sandbox ([[DinoDig]]).
- **Track zones as strips with consistent buffers:** [6 empty, 4 win pad, 6 empty] floor squares,
  the same at every tier, with room for two vehicles side by side.
- Floating zone labels (name + HP) ahead of the player, never clipped by the ceiling.
- A tall-walled shaft with a roof seen only from the hub keeps a free camera working.
- Later worlds copy the World 1 hub with stronger tiers. A spiral pit needs barriers so nobody
  drops into deeper zones.
- **Every premium display model has a Robux prompt** (or a stated reason it has none), and every
  paid node's prompt is big enough to trigger.
- A limited or premium lot goes in front of the main activity; move the world to make room
  rather than putting it in a bad spot.

## HUD and UI
General rules: [[UI and HUD Rules]]. For this genre:
- Left HUD: aim for 4 buttons, a 2x6 grid at most, short labels ("Medals", not "Achievements").
- Rebirth is a side HUD button.
- "+N" pop-ups on every gain, sized by value; AFK pop-ups confined to a small area mid-screen
  ([[Juice and Feel]]).
- A friend-boost icon bottom right shows the bonus.

## Camera and controls
A free 3D camera, no lock (the per-genre table is in [[Camera and Controls]]). For a vehicle or turret tool, the tool acts
where the vehicle faces (no manual aiming) and a plain-named toggle ("Face Forward") in Settings
locks it for one-handed play.
> Example (DigPower): the turret follows the camera and WASD only drives the treads.

## Social and live-ops
- Friend boost: +10% of the main stat per friend in the server, up to 5 (the tooltip names the
  stat).
- Leaderboards: three all-time boards with one naming scheme: **Top Spenders, Top Wins,
  Top <main stat>** (or Time Played). Technique in [[Leaderboards]].
- Spin wheel, daily calendar (day 7 = an exclusive tier), crates with pity, limited OP stock,
  events in the hub middle: [[Retention and Live-ops]].

## Monetization
Rules and pricing psychology: [[Monetization and Pricing]], [[Monetization by Genre]]. The
pattern for this genre:

| Kind | Pattern |
|---|---|
| Stat ladder passes | Cheap x2 of the main stat, then x4, x8, x16... each needing the previous, cheaper per unit as it grows (DigPower: R$ 4 -> 9 -> 17 -> 39 -> 79 -> 149) |
| Other passes | x2 wins on pads, pet slots, AFK nodes up to an anchor (R$ 699-799) |
| Boosts (15 min) | x2 stat, x2 wins, x2 luck, a short "break anything" power |
| Packs | Every currency (wins, XP, ore) in 3 sizes, scaled to progress |
| Spins and crates | Odds shown, pity, policy-gated ([[Policy and Safety]]) |
| Other | Skip Rebirth, trails with a multiplier, limited stock, a gift product per pass |

Every darkened buy offers the top-up ([[Monetization and Pricing]]).

## Server, store page and trailer
- **Server size: small, about 12** (the default 50 is too many for a shared hub and track).
- **Store genre:** Simulation -> Incremental Simulator ([[Game Details Form]]).
- **Title:** "+1" first with an update tag: `[TAG] +1 <Stat> <Thing>` (the emoji tag format is in
  [[Store Page and Art]]).
- **Thumbnails:** one huge subject, floating "+1"s, a before -> after split with a rainbow number.
- **Trailer:** the hook mid-action with "+1" on screen in the first second; about 15 shots of
  2 s ([[Trailer]]).

## Build order
1. Graybox the verb and the track; the "+1" pops ([[Juice and Feel]]).
2. Win pads, the tier pads, rebirth, levels and extra tools.
3. The pacing bot and the naive bot against the target table.
4. The hub (compass layout, AFK area), saves, leaderboards.
5. Store, top-up, live-ops (daily, spin, crates), onboarding.
6. Sound, art, store page, trailer ([[Launch Checklist]]).

## Risks
- The first rebirth goes unfound (DigPower: 9% did it): guide it, and read the live funnel.
- The scripted bot hides stalls a real player hits: run the naive bot too.
- Repetition: "do kids enjoy hitting the same thing?" Test on an alt like a new player.

Case study: [[DigPower]].
