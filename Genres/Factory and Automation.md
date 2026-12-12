---
tags: [genre, factory, automation]
---
# Factory and Automation

A factory game gives the player a grid, a few raw resources and a goal. They mine, place machines
and belts, chain recipes, and grow the output until the next tech unlocks. The score is
**throughput**: items per minute. Factorio, Satisfactory and shapez are the models. On Roblox the
genre mostly shows up as a tycoon with a real layout puzzle on top of it.

We haven't shipped one yet. Claims marked (research) come from web research, DevForum threads and
third-party player trackers (dated 2026-12); treat them as starting values to test. Player counts
move fast: re-check before quoting one.

Compare with the others in [[Genre Index]]; per-genre feature defaults are in
[[Genre Feature Checklist]]. The closest existing page is [[Tycoon and Idle]]: read it too.

## What the top Roblox games are (research)
There is no Roblox clone of Factorio at the top of the charts (none found). The factory games
that do well are tycoons where the layout matters a little. Numbers are from third-party
trackers and affiliate guides; they disagree with each other, so use them for scale only.

| Game | What it is | Rough scale (research) | What it sells (research) |
|---|---|---|---|
| Build A Pet Factory | Place spawners, upgraders and conveyors; sell pets; layout sets income | ~4k concurrent at one snapshot; an affiliate guide says ~8.8k average and 34M visits | A guide lists x2 Cash, Auto-Collect and VIP passes (prices unconfirmed); codes; rebirths |
| Build A Farm Factory | Same pattern, farm theme | ~4.4k concurrent at one snapshot | Not found |
| Unbox a Factory | Open crates to get factories; they earn offline; weekly seasonal updates | Peak ~14k (April 2026), 22M visits per one tracker | A Premium tier (+20% cash), codes, milestone rewards; revenue estimate unreliable |
| Miner's Haven | Old sandbox tycoon: furnace, upgraders, conveyors, 1000+ items, rebirths | Not found | Game passes exist (details not found); several spin-off versions |
| [CO-OP] Factory Tycoon | Co-op factory tycoon | Peak ~2k (June 2026), ~80 now | Not found. A fast decay is a warning about novelty-only hooks |
| Factory Town Tycoon | "Manage every aspect of factory growth" | Not found | Not found |

What this tells us (research, weak):
- The proven monetization is the tycoon stack (x2 cash, auto-collect, VIP) plus codes and
  seasonal content, not Factorio-style depth. Nothing found sells a Robux "skip research".
- Big games hide the grid: they give a small layout choice, not a free-form 200-machine base.
  That keeps phones and new players alive.
- A real belts-and-recipes game with a tech tree appears to be an open niche here. Open niches
  can also mean no audience: test with a prototype and an ad ([[Ads]]).

