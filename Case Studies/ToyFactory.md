---
tags: [case-study, game]
status: in progress; Gate A passed 2026-12-02, M1-M4 built, re-themed to a gold rush at Gate B (2026-12-12), Gate B replay pending
---
# ToyFactory

## 1. Summary
A [[Factory and Automation]] game on a tycoon-plot shape ([[Tycoon and Idle]]): each player
builds a toy factory on their own plot (miners on resource nodes, belts, smelters, assemblers),
sells toys for Coins and delivers crates to a plaza Order Board to unlock the next tech tier.
The hook is the **Build-Off**: a 10-minute timed challenge where everyone gets the same nodes and
kit, scored by steady output per minute, paying **Gold Stars** (earned only, never sold) for
cosmetics. Started 2026-12-02 from the owner's pitch (mechanics referenced from Factorio,
Satisfactory, shapez, build battles, WoW honor points and action-RPG seasons; nothing copied).

Working titles (final at Gate D): Toy Factory Tycoon, Playroom Factory, Wind-Up Works.

**Re-themed at Gate B (2026-12-12), owner:** "i just had another toy related game BuildMarbleRun, can instead change theme to western like california gold rush, can still keep train". It is now a gold-rush works (working title Gold Rush Works): Iron, Timber, Gold and Copper Ore become plates, planks, gold dust and coils, then sluice boxes, mine carts, steam drills, locomotives and gold dredges; the Build-Off is the Showdown. Only display names changed; ids, saves and analytics kept the toy names. The T2 shared-toy-brand decision below is dropped (see [[Owner Preferences]]: one theme per game).

