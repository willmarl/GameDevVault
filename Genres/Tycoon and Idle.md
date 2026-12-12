---
tags: [genre, tycoon]
---
# Tycoon and Idle

A tycoon gives each player a plot that builds itself as they buy it: droppers make product,
conveyors carry it, a collector turns it into cash, and cash buys the next button. Idle games
are the same economy with less walking: income keeps coming while the player waits or is away.

We haven't shipped one yet. Claims marked (research) come from creator guides, DevForum threads
and the top games; treat them as starting values to test.

Compare with the others in [[Genre Index]]; per-genre feature defaults are in
[[Genre Feature Checklist]].

## Subgenres
| Kind | What it is |
|---|---|
| **Classic dropper tycoon** | Droppers, conveyors, a collector, a row of buy buttons per plot |
| **Themed business tycoon** | Customers or shoppers instead of parts (a mall, a restaurant, a pizza place); upgrades raise traffic and price |
| **Base or war tycoon** | The plot builds defences and weapons; players raid each other |
| **Idle / clicker** | No plot walking: a panel of generators, offline earnings, prestige |
| **Build-a-track tycoon** | "Build a ___": each player builds a track or run from bought pieces that earn per second; a vehicle or marble passing collects each piece's bank; a limited-stock piece shop with a restock timer and mutations |

Store genre: Simulation -> Tycoon, or Simulation -> Idle ([[Game Details Form]]).

## The loop
1. **Claim a plot** on join (or be given one).
2. **Collect cash** from the collector (or automatically).
3. **Buy the next button:** a dropper, a faster belt, an upgrader, a wall, a floor.
4. **Income rises,** the next buttons appear, the building grows.
5. **Rebirth** when the plot is complete: the plot resets for a permanent income multiplier.
6. Repeat with bigger droppers and a bigger building.

## Design rules
- **Each next purchase takes about a couple of minutes** of current income (research). Faster
  feels trivial; slower feels stuck.
- **25-40 purchasable items over 3-4 tiers** for a first plot, giving **30-60 min to the first
  rebirth** (research: "the hook"). This is slower than an incremental simulator's 2-5 min first
  rebirth: a tycoon's first plot is itself the reward.
- **A branching upgrade tree,** not one straight row (research): let the player pick what to buy
  next (more droppers, faster belts, upgraders, decoration).
- **The building is the progress bar.** Every buy should visibly add something on the plot.
- **Start small, expand outward** (research): the first buttons sit by the spawn pad; later ones
  lead the player round the plot and up floors.
- **A distinct hook** (research): there are close to a million tycoons on Roblox. The theme and
  one twist (a raid, a customer sim, a vehicle) decide whether anyone stays.
- Income per second = drop value / drop interval; show it on the HUD so upgrades read as numbers.
- Round costs and the number formats: [[Economy and Balance]].

## Build-a-track tycoons
(research / in progress) The player's "plot" is a track built from pieces, and a runner (a
vehicle, a marble) passing over the track is what collects the money.
- **Snap to the open end** rather than free grid placement: no aiming, so it works on phones,
  and the track always connects, so every piece pays.
- **The first minute:** spawn in front of the piece shop with about 100 Cash and no pieces;
  arrows (and a pulse on the top button) to the shop, buy the first piece, then to My Plot,
  place the start piece, place the bought piece, see the first pop. The build camera never
  moves ([[Onboarding and First Minute]]).
- **The player places the start piece** (the dispenser, spawn or start line) anywhere on their
  plot as the first thing they do, and can move it with the run attached: a pre-placed start
  makes the intro feel like someone else's track.
- **Build mode never touches the camera:** the normal third-person camera stays and the
  character keeps walking; the ghost sits on the open end. Actions in a bottom-centre bar
  (Rotate R, Place C, Delete, Exit), the owned pieces as a card list on the right, a "Go to
  end" button for long runs, and a floating bank/rate tag over every placed piece.
- **Delete removes the last piece:** the run only grows from its end, so it is a stack; one
  Delete button (no confirm) takes the newest piece back. Clicking placed pieces does nothing.
- **Build is not a side-menu button:** a big Build button appears at the bottom centre only while
  the player stands on their own plot, and walking off the plot (a few studs of margin) ends
  build mode by itself.
- **Start on the ground; height is earned.** The run starts at floor level; pieces that drop (or
  whose toy falls, like a bowling ball onto a lever) need a minimum height, and lift pieces
  (elevator, screw lift, slingshot) gain it. The shop always stocks a lift so nobody is stuck.
