---
tags: [case-study, monetization, pacing]
---
# DigPower - Catalogue and Pacing

The numbers behind [[DigPower]]. The rules they follow are in [[Monetization and Pricing]] and
[[Economy and Balance]]; the genre targets are on [[Incremental Simulator]]. Sources in the repo:
`docs/pricing.md` (every price with its reason), `docs/robux-ids.tsv` (ids), `docs/balance.md`
(every tuning round), `Config/Store.luau`, `Config/Limited.luau`, `Config/Pacing.luau`.

## The store: 50 items (prices set 2026-11-22, live 2026-11-23)
The owner left pricing to the agent, except the R$ 4 / 9 / 17 Strength ladder and x2 Wins at 72.
Price rules used: ends in 9 from R$ 19 up; a cheap first buy in every area; ladders cheaper per
unit; an expensive anchor; nothing random sold except wheel spins.

### Passes (12)
| Item | R$ | Note |
|---|---|---|
| x2 Strength | 4 | the near-free first buy that turns a player into a payer |
| x4 Strength (needs x2) | 9 | |
| x8 Strength (needs x4) | 17 | |
| x16 Strength (needs x8) | 39 | price roughly doubles a step |
| x32 Strength (needs x16) | 79 | |
| x64 Strength (needs x32) | 149 | only the highest pass counts: the ladder tops at x64 |
| x2 Wins pads | 72 | the owner's number |
| Emerald Node (x9 training) | 65 | Practice Pit ladder |
| Ruby Node (x18) | 149 | |
| Void Amethyst (x36) | 299 | |
| Prism Heart (x100) | 799 | the anchor |
| +2 Pet Slots | 99 | genre standard |

### Boosts and consumables
| Item | R$ |
|---|---|
| x2 Strength, 15 min | 25 |
| x2 Wins, 15 min | 25 |
| x2 Luck potion, 15 min (rare-pet odds) | 25 |
| Insta-Break, 10 s (the cheapest "wow"; buying again extends it) | 19 |
| +25K / +250K / +500K XP (refused at the Level cap) | 15 / 79 / 149 |
| Skip Rebirth (was 45; a fixed price is a big win late, but each rebirth still resets) | 49 |
| +50 Pet Storage (repeatable to 300 slots) | 49 |

### Packs scaled to progress, spins, trails
| Item | R$ | Gives |
|---|---|---|
| Small / Medium / Large Win Pack (BEST VALUE) | 29 / 129 / 449 | 20 / 120 / 750 trips of your best pad (min 100 / 500 / 5,000 wins); R$ 1.45 / 1.08 / 0.60 a trip |
| Small / Medium / Large Ore Pack (BEST VALUE) | 29 / 99 / 299 | a fifth of / one / four of your next Tech Tree hex (min 25 / 100 / 500 Ore) |
| 1 / 3 / 5 / 10 Spins (BEST!) | 19 / 49 / 79 / 149 | R$ 19.0 / 16.3 / 15.8 / 14.9 a spin |
| Leaf / Ocean / Amethyst / Gold Trail | 29 / 49 / 99 / 149 | x2.5 / x3 / x3.5 / x4; also earnable for 4K / 15K / 60K / 250K wins |
| Rainbow Trail (Robux only) | 249 | x5, still below the earnable Starlight Trail (x6) |

Ore Packs are sized in "your next hex" because Ore buys nothing but hexes: the unit grows with the
tree, and the Shop can show the real number. They're offered only while the tree can use them
(not before the first rebirth, not once your Ore covers every hex left). Owning a trail again
gives spins or boosts instead. Spins grant a fixed reward where paid random items are restricted.

