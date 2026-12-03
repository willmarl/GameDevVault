---
tags: [case-study, game]
status: Gate A passed 2026-12-02; M1-M5 merged; M6 (the owner's playtest fixes) in progress
---
# DinoDig

## 1. Summary
An [[Incremental Simulator]] of the dig-and-sell kind (see
[[Incremental Simulator#Dig-and-sell simulators]]): dig down through the ages, sell your fossils
to the museum, and hatch the dinosaur eggs you find. Your dinos dig with you, and every species
has its own power. Planned 2026-12-02 from the owner's one-line pitch: "a simulator where you dig
for fossils, sell them, buy bigger shovels, and hatch dinosaur pets".

**The hook a kid retells:** "My Raptor sniffs out fossils, my Pterodactyl flies my finds to the
museum, and my T-Rex roars the rock apart."

**Deeper is older:** Ice Age topsoil, then Cretaceous, Jurassic, Triassic, Permian, deep granite
and the magma crust (7 eras, 350 m). At the bottom a glowing crack leads to the Lost Valley,
where dinosaurs are still alive. It ships as World 2, the first big update.

**What shaped the plan:**
- [[SailHome]] was parked because it had no hook of its own, so this game starts from a
  one-sentence twist.
- A tier ladder of pure multipliers was rejected there, so each shovel tier changes how you dig.
- The fantasy is the verb: you choose where to dig and tunnel toward a fossil you can see.

Mechanics are referenced from popular dig and mining sims only. No names, art or content are
copied from any game.

Working titles (final at Gate D): Dino Dig Simulator, Dig to the Dinos, Fossil Frenzy.

### Owner decisions (2026-12-02)
| Question | Answer |
|---|---|
| Dino hook | **H1:** dinos dig with you, and each species has one power |
| Dig site | **S1:** your own dig site beside the others; rebirth refills it |

## 2. IDs and repos
| What | Value |
|---|---|
| Repo | local `H:\catwork\DinoDig` (from StudStart, simulator preset); private remote github.com/willmarl/DinoDig. The AI-autonomous phase ends at tag `ai-autonomous-end` (2026-12-03); `docs/experiment.md` is the record |
| Plan | the approved `/plan-roblox` plan, `docs/plan.md`; handoff `docs/handoff.md`; M1 contract `docs/m1/base.md` |
| Prototype | `prototype/index.html` + `prototype/sim.js` (one file, a side-view cut through your dig site, quick and ugly) |
| Universe / place | 10780640990 / 114568473181056 (private, group 1036171636; published by the owner 2026-12-02) |
| Store | 28 passes and products created off sale on 2026-12-03 (`docs/robux-ids.tsv`) |

## 3. What we built vs the checklist
Against [[Genre Feature Checklist]] (plan state, 2026-12-02; nothing built yet).

**MVP rows:**
- Social: like and group reward, friend boost (+10% coins per friend, max 5), favourite prompt,
  gifting, leaderboards (Top Spenders, Best Depth, Fossils Found), feedback mailbox (a museum
  suggestion box).
- Feel: +N pop-ups, confetti, pitch ramping, purchase effect and thank-you line, hit feedback
  (as dig feedback: crack stages, chips, a thud).
- Progression: rebirth, sub upgrades (shovels, bags, dinos), checkpoints (as the lift), plot
  ownership (as your own dig site), owner dev skip (jump to any depth), story collectibles (as the
  Fossil Book), pity.
- HUD: depth bar (the vertical journey bar), sell result card, TP buttons (Surface / Back down).
- Monetization: stat ladder passes (x2 to x64 Coins), top-up, starter pack (free from StudStart).
- Retention: free spin, free x2 after 10 min, daily (day 7 is a Golden Raptor), playtime gifts,
  quests, AFK area (Sifting Pans) with minigames.

**Post-launch:** achievements, earns offline (the Pterodactyl carries while away, capped), co-op
build permission ("let friends dig in my site"), limited stock and limited OP item, cosmetics
(shovel skins, trails), events (the Lost Valley update first).

**N/A:** parties, tech tree, account level, roster, evolutions, unlock goals, run modes, minimap,
death screen, clock, zone score, build mode, steal, physics props, pay to speed up time (hatching
is instant on purpose), sell shop (we sell fossils, not owned items).

New rows this game added to the checklist: **Collection book** and **Depth bar**.

## 4. Decisions and why
**The dig verb**
- Digging is hands-on: hold on a block, and an exposed fossil glints in its rarity colour. The
  player picks which way to tunnel, which makes the verb a choice and not a tap.
- Each shovel tier changes the dig shape (1 block, 2 wide, a 3-deep column, 3x3, 4x4), not only
  the speed, so a new tool plays differently ([[Progression Systems]]).
- Depth is the frontier and **Best Depth** is the number that only grows. It sits on the HUD and
  the board, so a rebirth never feels like lost progress.

**The trip**
- The bag fills, and the trip to sell must be cheap: a free, instant lift (Surface) and "Back
  down" to your dig spot, with at most 6 s of overhead. Sell Anywhere is sold, as in the genre's
  top games.
- The sell moment gets a result card: coins counting up, "NEW!" for each fossil added to the Fossil
  Book, and the next buy in one tap.

**Dinos**
- Dinos dig with you, and each species has one plain power (Sniff, Carry, Smash, Ram, Pack,
  Honk, Roar). A power that changes how you dig beats a flat multiplier, and one plain effect per
  species suits a young audience.
- 15 dinos in the MVP, 5 per egg tier. Three slots, plus 2 with a pass. Equip Best.
- Eggs are found while digging (a rare egg block per era, a guaranteed one in the first 10 m) or
  bought with coins at the nests. Nothing random is sold for Robux, and the odds are shown.
- Hatching is instant: we do not make players wait on purpose.

**Your own dig site**
- Each player claims a free 14 x 14 site in a row near the hub, 350 blocks deep. Other players
  cannot dig it, so veterans cannot strip the shallow layers and nobody takes your finds.
- Rebirth refills the site with fresh fossils. It resets coins and the pit (fresh fossils, depth
  back to 0) and **keeps shovels, bags**, dinos, eggs, the Fossil Book and Best Depth. The plan
  reset tools too, but in the sim every cycle re-bought the whole ladder and the late game stalled;
  the genre rule already says rebirth keeps tiers.
- **A dug-out pit can strand a player.** A 14 x 14 site holds only about 30M coins of fossils at
  x1, and the sim's bot emptied every era its shovel could dig before it could afford the next
  rebirth or shovel, then stalled for hours. A lift stop whose rock is mostly dug is backfilled
  with fresh rock, so a player never runs out of rock they can dig.
- **The 2D prototype models the real site's supply.** A side view shows one 14-block slice, about
  14x fewer blocks per layer than the 14 x 14 site, so the pit has 14 "lanes" (one slice each) and
  lift stops pick the freshest lane. That makes the sim's supply match the 3D game.
- **Pace by shovel purchases, not the first touch of an era.** With HP-gated eras, players reach
  the next era about one shovel tier early (they dig slowly into it with the old shovel).
- **A final goal at the bottom:** the bedrock at 350 m only cracks with the last shovel (Mega
  Scoop), and cracking it opens the Lost Valley (World 2, the first update).
- Blocks are 6 studs, so one block is one tunnel's height and the camera works. Only blocks that
  touch air exist as Parts. A block's contents come from a pure hash of (seed, x, y, z), so the
  client shows glints and the server rolls the same answer.
- A rejoin gives a fresh site plus a small camp at your deepest depth this rebirth, not a
  block-by-block pit save.

**Other**
- One currency (Coins), so kids track one number.
- One place, server size 12. UI from StudKit only. The camera is free 3D, with Invisicam in the
  pit so blocks between the camera and the player fade.
- Prices are set with reasons and confirmed at Gate D.
- The prototype is a side-view cross-section, the cheapest honest feel for digging; it is not
  binding on the Roblox build.

**Engine (M1)** (`docs/m1/dig-engine-research.md` in the game repo)
- Anchored Parts, not Terrain or EditableMesh. The server holds only the seed, the dug set and
  validation; each client builds its own pit locally as the exposed shell in a window around the
  player. Pooling, CanTouch off, CastShadow off.
- About 2,500 live shell parts is the phone target to measure (a guess, not a documented limit).
  Server Authority is skipped for M1.

**Roblox build (M1)**
- DinoDig's own systems are game-owned StudStart features in `src/features/` (`dino` = the shared rules and the save field `Dino`; `digsite`, `museum`, `gear` = the builders' features), so parallel builders merge cleanly and each gets its own save fragment, remotes and checks.
- The prototype's rules are ported 1:1 to Luau, and a parity check (`node prototype/parity-export.js` writes a fixture; a Lune check recomputes it) proves the block hash, the contents of ~77,000 cells, the HP curve, fossil values, shovels, bags and rebirth costs equal the prototype's exactly. The 3D site maps the prototype's 14 lanes to the 14 z-columns, so the fossil supply the sim tuned is the same.
- The 15 dinos are StudStart `pets` (rarity fixed by species, boost = the prototype's bonus x the nest tier) and the 3 nests are StudStart `crates` (odds 60/25/10/4.5/0.5, pity 100); a found egg is the `crate` reward kind (a free egg of that nest).
- The world: 12 dig sites (84 x 84 openings, 6-stud blocks, 350 deep = 2,100 studs, so `Workspace.FallenPartsDestroyHeight` is -2600) in two rows; the ground is cut into rectangles around the openings; each client builds only its own pit and others' sites get a lid.

## 5. Numbers
Planned prices (R$, all ids 0 until launch; prices end in 9 from R$ 19):

| Item | R$ |
|---|---|
| x2 / x4 / x8 / x16 / x32 / x64 Coins (each needs the last) | 4 / 9 / 17 / 39 / 79 / 149 |
| Sell Anywhere | 149 |
| Mega Bag (x2 bag size) | 79 |
| Lucky Digger (x2 egg and rare-find chance) | 199 |
| +2 Dino Slots / +50 Dino Storage | 99 / 49 |
| Golden Drill (exclusive tool, the anchor) | 749 |
| 15-min boosts: x2 Coins, x2 Luck, x2 Dig Speed | 29 each |
| T-Rex Stampede (10 s: break everything near you) | 19 |
| Coin packs | 29 / 129 / 449 |
| Spins | 19 / 49 / 79 / 149 |
| Skip Rebirth | 49 |
| Starter pack | 99 |

Ladders: 8 shovel tiers, 7 bag tiers (capacity 10, 25, 60, 150, 400, 1,000, 2,500), 3 egg tiers
(Sand, Jungle, Lava). Rebirth gives +0.5x coins each time.

Pacing targets (the test bots' asserts):

| Target | Window |
|---|---|
| First fossil | <= 5 s |
| A reward every | ~2 s early |
| First sell | <= 45 s |
| First shovel | 30 s - 2 min |
| First egg found / first dino | <= 90 s / <= 2 min |
| First rebirth (cheap) | 2 - 5 min |
| First kept power spike | 4 - 9 min |
| Jurassic (era 3) | 10 - 20 min |
| Second rebirth | 25 - 45 min |
| A new era | every 1-2 sessions of 30 min |
| The bottom (350 m) | 4 - 6 h active |
| Dig stint per bag | 20-60 s fresh, 60-120 s mid |
| Sell trip overhead (up + back) | <= 6 s |
| Coins per minute | rise with every era |
| AFK sifting vs active | 50-70% |

## 6. Results
Gate A, 2026-12-02: passed. The owner played the HTML prototype and said "Yes, start M1". They didn't answer the side questions (bag trip feel, favourite dino powers, the GitHub repo), so those carry to Gate B.

**Prototype sim (2026-12-02)** (5 seeds, 7 h each, test bots only; `prototype/sim.js` in the game
repo):
- First fossil 1 s, a find every ~2 s early, first sell 1-21 s, first shovel 48-84 s, first egg
  found 13-78 s, first dino 21-91 s.
- First rebirth 2.3-5.4 min, the kept spike after it 5-7 min, Jurassic reached 2-5.5 min.
- Wide Shovel 11-18 min, Jackhammer 42-62 min, Big Scoop 65-109 min, Drill 100-198 min, the Lost
  Valley crack 4.1-5.7 h, second rebirth 22-47 min.
- Bag stints ~45-72 s fresh and ~95-154 s mid.
- Coins per minute rise with every era (x1, the era's own shovel and bag): 110 / 240 / 900 /
  3,700 / 19,000 / 130,000 / 450,000.
- Three near misses: one seed's Jackhammer at 62 min (target <= 60), one lucky-pet seed's Drill
  at 100 min (target >= 120), one seed's mid stint at 154 s (target <= 150).

## 7. Risks
| Risk | Early test |
|---|---|
| Is the dig verb fun? | Gate A plays the feel first (glints, choosing tunnels, dinos digging) |
| 12 sites of block Parts lag phones | An M1 spike with a part-budget check per site; fallback: only your own site's deep blocks are drawn, others see a fenced shaft; phone test at Gate C |
| Bag trips feel like chores | Free instant lift (<= 6 s overhead asserted), the Pterodactyl's Carry, the Sell Anywhere pass |
| Camera in tunnels | 6-stud blocks, a 14-block-wide site, Invisicam |
| Dino powers break balance | Every power is config, and the bots simulate them |
| Too close to another digging game or a dino dig game | A different loop (sell and collect), dinos with powers; the drift check reviews names |
| Nobody finds the rebirth | A guide step plus a pulse until the first rebirth; the naive bot |

**The one-shot experiment (from 2026-12-02):** after Gate A the owner asked to see whether AI can build the rest
with little or no human in the loop. The run skips Gate B. The AI playtester stands in for the owner's playtest, and
every judgment call is logged in `docs/handoff.md`. The owner's only steps are publishing once per milestone and
the batched list at the end ([[Working with the Owner]]).

**M1 (2026-12-02):** four builders worked in parallel worktrees (digsite, museum, gear, checks), then liveops
content. On master, 1,750 Lune checks pass. The Lune port of the prototype runs 32 bot milestones with 0
differences from the HTML sim. The StudStart smoke runner passes 17/17 features in Studio.

**The M1 AI playtest** (Sonnet, its own Studio copy) timed the first fossil at 0:12, the first sell at 2:25 and the
first shovel at 3:00. It found no Lua errors. It did find six problems:
- a found egg had no visible moment, although the funnel logged it;
- the sell card closed before its Buy button could be pressed;
- the Starter Pack popped up on the first bag-full;
- the depth bar collided with the DIG button on a phone;
- nothing said "hold the mouse";
- the bottom of the world ended in a silent stop.

**M2 (2026-12-02):** builders for dinos and nests, powers, the guide and rebirth, and UI cues, then two more for the
playtest fixes, all in parallel worktrees. On master, 2,196 Lune checks pass and the Studio smoke passes 18/18
features. 46 item icons (homelab art) were uploaded as group-owned Images with the owner's Open Cloud user key and
all load in Studio ([[Open Cloud Recipes#With an owner-made API key (no Studio needed)]]).

**The M2 AI playtest** found no script errors; all four powers fired, and rebirth and the egg moment worked. Its
findings, all fixed the same day:
- holding the mouse on a dug cell did nothing (it now digs where you face);
- the guaranteed first egg was one column off the straight-down path (moved onto it);
- the hatch card showed only "+50% Coins", not the dino's power (the power line is the hook);
- the sell card's Buy only opened the Shop (it now buys in one tap);
- the Starter Pack popped up right after the first shovel (now about 10 minutes in, above ground, never right
  after a buy);
- the phone bag meter touched the jump button; toasts covered window headers; the guide went quiet at the egg step
  underground.
Not solved: the Lost Valley billboard under the bedrock never rendered in screenshots (a toast covers that moment).

**M3 (2026-12-02):** builders for the compass hub layout, the store pulled forward from M4 (the x2..x64 pass ladder,
Sell Anywhere, Mega Bag, Lucky Digger, the Golden Drill, three 15-minute boosts, the T-Rex Stampede, coin packs scaled
to progress) and a polish pass (Dev panel, the Lost Valley sign as a WorldSign, rack labels), then four more for the
playtest fixes, all in parallel worktrees. On master, 2,916 Lune checks pass and the Studio smoke passes 19/19
features. 20 store icons were made on the homelab (about 21 GPU minutes) and uploaded with the owner's key.

**The M3 AI playtest** found no script errors. Its findings, all fixed the same day and seen in Studio:
- only 2 of 4 running boost timers showed;
- close-up world labels were giant or overlapping (a nest title bigger than the screen, a sign in the pit's drop
  column) ([[Design and Balance Lessons#Labels sized from afar were giant up close]]);
- Shop passes didn't say what they do, tags clipped names, and a tap on a locked ladder rung did nothing;
- "+60000 Coins" was unformatted, and toasts covered the Surface button while the Shop was open;
- a rebirth wiped 65K Coins with no hint to spend first, and the guide pointed at a rebirth the player couldn't afford.
The sell card closing after about 6 s wasn't reproduced; the card now records why it closed for the next playtest.

**M4 and M5 (2026-12-02):** five more builders in parallel: the trailer director (17 shots, red slates, a check that
every caption is true and no shot shows a Robux item), an analytics audit (a save-backed funnel, one list of names, a
check that every Coins change logs), the paid-random policy (one fail-closed lookup gating every flagged item), the
launch docs (content rating, store page, a names drift check) and the store art (an icon and 4 thumbnails, free on the
homelab, no text). The player-facing name is **Dino Dig Down** (`docs/m5/name.md`: "Dig for Dinos!" owns the niche,
so names one word from it were out). On master 3,473 Lune checks pass and the Studio smoke passes 20/20 features. What
is left is the owner's batched list: publish, listen to the sounds, a yes to create 28 store items off sale and to
apply the store page, the rating clicks, recording the trailer, and launch.

**M6: the owner's playtest (2026-12-03):** the first human playtest of the Roblox build (place version 7). The
critique, one line each:
- The shovel stand and the bag stand share one model, so they can't be told apart.
- Z-fighting where the dig-site rims meet the ground.
- The world is empty: no shrubs, buildings or backdrop.
- The AFK area doesn't fit the theme; wanted a sifting sandbox to practise digging, with the mini games
  only a button inside it.
- The map layout is poor: the nests are spaced apart and a corner site is a long walk from the hub; a Shop
  teleport would help.
- The museum and the stands are primitive models.
- The left-nav buttons (Fossil Book, Menu, Shop) share similar colours.
- No hand-holding at the very start of the game.
- The shovel and bag shop menu is tight.

Decisions: **art route** = detailed Part builds in code for the museum, stands and nests, plus organic props
(shrubs, cacti, rocks, a skeleton) from Roblox's AI mesh generation, trialled on one prop first, with Parts as
the fallback; **layout** = the 12 sites in a horseshoe round a compact hub, a top-bar Shop teleport, and the
three nests side by side. The fixes are being built now, one lane per branch (`m6-*`). The rules are on
[[World and Level Layout]], [[Juice and Feel#No z-fighting]], [[3D Models and Meshes#Hero models need detail early]],
[[UI and HUD Rules]], [[Onboarding and First Minute]] and [[Incremental Simulator]].

## 8. What we'd do differently
- Give every funnel event an on-screen moment in the same build. In M1 the egg was found and logged, but nobody
  could see it.
- Put the guaranteed first find on the default path from the first 3D build, and test it against the spawn point
  ([[Design and Balance Lessons#The guaranteed first egg was off the path]]).
- Show a pet's power everywhere its coin bonus shows, from the first hatch card: when the power is the hook, a card
  with only "+50% Coins" hides it.
- Check every world label from where the player stands next to it, not only from the spawn, in the same build that
  places it.
- Give each store item its own icon when it enters the config: the M3 store shipped with generic StudKit icons until
  the playtest flagged it.
- Make the store art from real Studio captures, even on the free route. Text-only prompts gave art that doesn't
  show the game ([[Launch and Marketing Lessons#Free thumbnails that didn't show the game]]).
- Add the `Store.onSale` switch ([[Launch Checklist]], Phase 1) before writing real store ids. StudStart's template
  treats any real id as sellable, so once the off-sale items got their ids, place v6 showed live buy buttons whose
  prompts would fail. v7 added the switch: one rule, `StoreMath.live` (a real id AND on sale), with a check that
  fails if it flips before launch.
- The one-shot experiment (2026-12-02 to 03): the AI built, tested, set up and published the whole private game
  from a one-line prompt, with Gate A, the one-time setup and one batched yes from the owner. It could not judge
  fun, the sound mix or the art, and couldn't do real purchases or a real phone: those are where the human comes
  back in (DinoDig `docs/experiment.md`).

## 9. Reusable code
| Code (DinoDig repo) | What it does |
|---|---|
| `src/features/dino/shared/SiteGen.luau` | A pure block-content hash shared by client and server, with JavaScript's `Math.imul` ported to Luau (16-bit halves, `bit32`). It lets a prototype's seeded world match in Roblox exactly. |
| `src/features/digsite/shared/DigGuard.luau` | Server checks on a dig request: whole cells, rate plus slack, reach in blocks and in studs, the block is exposed. |
| `src/features/digsite/shared/ShellIndex.luau`, `ShellWindow.luau`, `client/SiteView.luau` | An exposed-shell voxel pit: only blocks that touch air exist as Parts, taken from a pool and drawn by the client. |
| `src/game/shared/GroundCut.luau` | Cuts a flat ground into pieces around rectangular holes (the pit openings). |
| `src/features/digsite/shared/Lift.luau` | A free lift: surface, back to your last spot, or the stop at an era you reached. It skips spots your tool can't dig. |
| `prototype/parity-export.js` + `checks/parity.txt` | A text parity fixture: the HTML prototype writes its hashes, HP, values and costs, and a Lune check compares them. |
| `tools/bots/` | A Lune port of the prototype sim (pacing bot, naive bot, parity). |