- **Shops are stalls in the world, not side buttons, one stall per shop:** a market row in the
  plaza with a separate stall for each job (Sell, the piece shop, the runner/crate shop, the
  booster shop), each with a big coloured title and a real Roblox avatar as its shopkeeper
  (`Players:CreateHumanoidModelFromDescription` with Roblox-made catalog items, idle animation,
  name tag), never a figure built from blocks. Leaderboards stand between the stalls. The left
  "Shop" button is Robux only. Top-centre teleport buttons (your plot, the shops) keep the walk
  short.
- **Shop windows are scrolling lists with a side panel:** one full-width row per item (picture,
  name, rarity, "Stock: N", a Robux and a Cash button side by side), the odds in a panel beside
  the list (mutation odds with the luck pass button; for crates, every runner it can give with
  its picture and percent, shown on "View"), and the restock countdown with the paid restock
  under the list. A mutation roll is an event (a coloured reveal), not a silent result.
- **A big map needs fast travel you can see:** toy trains (or a conveyor) running a loop past
  every plot and the shops without stopping, several at once so the wait is a few seconds;
  players jump on and off. Move them on every client from the server clock and carry the local
  character with the car it stands on (no physics, no traffic).
- **Floor pads in front of each plot** sell the plot upgrades: Expand Plot (a ladder of cheap
  repeat buys, +1 size each, ~10 steps), +5% cash forever (a ladder), 2x speed and x2 cash passes.
  Keep them small (about 5 studs), leave a clear aisle down the middle so the walk from the
  plaza to the plot never crosses one, and prompt only after the player stands on a pad for a
  moment: a purchase prompt from walking past feels like a trap.
- **The rebirth window** lists what you unlock (bigger plot, more pieces, new pieces with their
  pictures), the cash goal as a bar, and the required placed pieces as tiles with have/need.
- **The runner follows a scripted path, not physics:** physics loops and jumps fail at random
  and lag on phones. The server schedules laps from path lengths; clients draw the runner along
  the same path. Contraption pieces animate by timing.
- **Each piece banks its income, with a cap** (about 60 s of its rate), so the runner's lap is
  the action that pays and a faster or extra runner is worth buying.
- **Height as a light constraint:** pieces that would sink below the floor run flat; drops and
  loops need height; a lift piece (always buyable) gets it back.
- **Limited-stock piece shop:** stock rolled per player per UTC window, a shared countdown, rare
  pieces only sometimes. A paid refill restores the shown set; a paid new random draw would be a
  paid random item.
- **Mutations** (Golden, Diamond) roll only on cash buys; Robux piece buys are always Normal.
  Runner crates are cash only, odds shown.
- **A piece limit and a plot size** make rarer pieces matter; a sell shop turns old pieces into
  cash. Rebirth raises the limit, the plot and the piece tier.
- **Most of the roster is gadgets, not track.** The fun is the contraption: dominoes, a pulley,
  a bowling ball slamming a lever that launches something into a bell, a boxing-glove punch, an
  RC car hitting a button. Plain track (straights, curves, ramps) is the cheap connector tier;
  every rarity above Common is a gadget with a timed chain of beats and a payoff. Spec the
  gadgets as data (actors, beats, payoff) in the plan, before the prototype, so the prototype
  shows them as simple shapes.

