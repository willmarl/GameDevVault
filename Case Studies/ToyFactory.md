---
tags: [case-study, game]
status: in progress; M0 HTML prototype (Gate A next), 2026-12-02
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

### Owner decisions (2026-12-02)
| Question | Answer |
|---|---|
| Wipes | **W1**: home factories never wipe; 2-week seasons reset the Build-Off ladder, rotate challenges and carry a season pass |
| Camera | **C1**: free 3D walking; build mode tilts to a top-down grid over the plot |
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
| Repo | local `<workspace>\ToyFactory` (branch main; no remote yet) |
| Plan | the approved `/plan-roblox` plan, copied to `docs/plan.md` at M0 |
| Prototype | `prototype/index.html` (one file, `window.ToyFactory`, headless bots); results `prototype/sim-results.md` |
| Art direction | `art/concepts/contact-sheet.html` |
| Universe / place | not created yet (Gate C) |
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
- **Offline production:** 50% of the saved steady rate, up to 8 h.

## 5. Numbers
Planned prices (R$, all ids 0 until launch): Starter Pack 49; x2 Coins 149; x4 Coins (needs x2)
249; VIP 349; bundle anchor 749; Speedy Wind-Up 129; +3 blueprint slots 79; Coin packs
29 / 99 / 399; x2 Coins 30 min 39; Offline x2 25; Toy Box Pass (2-week season) 149; Robux skins
49-199; private server 49 a month.

Pacing targets: first machine under 10 s, first sale under 60 s, first tech 3-5 min, tier 2 at
20-30 min, tier 3 at 2-3 h, tier 4 at 8-12 h; a new player's first Build-Off earns 1 star.

## 6. Results
None yet.

## 7. What we'd do differently
Nothing yet.

## 8. Reusable code
None yet.