### Owner decisions (2026-12-02)
| Question | Answer |
|---|---|
| Wipes | **W1**: home factories never wipe; 2-week seasons reset the Build-Off ladder, rotate challenges and carry a season pass |
| Camera | **C1**: free 3D walking; build mode tilts to a top-down grid over the plot. **Changed 2026-12-02 (before Gate B), owner:** "i dont like how when building it fixed top down view, i want it be free form camera". Build mode now keeps the free camera, snaps to the grid, and shows a translucent blue (can place) or red (can't) ghost |
| First version | **V1**: home factory and Build-Off together (one shared build system) |
| Fantasy | **F1**: a tiny wind-up toy in a giant playroom |
| Theme overlap | **T2** (asked because [[BuildMarbleRun]] is also tiny toys on a play mat in a giant bedroom): keep the playroom and treat both games as one "toy world" brand: shared art and props where they fit, cross-promotion through the studio group. Accepted cost: the two store pages look alike, so the thumbnails lead with what differs (belts and machines here, marble runs there) |
| Art direction (Gate A) | **A with C accents**: glossy moulded toy plastic with studs and primary colours; crayon-box colours on trims; the Gold Star is the one fully crayon item so it reads as special (game repo `docs/art-direction.md`) |

How the pitch got its shape (useful for any co-op builder): a Rust-style shared world doesn't
fit Roblox's many small servers and favours whoever came first, so it became per-player plots in
a shared server with co-op build permission. Defense bots were dropped to keep the game about
building. The "wipe" appeal (a fresh start, everyone even, an event day) moved into the timed
challenge and the seasons, so no one loses their factory.

## 2. IDs and repos
| What | Value |
|---|---|
| Repo | `<workspace>\ToyFactory`, private GitHub `willmarl/ToyFactory` (branch main) |
| Plan | the approved `/plan-roblox` plan, copied to `docs/plan.md` at M0 |
| Prototype | `prototype/index.html` (one file, `window.ToyFactory`, headless bots); results `prototype/sim-results.md` |
| Art direction | `art/concepts/contact-sheet.html` |
| Universe / place | not created yet (Gate C) |
| Icons | 76 group-owned Images (group 1036171636), ledger `art/icons/uploads.json`, uploader `tools/upload/upload.py` |
| Store | all ids 0 until launch |

## 3. What we built vs the checklist
Against [[Genre Feature Checklist]] (plan state, 2026-12-02; nothing built yet). MVP rows:
group reward, friend boost (+10% home Coins, max 5, never in the Build-Off), favourite prompt,
leaderboards (Coins earned, Top Spenders, season best Build-Off), feedback mailbox, in-server
matchmaking, juice rows, sub upgrades (machine Mk tiers, belt speeds), tech tree (Order Board),
account level (no stats), offline production, plot ownership, owner dev skip, result screen,
top TP buttons, x2 -> x4 Coins, top-up, cosmetics, season pass, starter pack, free x2 after
10 min, daily, quests, and the new rows (build mode, item sim as data, co-op permission, timed
challenge with stars, seasons).
N/A: rebirth (nothing wipes), pity and paid random items, big roster, run length modes, free spin.

## 4. Decisions and why
- **Build-Off 10 min, not 15:** Roblox sessions are short; it's a config number.
- **Score = steady output over the last 2 minutes,** so a layout that has settled wins, not a burst.
- **Star thresholds (1-3) work solo,** so a 6-player server never leaves the mode empty; live
  matches add placement stars. Cross-server matchmaking is post-launch.
- **Gold Stars are never sold:** an earned-only currency is what makes its cosmetics worth showing.
- **Nothing paid applies in the Build-Off:** passes and boosts are home-only.
- **One place, 6 plots a server,** the arenas at the plaza edge.
- **Items are data on a ~5 Hz server tick,** drawn by clients near the camera; one pure
  `FactorySim` module shared by the server, the scorer, the offline estimate and the bots.
- **Offline production:** 50% of the saved steady rate, up to 8 h. M3 retune (balance review): one
  absence is also capped at about the next big buy (the next ring, else the next Mk tier), kept
  between 15 and 45 min of income; the free pay stops at half the cap and the paid x2 pays it
  again, so the x2 is always a real double and a night away never beats an hour of play. The
  saved rate counts passes only (no timed x2 or friend boost).
- **Late Coin sink = Gold (Mk4) machine tier,** not cosmetics: it is the only sink that turns Coins
  back into Order progress, so x2 still matters at Tier 4, and it needed no save change.

## 5. Numbers
Planned prices (R$, all ids 0 until launch): Starter Pack 49; x2 Coins 149; x4 Coins (needs x2)
249; VIP 349; bundle anchor 749; Speedy Wind-Up 129; +3 blueprint slots 79; Coin packs
29 / 99 / 399; x2 Coins 30 min 39; Offline x2 29; Toy Box Pass (2-week season) 149; Robux skins
49-199; private server 49 a month.

Pacing targets: first machine under 10 s, first sale under 60 s, first tech 3-5 min, tier 2 at
20-30 min, tier 3 at 2-3 h, tier 4 at 8-12 h; a new player's first Build-Off earns 1 star.

## 6. Results
**M1 factory core, done 2026-12-02** (no players yet; numbers from checks and AI playtests):
- 2196 Lune checks; 47 planted bugs (mutants) all caught; parity with the HTML prototype exact
  (0.0000 over 20 cases).
- The checks writer found 8 real base bugs (bridge capacity and stranded tunnels, a mixed-belt
  Shaper, the mirror's Coins rate and Build-Off kit, the rejoin refund, the blueprint cap) before
  any player could.
- Pacing for a bot that follows only the guide's hints: first Miner 0:08, first sale 0:19, first
  tech 4:18 (target 3-5 min).
- Perf: server tick about 0.07 ms a plot; the client item pass 0.03-0.04 ms with 2,400 items; phone
  fps is unmeasured until Gate C.
- It took four AI playtests and four fix waves before a new player could reach the first tech by
  sight alone (see section 7).

**M2 Build-Off, built 2026-12-02:** 2934 checks, 82 mutants; weekly rotating challenges with
star thresholds from a calibration bot; a live match needs 2+ players who each earned a star.

**M3 home progression, built 2026-12-02** (run alongside Gate B at the owner's word):
- Plan size reached: 12 pieces, 20 recipes, 11 Orders; Mk2 / Mk3 / Gold tiers with an Upgrade
  tool; Orders window and plaza board; x4 pass, income-sized packs, the offline cap; TP buttons,
  toy train, feedback mailbox.
- 4143 checks, 140+ mutants, parity exact. Pacing on every target: Tier 2 23:28 (x2 Coins 23.6%
  sooner), Tier 3 2h04, Tier 4 9h45 (x2 23% sooner); the guide bot's longest wait 2:58.
- The AI playtest found no blockers and no script errors; 3 should-fixes (chips off the window,
  board text behind its own part, a stale hint) and 8 nits, fixed in one wave.

**M4 meta + live-ops and the Gate B fixes, built 2026-12-08..12** (moved PCs mid-gate via a
`docs/where-we-left-off.md` note and the private repo):
- Cosmetics with a Gold Star shop, 2-week seasons with a 30-tier pass (R$ 149, ~5.4x value),
  account level, Season Best board; the owner's Gate B build notes (no auto-facing, ghost aim
  arrow and target tile, distinct remove / upgrade modes, Buy land button).
- Removing auto-facing dropped simulated first-timers with a Yo-Yo Rush star from 16 to 13 of 20.
  An in-match "Your line isn't scoring" hint (traces back from the Score Bin, names the first
  broken piece) brought it to 15 of 20 without lowering the bar; the misses are slow finishers.
- The M4 AI playtest found 5 real issues the checks didn't (a ghost-vs-click tile mismatch at
  low camera angles, selected pieces removed by the X toggle, a click-drift buying a second
  piece, guide and tip disagreeing, "Buy land" shown far too early) plus clipped labels; one
  fix wave of 3 builders + a docs fixer, then a Studio check that caught 2 more (a floor arrow
  buried inside belts, the recipe picker not hiding the hint card).
- 5,858+ checks, 0 failed; ~300 mutants, all caught.

**M5a re-theme + the owner's 7 Gate B notes, 2026-12-12** (game repo `docs/handoff.md` M5a): tiles 4 -> 6 studs, 2-3-tile gold-rush rigs whose linkages a check proves mesh, a parts stock bought in the Shop, a whole-kind Upgrades tree replacing per-piece upgrades, hover stats, a DigPower-style gold chest for the group reward, 76 uploaded icons. Built by 6 parallel builders then 3 fix waves from two real-input AI playtests; 6,586 checks, ~320 mutants all caught. Pacing bots: first tech 3:51, Tier 2 21 min; a real-input AI new player first took 17:40 to the first tech (hidden first tile, one Smelter capping a 70-plate Order while the guide asked for Miners), fixed to a fitted 6:10.

## 7. What we'd do differently
- **Write the first-loop guide and draw the resource patches in the first wave, not after the
  playtest.** The first AI playtest sat at 0 Coins for 4 minutes: nothing showed where to mine or
  which way belts and Miners point. For a builder game the "where do I start" layer is part of the
  core, not polish ([[Onboarding and First Minute]]).
- **Facing is the hard part of grid building on touch.** Three waves went to it: drag-laid belts,
  a Miner's default facing, and a drag's last belt beside the target. Auto-facing (machines turning
  to a belt laid beside them) was then **removed at Gate B at the owner's word: the player's
  rotation always wins**, shown by a ghost aim arrow and target tile instead. That left more
  first-timer lines facing the wrong way, which an in-match "Your line isn't scoring" hint fixed.
  Plan the facing rules and the stuck-line hint up front for any belt game.
- **Test the guide with a bot that uses the real input rules.** The guide bot first planned
  ideal routes and passed while the AI player rerouted; it now releases drags through build mode's
  own `release` function.
- **Run the balance review before the late-content builder starts.** In M3 it ran alongside, so
  the sink and offline notes had to be sent to builders mid-run and a separate builder fixed the
  offline rules.
- **A content builder told to stay out of other features leaves the integration broken.** Two new
  machines made the hotbar 11 slots and broke 7 checks in buildmode, guide and plots; a follow-up
  builder did the UI. Plan the integration step (or give the content builder those files) up front.
- **The mutant tool had blind spots:** checks that loaded UI modules from `src/` instead of the
  mutant's copy could never fail, and a check that crashed counted as a catch. Both fixed in M3;
  worth checking in any StudStart game's mutant runs.
- **Give the checks writer a written contract and let it disagree.** For the hint, the builder
  and the checks writer worked from the same 2-function contract in parallel; the checks writer's
  disagreements found a real bug (a missing input pointed at a working belt) and forced an
  explicit rule for several faults at once.
- **Free-camera grid building needs the click to use the ghost's tile,** not a fresh ray on
  release: at a low camera angle a tile is ~13 px tall and the mouse drifts into the next one.
- **The playtester's "button did nothing" was the click offset again** (also HarvestHex): it cost a
  fix round. The rule is now in the [[AI Playtester]] page.

- **Make the pacing bot play at a real player's pace.** The guide bot reached the first tech at 4:06 while a real-input AI new player took 17:40: the bot knew where the first tile was, laid belts instantly and saved for a Smelter the fresh save already had. A `real` pace profile fitted to the playtest (react 10 s, 15 s to find a tile, 1.5 s per belt tile) now runs beside it.
- **Tall models break floor-ray picking.** When machines grew 2-3 tiles tall, clicks on them hit the tile behind; pick against a per-piece box from floor to model top.
- **A gate on a hint must fit the first line a beginner builds.** The stuck-line hint needed 4 pieces; a first Showdown line has 2, so it never showed. Studio's fast mode used 1, which hid it.

## 8. Reusable code
- `tools/upload/upload.py`: group-owned Image upload via Open Cloud with a sha256 ledger, moderation check and a Luau id-table writer.