### Multiplayer and saving in the big ones
- **Per-player plots in a shared server** is the norm for the tycoon-style games (research:
  Pet/Farm Factory guides describe "your factory"; Miner's Haven is a plot-per-player sandbox).
  Co-op bases exist (the [CO-OP] Factory Tycoon name) but we found no details on permissions.
- **Saving:** these games save the layout per player and give offline earnings (Unbox a Factory
  advertises offline income). We found no public detail on the encoding.
- Not verified: the max players per server of any of these, their private-server prices, and
  whether any sells a season pass.

## Subgenres
| Kind | What it is |
|---|---|
| **Dropper factory (tycoon-lite)** | Spawners, upgraders and belts in a loose layout; sell the product; the layout nudges income |
| **Recipe chain builder** | Raw ore, then plates, then parts, then products, with splitters and merging; the grid matters |
| **Tech-tree delivery factory** | Deliver items to a hub to unlock the next tier (Satisfactory milestones, shapez goals) |
| **Timed challenge** | Fixed kit, fixed time, score by steady output ([below](#timed-challenge-variant)) |
| **Co-op base** | A team shares one factory with roles and permissions |

Store genre: Simulation -> Tycoon, or Strategy ([[Game Details Form]]; the genre locks after a
save).

## The loop
1. **Mine or spawn** a raw resource at a node (a free first drill).
2. **Move it:** place belts to a machine.
3. **Process it:** a smelter, then an assembler, each with a recipe (input items, output item, time).
4. **Deliver it:** to the sell point (cash) or the hub (research).
5. **Unlock** the next machine, recipe or tier with that cash or those items.
6. **Scale:** more drills, more machines, a splitter, a second line; watch items per minute climb.
7. **Prestige** (optional): reset the plot for a permanent multiplier or a new resource map.

## Mechanics worth copying
Mechanics from the models, filtered for a simple Roblox version (all research):

| Mechanic | Source | Simple version |
|---|---|---|
| **Tiered recipes** | Factorio, Satisfactory | 3 tiers at launch: raw, plate, part, product. Each tier's machine needs the earlier tier's output |
| **Milestones by delivery** | Satisfactory's HUB: hand in listed items to unlock the next tier; tiers 1-2 open in any order; each milestone changes the HUB's look | A hub terminal. Delivering items unlocks the next machine. The hub grows as you deliver |
| **Goals as shapes** | shapez: deliver large batches of a shape to unlock buildings and upgrades | One "order" at a time with a quota and an items/min target |
| **Blueprints** | shapez: build one module, save it, stamp it; points gate it | A copy-paste of a selected area, post-launch; cost scales with size |
| **Belts and splitters** | all | A belt tile, a splitter (1 in, 2 out, alternating), a merger; that's enough for a puzzle |
| **Throughput as score** | all | Show items/min per line and for the whole plot on the HUD |
| **Power** | Factorio, Satisfactory | Skip in the MVP. If used: one generator type and a simple "enough or not" bar |
| **Upgrades by tier** | Factorio | Belt speed and machine speed as purchasable levels (a cash sink) |

### What makes the first 10 minutes fun (research)
- Factorio's own new-player thread: start with a small, nearly complete base with a few missing
  pieces, so the player learns placement and that one gap stops everything. Goals need an
  in-world reason; "collect 1500 plates" feels pointless.
- Every placement visibly changes output. Show the item stream and a number going up.
- One continuous map that opens up beats separate tutorial levels.
- Keep the early game free of breaking rules: no power, no fluids, no enemies.

### What makes the late game a slog (research)
- Repeating the same outpost or build again and again (a Factorio dev thread on the late game).
- Automation that "completely runs itself" leaves nothing to decide.
- No reason behind the last goal ("build this rocket that serves no purpose").
- Tearing down what you built to expand.
- The number of machines becomes a performance problem (Factorio calls its ceiling UPS).

For us that means: cap the layout size, make later tiers change the puzzle (a new constraint),
not just multiply it, and give the player a way to copy a good build.

## Design rules
- **First delivery within 30-60 s** and the first machine placed in the first 2 minutes
  ([[Onboarding and First Minute]]).
- **Teach one new piece at a time:** belt, then a machine, then a splitter, then a recipe chain.
- **Output per minute is the headline number.** Everything on screen should raise it or explain
  why it dropped (a jam, a starved machine, a full belt). Show the bottleneck with an icon.
- **A jam must be visible and fixable.** A full belt shows a warning; a single click clears it.
- **Cap the plot** (for example 32x32 tiles at launch, bigger plots as an unlock) so the design,
  the save and phones stay in budget.
- **Recipes as data:** a table of `{inputs, outputs, time, machine}`; the pacing bot and the
  server read the same table ([[Economy and Balance]]).
- **Every tier changes the puzzle:** a new input that must be split, a second resource that must
  be merged, a recipe that wastes a by-product.
- **Don't build on someone else's IP:** Factorio, Satisfactory and shapez names, art and shapes
  stay out ([[Genre Index]]).
- **Upgrades are a tree, not a button per piece:** one purchase raises every machine of a kind;
  upgrading each placed piece by hand is a chore (owner, ToyFactory Gate B, 2026-12-12).
- **Parts come from a shop:** pieces are bought into a stock (single and bulk) and placed from it;
  a 0-stock hotbar cell quick-buys one so laying a line never stops for a shop trip.
- **Hover shows the numbers:** a placed building and a hotbar cell show name, what it makes and its
  rate per second / minute (on touch: select or long-press).
- **Machines are big and show their works:** gears, flywheels, pulleys, pistons and linkages that
  move while working and stop when starved, readable from the walking camera.
- Round costs and the number formats: [[Economy and Balance]].

## Systems checklist (MVP defaults)
| System | MVP default |
|---|---|
| Plot or grid per player | MVP: a fixed-size grid, an Owner value, every placement checks it |
| Resource nodes and drills | MVP: 2 raw resources |
| Belts (straight, corner), splitter, merger | MVP: belts and one splitter; underpass post-launch |
| Machines with recipes | MVP: smelter and assembler, 3 tiers |
| Placement and removal with server validation | MVP: cell free, in bounds, tier unlocked, cost paid |
| Sell point and cash | MVP |
| Hub delivery and tech unlocks | MVP: 6-10 unlocks |
| Throughput HUD (items/min, bottleneck icons) | MVP |
| Save the placed grid | MVP: compact encoding ([[Data Saving]]) |
| Offline production | MVP for idle-leaning designs, else post-launch |
| Upgrades (belt speed, machine speed) | MVP: 3 levels each |
| Rebirth | Post-launch, or MVP if the first tech tree finishes in ~1 h |
| Blueprints (copy-paste) | Post-launch |
| Power | Out of MVP |
| Co-op permissions | Post-launch (see Multiplayer) |
| Leaderboards | MVP: items/min, total delivered ([[Leaderboards]]) |
| Daily reward, events | Post-launch ([[Retention and Live-ops]]) |
| Combat | Not needed |

## Pacing targets
No Roblox numbers found; these are starting values to test with a pacing bot (research for the
shape, ours for the numbers).

| Target | Window |
|---|---|
| First item delivered | within 30-60 s |
| First machine placed | within 2 min |
| Each new tier unlocked | ~5-10 min of play |
| First full tech tree | 45-90 min |
| First rebirth (if any) | 60-90 min |
| Offline cap | a few hours, scaled to the steady rate |

Simulate it with a bot that places the cheapest useful machine first ([[Economy and Balance]]).

## Monetization
Start from the tycoon stack, because that is what the big games sell (research):

| Kind | Pattern |
|---|---|
| x2 Cash or x2 Output pass | Permanent, stacks with prestige |
| Auto-Collect / auto-sell | Removes walking to the sell point |
| VIP | A VIP area, extra plot size, a name tag |
| Bigger plot / extra build slots | A natural fit: more grid to build on |
| Boosts | x2 output for 15-30 min |
| Cash packs | 3 sizes scaled to the player's income |
| Cosmetics | Belt skins, machine skins, hub looks |
| Offline x2 | Double the banked production on return |
| Private servers | Roblox's own paid feature; useful for co-op bases |

- **Don't sell tech tiers directly** (our rule, not research): it removes the core loop. A
  "research speed" boost is fine.
- Prices end in 9 and the first buy is cheap ([[Monetization and Pricing]], [[Monetization by Genre]]).
- No source found for season passes in this genre on Roblox. Treat as unproven.

## Retention
- The unfinished factory is the reason to come back; offline production pays on return.
- New tiers and recipes in updates; seasonal machine and belt skins (Unbox a Factory ships weekly
  seasonal updates, research).
- A weekly challenge (timed variant) with a leaderboard.
- Visit a friend's factory (view only) to copy ideas.
- Codes and events ([[Retention and Live-ops]]).

## Camera and controls
The owner wants the **free 3D camera while building too** (ToyFactory, 2026-12-02; a fixed
top-down build view was built and dropped): the ghost snaps to the grid tile under the mouse or
finger, translucent blue where it can go and red where it can't ([[Camera and Controls]]).
- **Build mode toggle:** tap Build to show the hotbar, ghost and grid; the camera and walking stay
  as they were.
- **Touch with a free camera:** tap places, a quick drag turns the camera, hold then drag lays a
  belt line.
- **Phone:** tap a cell to place, tap and drag to lay a belt line, a big rotate button, an undo
  button. Don't rely on right click, hover or keys. Show a ghost of the piece before it is placed.
- **PC:** hover ghost, R to rotate, drag to lay belts, right click to remove.
- **Gamepad:** a cursor that snaps to cells.
- Keep touch targets large and hide the world UI that blocks the grid ([[UI and HUD Rules]]).
- **Facing rules, decided up front** (ToyFactory M1 spent three fix waves on them):
  - each belt in a drag faces the next tile;
  - show every ghost's and placed piece's facing clearly (an arrow on the output side);
  - the player's rotation always wins: never turn a piece by itself after it's placed or force a
    drag's last belt into a box. ToyFactory's M1 auto-facing (last belt into a box, Miners toward
    machines) was reversed at Gate B: the owner was fighting it ([[Owner Preferences]]). At most,
    suggest a facing on the ghost before the first rotate.
- **A stuck-line hint in timed builds:** when the score stays empty a while after the player
  stops editing, name the first broken thing traced back from the scorer (a piece facing away, a
  line ending short, the wrong recipe, a missing input) and mark it on the floor. Without
  auto-facing it's what keeps a first-timer's first challenge at one star
  ([[Design and Balance Lessons#Taking away auto-facing cost first-timers a star]]).
- **The click acts on the ghost's tile,** not a fresh ray at release: with a free camera at a low
  angle a tile is ~13 px tall, so a click drifts into the next tile and a blue ghost is refused.
  A click that starts on a placed piece selects it; it never becomes a second purchase.
- **Draw the resource patches and a first-loop guide in the first build,** not after a playtest
  ([[ToyFactory]]).

## Engineering notes
### Do not use physics for items
Physics belts (anchored parts with velocity, unanchored items) work for a handful of belts and
break down at factory scale. DevForum threads say a physics conveyor "slows down the game
physics a lot" and that many items makes the server laggy (research):
- [How are trending simulator games developing the conveyor belt system?](https://devforum.roblox.com/t/how-are-trending-simulator-games-developing-the-conveyor-belt-system/4049087)
  (server decides, clients render; time sync with `workspace:GetServerTimeNow()`; client tweens
  or `PreRender` for smoothness; physics belts only acceptable for a few belts)
- [Help with Conveyor system](https://devforum.roblox.com/t/help-with-conveyor-system/2016400)
- [How i can make conveyor belt system for factory game?](https://devforum.roblox.com/t/how-i-can-make-conveyor-belt-system-for-factory-game/2963417)

### The recommended shape (our design, built on the threads above)
1. **Items are data on the server.** Each belt is a list of slots or `{itemId, progress}`; a
   machine has input and output buffers. No Parts for items.
2. **A fixed tick,** for example 10-20 Hz, in one loop for the whole server (not one script per
   belt). Move items by `speed * dt`, hand them on at the belt end, run machine timers, record
   deliveries. Spread a big plot across frames if the tick takes too long.
3. **Clients render only what they can see,** near the camera. The server sends changes (belt
   built, line speed, item type on a belt) not positions per frame. The client derives item
   positions from the synced server time and the belt's speed and start time, and draws them as
   pooled parts or a few `MeshPart`s with interpolation. If the belt is jammed, the client holds.
4. **Far away or off camera = no render.** The server still simulates in data.
5. **Placement is validated on the server:** the remote sends `{cellX, cellY, rotation,
   pieceId}`; the server checks the player owns the plot, the cell is free and in bounds, the
   piece is unlocked, and the cost is paid, then applies it. The client only shows a ghost
   ([[Security and Exploits]]). Rate-limit the remote.
6. **Re-solve the belt graph on change,** not every tick: when a piece is placed or removed,
   rebuild the line (a chain of belts from source to sink) and cache it. Then the tick walks
   precomputed lines.
7. **Steady-rate math for offline and for the HUD.** A line's throughput is limited by its
   slowest stage (belt speed, machine rate, input supply). Compute it once per layout change.

### Save shape
- Save the **grid, not the models.** A placed building is `{x, y, pieceId, rotation, recipeId}`.
  Pack each into one number or a few bytes, then write the list with run-length encoding for
  runs of the same belt (research: DevForum threads on saving builds say convert CFrames to grid
  coordinates, store orientation as 0-3, and use a buffer plus Base64; Base64 costs about 33% but
  pre-compression can pay for it).
- **DataStore limit:** 4,194,304 characters per key (4 MiB), measured on the serialized string;
  compression doesn't raise it ([Creator Hub limits](https://create.roblox.com/docs/cloud-services/data-stores/error-codes-and-limits.md),
  [Having a problem with DataStore key size limit](https://devforum.roblox.com/t/having-a-problem-with-datastore-key-size-limit/2386894),
  research). Write throughput per key is also limited, so don't save every second.
- **Size sketch (ours, untested):** a 32x32 plot is 1,024 cells; at ~4 bytes per building that is
  ~4 KB, far under the cap. A 256x256 plot is 65,536 cells, still ~260 KB. The cap only matters
  if you save item positions: don't. Items are rebuilt from the layout on join.
- Keep a layout **version number** and a migration step so new pieces don't corrupt old saves.
- Autosave on change with a debounce, on leave, and on shutdown. If a load fails, never write
  defaults over the real data ([[Data Saving]]).

### Offline production
Estimate from the factory's steady rate: `offline = min(timeAway, cap) * steadyItemsPerMin`,
with the rate computed from the saved layout on join (or stored with the save), per output item.
Don't replay the simulation. Cap the result and show it on return with a x2 option
([[Tycoon and Idle]] has the same pattern). Count only output that the layout could actually
deliver (stock in, sell point connected).

### Performance and phones
- Cap items per belt tile, machines per plot and the render radius ([[Performance and Mobile]]).
- Pool item visuals; never create or destroy a Part per item per frame.
- Lower the render radius and item detail on phones.
- Server size: see below.

## Multiplayer
Options, from simplest to hardest:
1. **Per-player plot in a shared server** (the tycoon norm). Isolated, easy to save and check.
   Players visit and watch each other. Start here.
2. **Shared team base** with an owner and permissions (build, remove, view). Needs a data model
   for one base with many editors, per-action permission checks and conflict handling. Post-launch.
3. **Co-op in a private or reserved server** for a friend group; the base saves under the owner.
   See [[Multiplayer and Places]].
Never trust the client's cell, piece or owner ([[Security and Exploits]]).

## Timed challenge variant
A short mode: everyone gets the **same kit** (a fixed set of machines, belts and a map) and a
fixed time (3-10 minutes). The score is **steady-state output per minute**, measured over the
last minute, not total built. Compare to the following (research):
- **Opus Magnum / SpaceChem style puzzle scoring:** separate scores for cost, cycles and area,
  shown against a histogram and friends; ties are broken by the other metrics; the community
  invents combined metrics and runs tournaments. Use two scores at most: output/min and kit used.
- **Factorio speedruns and shapez:** a community builds around a fixed goal and a clock. We found
  no solid source on Roblox equivalents; treat the demand as unproven (could not verify).
- **Build battles on Roblox:** a timed theme and a vote; the judging is subjective. A throughput
  score is objective and bot-checkable.

Rules for ours:
- Same seed and map for everyone that day; a daily and a weekly board ([[Leaderboards]]).
- The server measures the score from its own simulation, never from the client.
- Show a replay of the winning layout, or let players copy a layout (a blueprint) after the run.
- A separate place or a reserved server per attempt keeps it clean ([[Multiplayer and Places]]).
- Entry is free; sell cosmetics and a participation pass, not score.

## Server size
**Server size = the plot count,** and the tick cost per plot decides it: start at 6-8 players with
a capped plot, then test the server frame time and the data sent to clients. Co-op bases want a
smaller server (our guess). Reserved servers for the timed mode.

## Build order
1. One plot, a drill, 10 belt tiles, a sell point, cash on the HUD. Data-only items, a fixed tick.
2. Client rendering of items near the camera; top-down build mode on phone and PC.
3. Server-validated placement, removal, rotation; the save and the rebuild on join.
4. Recipes, a smelter and an assembler, the splitter, the throughput HUD and bottleneck icons.
5. The hub, the tech tree, the pacing bot, the first-10-minutes guide.
6. Upgrades, passes, offline production, leaderboards ([[Launch Checklist]]).
7. Post-launch: blueprints, co-op, the timed challenge, seasons.

## Risks
- **Items as physical parts:** the common performance failure.
- **Too much freedom on phones:** building on a small screen is slow; keep the grid small and the
  tools big.
- **A jam the player can't diagnose,** which feels like a bug.
- **A late game that only multiplies** the same build.
- **A niche with unproven demand** (no clear top game found): prototype and test it first.
- **IP:** Factorio, Satisfactory and shapez names, shapes and art.
- **Client-trusted placement or cash** ([[Security and Exploits]]).
- **Save bloat or version drift** when new pieces ship.