### Gifts (same price as the pass)
GiftStrength2 / 4 / 8 / 16 / 32 / 64 and GiftDoubleWins, one product per pass (ids in the
repo's `docs/robux-ids.tsv`).

### Limited excavators (global stock, one per player, two featured at a time)
| Excavator | Strength | Stock | R$ |
|---|---|---|---|
| Founder's Excavator (+ Founder title) | x24 | 500 | 149 (was 499) |
| Magma Maw | x150 | 2,500 | 399 |
| Venom Drill | x150 | 2,500 | 399 |
| Glacier Fang | x160 | 2,000 | 449 |
| Thunderjaw | x175 | 1,500 | 499 |
| Sunforge Titan | x200 | 1,000 | 699 |
| Abyss Reaver | x225 | 750 | 799 |

The Founder's at R$ 499 lost to Magma Maw's x150 for R$ 399, so it became the cheap
early-supporter collectible. All limiteds beat World 2's best earnable excavator (x125). The
featured pair usually puts a cheaper one next to a pricier one.

### What to watch after launch (written before launch)
- The R$ 4 pass's conversion: no buys at all means a visibility problem, not price.
- If the Large Win Pack outsells the Medium, the Medium is too close to it.
- A limited that sells out in hours gets more stock or a higher price next rotation.
- Heavy Skip Rebirth buyers: consider a cap per day.

## Pacing: the bot and the targets
`lune run tools/pacing` plays three profiles for 24 h of game time in about 15 s: **active** (30%
parked at the Practice Pit), **afk** (60%) and **spender** (owns x2 / x4 / x8 Strength, R$ 30).
Every profile claims the daily and spins whenever it can; a session is 30 min, two a day. What-ifs
run from the command line (`lune run tools/pacing Rebirth.BaseCost=700`); the seed override is
`Pacing.Bot.Seed=N`. `lune run tools/check` runs a fast version.

| Target (`Config/Pacing.Targets`) | Window | Measured (active, seed 12345, after 2026-11-28) |
|---|---|---|
| First wins | <= 15 s | 12 s |
| First excavator upgrade | 30 s - 2 min | in window |
| First rebirth (10 wins) | 2 - 5 min | 2m 55s |
| 2nd arm, kept (after the easy rebirth) | 4 - 9 min (AFK 11) | 7m 38s |
| First trail | 5 - 30 min | 15m 45s |
| Second rebirth | 15 - 30 min (AFK 40; was 25 - 45) | 20m 2s |
| Longest wait for a new mine zone | <= 2.2 sessions (AFK 3.5) | in window |
| World 2 unlocks | 4 - 6 h (AFK 8 h) | 4h 6m |
| First hex after the tree unlocks | <= 15 min (AFK 20) | in window |
| World 2's pit floor | 12 - 24 h | 12h 37m |
| The whole Tech Tree | >= 12 h | in window |
| World 1 never out-earns World 2 per minute | <= x1 | passes (closest x0.50) |
| Pit XP vs digging, per second | x0.5 - x0.7 | AFK profile x0.71 (the one standing miss) |

Result: 31 of 32 targets pass. The targets came from a genre research file (FlyHigher
`docs/research.md`) and the plan.

## Balance history (one line per round)
- **The prototype's numbers finished the game in ~30 min:** the reason the bot exists.
- **Win pads:** 1, 3, 7, 15, 30, 50, 75, 100, 150, 250, 400 wins across 11 zones, then World 2.
  The owner timed two zones and found the ruby zone paid faster than the golden one despite fewer
  wins per pad (11-22): wins per minute must rise with tier, so the bot now prints every pad's
  rate (`--rates`). The first layer was too much work for 1 win, so every zone got narrower.
- **Rebirth ladder:** 10, 150, 500, then 1925 x 3.5^n rounded (1,900, 6,700, 24K, 83K, 290K).
  The second rung was 300 until the owner found the stretch slow on 2026-11-24 (22m 47s instead of
  28m 35s); the third rung (500) was added the same day because 150 to 1,900 felt jarring.
- **Round costs (11-22):** `Economy.niceRound` to 2 significant figures (every rung moved less
  than 3%); `Format.short` and `Format.precise` show whole numbers with a comma under 10,000
  (`1,900`, `1,234.5`) and suffixes from 10,000 (`10K`, `12.5K`).
- **The bot's code:** `tools/pacing.luau`, `tools/lib/PacingSim.luau`, targets in
  `Config/Pacing.luau`; it spends like a kid (at most ~20% of income on crates, the next tier when
  it can).
- **The 2nd arm (11-28):** levels 1-9 cost 5, 10, 15 ... 45 XP, so Level 10 is 225 XP (was
  1,110). No level costs more than before, so saves only go up. The kept arm moved from 15m 43s to
  7m 38s. Live LevelReached had shown Level 10 at 18-19 min, with ~80% of players leaving before
  the first rebirth and a ~7 min average session.
- **Levers:** rebirth base cost, zone HP and widths, pad wins, tier multipliers, the square-root
  arm exponent, the level cap per rebirth.