> Example (BuildMarbleRun): a toy marble run in a giant bedroom; refill R$ 19 restores the
> shown stock, restock every 2 min, bank cap 60 s, rebirth resets cash only. The first
> prototype had only plastic track pieces and the owner said it missed the point: they expected
> silly contraptions. 26 gadgets were then specced as beat timelines. At Gate B the owner
> found the intro poor (the dispenser was pre-placed) and disliked build mode framing the mat
> with a scripted camera: both rules above came from that. In round 4 the owner asked for the
> delete-the-last-piece button, the on-plot Build button and smaller pads, and walking in
> through the pad row kept opening purchase prompts, hence the aisle. In round 7 the owner
> asked for separate Sell / Toy / Marble / Booster stalls with avatar shopkeepers, list-style shop
> windows with the odds beside them (from the reference's screenshots), and eight never-stopping
> rideable toy trains to cross the big map. See [[BuildMarbleRun]].

## Systems checklist (MVP defaults)
| System | MVP default |
|---|---|
| Plot assignment and ownership | MVP: identical plots, an Owner value, every button and collector checks it |
| Droppers, conveyors, collector, upgraders | MVP |
| Buy buttons with price labels | MVP; a darkened button opens the top-up ([[Monetization and Pricing]]) |
| Save the unlocked buttons | MVP: cash, rebirths and the list of unlocked button ids ([[Data Saving]]) |
| Rebirth | MVP if the first plot finishes inside ~1 h; else post-launch |
| Auto-collect | MVP as a pass (below) |
| Offline earnings | MVP for idle games, post-launch for plot tycoons: banked while away, capped (e.g. 8 h), shown on return with a x2 Robux option |
| Owner-only doors and walls | MVP (a VIP or friends-only door is a common pass) |
| Leaderboards | MVP: cash earned (all-time), rebirths, Top Spenders ([[Leaderboards]]) |
| Daily reward, spin, events | Post-launch ([[Retention and Live-ops]]) |
| Raids and PVP | Base and war tycoons only |

## Pacing targets
| Target | Window |
|---|---|
| First purchase | within 10-20 s (the first dropper is free or nearly) |
| Each next purchase | ~1-3 min of current income (research) |
| First plot complete / first rebirth | 30-60 min (research) |
| Rebirth cost growth | about x2.5 per rebirth (research; an example guide) |
| Rebirth multiplier | +0.5 per rebirth, or x2 then x3 (research) |
| Offline earnings cap | a few hours (8 h is a common cap) |

Simulate it with a pacing bot that buys like a player (the cheapest affordable button first),
as in [[Economy and Balance]]. The idle-earnings formula has to be the same module the server
uses.

## Monetization
The standard pass stack (research) doesn't break the balance:

| Kind | Pattern |
|---|---|
| x2 Cash pass | Permanent, stacks with rebirth (seen at R$ 299-399) |
| Auto-Collect pass | Cash goes straight to the player, no walking to the collector (seen at ~R$ 199) |
| VIP pass | A VIP door or area, a faster dropper, a name tag |
| Cash packs | 3 sizes scaled to the player's current income |
| Boosts | x2 income for 15-30 min |
| Offline x2 | Double the banked earnings on return |

- **Don't sell a rebirth skip** or direct plot completion (research): it removes the core loop.
  (Incremental simulators do sell Skip Rebirth; there the reset is quick and repeated.)
- Prices end in 9 and the first buy is cheap ([[Monetization and Pricing]], [[Monetization by Genre]]).

## Retention
- The half-built plot is the reason to come back; offline earnings make the return pay.
- Rebirth tiers that unlock new dropper models and building themes.
- Limited droppers or decorations for events ([[Retention and Live-ops]]).
- Visiting friends' plots, a plot like or rating board (optional).

## Camera and controls
The default third-person camera ([[Camera and Controls]]). Buttons are walk-over pads or click
prompts; a walk-over buy is fine only when the player walked onto it on purpose (never a top-up
on a walk-over pad). Builder tycoons with moving objects add a follow-camera button
([[Camera and Controls]]); a menu that runs out of pieces sends the player to the matching
shop stall ([[UI and HUD Rules#Windows and menus]]).

## Engineering notes
- **Plots:** identical models (Plot1..PlotN). Assign on join, clear the Owner on leave so the plot
  can be reclaimed. If no plot is free, the server is full: size the server to the plot count.
- **All cash and buys on the server.** A button checks the owner and the price on the server; a
  `bought` flag stops a double buy.
- **Destroy every cash part at the collector.** Parts left lying around pile up and kill the frame
  rate. For many droppers, simulate the drops as data and draw only near the player
  ([[Performance and Mobile]]).
- **Save the unlock list, then rebuild the plot on join** from it.
- Saves: autosave every ~2 min, retry with backoff, and if a load fails, never save defaults over
  the real data ([[Data Saving]]).
- Receipts are idempotent ([[Monetization and Pricing]]).
- Conveyors: an anchored part with a set `AssemblyLinearVelocity`, a slight slope, low side walls.

## Server size
**Server size = the plot count:** most tycoons ship 6 plots a server (research); 4-8 is the
usual range.

## Build order
1. One plot: dropper, conveyor, collector, three buttons, cash on the HUD.
2. Plot assignment for N players, ownership checks, the save and the rebuild.
3. The full first plot (25-40 items) and the pacing bot.
4. Rebirth, passes (x2 Cash, Auto-Collect, VIP), top-up, leaderboards.
5. Offline earnings, daily reward, store page ([[Launch Checklist]]).

## Risks
- Too many dropped parts on phones.
- A flat economy curve: every buy feels the same.
- A generic theme in a crowded genre.
- Client-side cash or buys (exploits) ([[Security and Exploits]]).
