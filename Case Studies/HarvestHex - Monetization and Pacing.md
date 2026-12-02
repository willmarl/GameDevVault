---
tags: [case-study, monetization, pacing]
---
# HarvestHex - Monetization and Pacing

The numbers behind [[HarvestHex]]. The rules they follow are in [[Monetization and Pricing]],
[[Monetization by Genre]] and [[Economy and Balance]]; the genre's targets are on
[[Roguelite Survivors]]. Sources in the repo: `docs/robux-ids.tsv`, `docs/m4/pricing.md` (every
price and its reason), `docs/handoff.md`, `Config/Store`, `Config/Match`, `tools/pacing`.

## The store: 36 items, live 2026-11-29
The owner left the prices to the agent ("do all the mobile game microtransaction psychology").

| Kind | Item | R$ |
|---|---|---|
| pass | x2 Grain | 49 |
| pass | x4 Grain (needs x2) | 89 |
| pass | +50% XP | 79 |
| pass | Extra Card | 129 |
| pass | +2 Pet Slots | 99 |
| pass | +50 Pet Storage | 49 |
| pass | Golden Combine (the anchor: +25% speed, x1.5 Grain, a gold trail) | 799 |
| product | Starter Pack (one time, 48 h) | 99 |
| product | Head Start (+4 levels) | 29 |
| product | x2 XP Boost (15:00) | 29 |
| product | 5 Rerolls (FIRST BUY) | 9 |
| product | 1 / 3 / 10 Spins (10 = BEST VALUE) | 19 / 49 / 149 |
| pack | Grain Sack / Cart (GREAT DEAL) / Silo (BEST VALUE, "+45% more Grain") | 29 / 99 / 299 |
| hat | Cowboy Hat / Sun Bonnet / Hard Hat / Beekeeper Veil / Bucket Hat / Scarecrow Sack (shortcuts; each can be earned) | 29 / 49 / 79 / 99 / 129 / 199 |
| revive | Revive, 1st / 2nd / 3rd in a match | 19 / 39 / 79 |
| unlock | Unlock Skip small / medium / large | 29 / 49 / 99 |
| gift | one per pass at the pass's price: x2 Grain, x4 Grain, +50% XP, Extra Card, +2 Pet Slots, +50 Pet Storage, Golden Combine | 49-799 |

Premium players get x1.1 Grain, shown as "Premium bonus" with no number.

### How the catalogue got here
- **The plan (11-25):** x2 Grain 49 -> x4 149; x2 XP 79; Extra Card 129; +2 Pet Slots 99; Golden
  Combine 799; Revive 19 / 39 / 79 on the death screen; Head Start 25; x2 XP 15 min 25; 5 Rerolls
  9 (the first buy); Grain packs 29 / 99 / 299 sized from the next Barn costs.
- **M4 (11-26):** Head Start and the XP Boost went to 29 (the ends-in-9 rule); hat shortcuts
  29-199 rising with each hat's Grain price; +50 Pet Storage added; a gift per pass. **The XP pass
  became +50%, not x2:** at x2 the R$ 79 pass alone took a fresh save to 30:00 in 2 of 3 bot runs.
- **M5 (11-28):** three Unlock Skip tiers; never Robux-only (every unlock can be earned).
- **Pricing pass (11-29):**
  - x4 Grain 149 -> 89 (and its gift): at 149, x2 + x4 cost 66 R$ per +100% Grain against x2's
    49, so the ladder got dearer per unit and its BEST VALUE tag was untrue. At 89 the pair costs
    46 per +100%.
  - New: 1 and 10 Spins, and the Starter Pack: 3 Head Starts, 3 XP Boosts, 5 Rerolls, a Grain
    Cart and 3 Spins, a true R$ 331 value (3x); R$ 369 where paid random items are restricted
    (the spins become 3 Grain Sacks).
  - The first Grain pack pays x2, once (applied in the receipt's Update, so a redelivered
    PurchaseId never doubles again).
  - The Starter Pack's 48 h start when the first finished run banks, and only while the pack
    itself is buyable. Its pop-up shows once ever, in the Hub, after the Farmer pop-up and before
    the Daily calendar, closable, never in a trailer shot.
  - The Shop: the Starter Pack as a hero card at the top of Passes (what's inside at the real
    separate prices, the wheel odds), then the passes with Golden Combine first. Sections:
    Passes, Grain, Boosts (spins and odds only where allowed), Gifts.
  - The paid Revive gets an 8 s countdown ring, then "TOO LATE"; the server refuses a new paid
    prompt after 9 s, but a receipt for a prompt opened in time still revives.
  - **MOST POPULAR became GREAT DEAL:** there was no sales data, so the popularity claim was
    invented. Switch back only once analytics show the Cart sells best.
  - Launch blocker found: until the PATCH, the Shop said 89 while Roblox charged 149.

### Edge cases decided
A revive receipt that can no longer revive pays a Grain Sack; a hat receipt for a hat you own
pays its Grain price; a gift whose friend left, for something the buyer owns, pays Grain worth its
price; two Starter prompts opened before the first receipt both grant (the player paid twice).
Each run uses one Head Start token and one XP Boost token from the save.

## Pacing
Test bots are scripts that measure balance; they never appear in the game. The **kite bot**
orbits its home cell; the **naive bot** plays like a new player. `lune run tools/pacing` runs
them; `-- assert` (about 3 min, 10 seeds) fails unless 0-1 of 10 fresh kite runs reach 30:00 and
the naive median death is 2:00-4:00.

### The prototype (11-25)
The first numbers reached Lv 84 with every weapon maxed by 10:00. With the 37-hex map and full
wheat: XP curve `12 + 8L + 2.5L^2`, wheat XP 1/1/2/2 x 0.6, enemy HP `1 + 0.09m + 0.009m^2`,
Grain 0.02 per stalk, boss HP 80K. Perf: 450 foes = 0.5 ms a sim step, ~10 ms a frame.

| Meta | Result |
|---|---|
| Fresh save | dies at ~13:45, Lv 32, ~2,000 Grain |
| Mid (Sharp 5, Hat 5, ...) | dies at ~21:40, Lv 53, ~6,500 Grain |
| High (most maxed) | beats the boss, Lv 70 (in 32 s at 40K HP, so the boss went to 80K) |

### Roblox build
- **M2 parity:** 12:57 vs the prototype's 13:44, Lv 31 vs 32. Later, 3 seeds read 18:26 and 9
  seeds 21:16 with no code change (one seed ranges 10-31 min). After Gate B's packed wheat the bot
  died around 20:20, so parity reads "DRIFT" against the old 13:44 target.
- **M3 foe cap 400 / 1,500:** a fresh save reached 30:00 0 of 7 times (1 of 7 before); a
  10,000-Grain build 1 in 5 (5 in 5 before). Four late-game curve levers had all left the same
  lucky run alive, because the cap was already full.
- **M4 store effects** (kite bot, full match, fresh save):

| Bought | Reached 30:00 | Deaths, level |
|---|---|---|
| nothing | 0 of 3 | 18:04-20:47, Lv 38-43 |
| x2 XP pass (the plan) | 2 of 3 | Lv 79-81 |
| +50% XP pass (7 seeds) | 2 of 7 | the rest 8:52-24:35, Lv 29-68 |
| Extra Card | 0 of 3 | 14:49-24:50 |
| Head Start + XP Boost (R$ 58, one run) | 1 of 3 | 16:30-28:35 |
| Golden Combine + x4 Grain | 0 of 3 | 14:35-22:07, banks 10,757-25,257 |
| everything + Premium (about R$ 1,500) | 2 of 7 | 13:27-29:09, Lv 51-82 |

- **M4 economy:** maxing the Barn costs 198,100 Grain; a run banks a median 3,094 Grain fresh and
  5,961 mid, so about 33-64 matches with no passes, ~32 with x2 Grain, ~16 with x4, ~9 with Golden
  Combine + x4. A maxed solo build in god mode felled 0 Reapers (the lead kept 44-61% HP).
- **Wave B (11-28):** a Scarecrow wave at rate 0.3 from 22:00 (kite bot, seeds 1-20): fresh
  reaching 30:00 6/20 -> 1/20 (median death 23:12), mid 10/20 -> 7/20, high 20/20. Raising the cap
  to 500 also hit the target but meant 32% more Parts on a phone. Fresh Farmer XP per run 258
  (target 180-270); mid Grain per run -14%.
- **M5 balance (11-28),** kite seeds 1-10, god-kite 1-3. Per-mode XP: Quick 1.2, Short 1, Long
  0.75, Classic 1. Elite HP: Quick 0.3, Short 0.3, Long 0.6, Classic 1 (without it no elite died in
  a fresh Short run, so no chest and no evolution). The 8 new weapons were tuned into ±25% of the
  old six (1,150-1,920 dmg/s).

| Mode | God Lv at portal (fresh / mid / high) | Kite survive of 10 (fresh / mid / high) | Median Grain fresh |
|---|---|---|---|
| Quick | 21-24 / 26-28 / 33-37 | 0 / 0 / 10 | 324 |
| Short | 29-31 / 34-36 / 42-45 | 0 / 0 / 10 | 721 |
| Long | 38-42 / 44-47 / 53-57 | 0 / 2 / 10 | 1,877 |
| Classic | 47-58 / 57-61 / 71-79 | 2 / 2 / 10 | 5,459 |

  Naive median death, fresh: Quick 1:08, Short 1:40, Long 2:05, Classic 3:55. Fresh Classic 2/10
  is seed noise (9/60 over seeds 1-60, before and after M5).
- **The hunting Reaper (11-29),** 10 seeds x 4 modes: a maxed kite bot dies 4.2-7.8 s after the
  rise at fresh and mid; high meta with 6 evolutions and 2 Second Winds dies in 6.6-8.7 s and fells
  a Reaper in 6 of 40 field runs. Nobody fells it in the arena. HP 100,000 (was 80,000) x the
  players it could hunt; a hit is 400 x the damage scale, capped at half max HP.

## Match modes and their rewards (`Config/Match.modes`)
The host picks the mode on the Hub pad; a panel on the right shows the 4 modes and this table.

| Mode | Portal at | Match ends | On survival | Beat the Reaper (one kill) |
|---|---|---|---|---|
| Quick | 5:00 | 5:50 | Grain x1 | +500 Grain, +1 Spin |
| Short | 10:00 | 11:40 | Grain x1.25 | +2,000 Grain, +2 Spins |
| Long | 20:00 | 23:20 | Grain x1.5 | +8,000 Grain, +3 Spins, 1 Egg |
| Classic | 30:00 | 35:00 | Grain x2 | +25,000 Grain, +5 Spins, the Reaper Hood (exclusive) |

The match ends at `len + len/6`. The 30-minute script (waves, elites, events, wheat tiers,
toughness, the Reaper's phases) runs on scaled minutes, `m_eff = m * 30 / len`. Boards and best
times are per run, so a Quick win can't beat a Classic best time.

## Unlock goals (M5)
At the start the 6 old weapons, 8 old passives and the Straw Hat are unlocked. Every other item
has a goal; Grain or a Robux Unlock Skip (small 29 / medium 49 / large 99, tiered by difficulty)
skips one, through a pending-choice receipt.

| Item | Goal |
|---|---|
| Corn Cannon | Lv 7 with the Pitchfork |
| Watering Can | Lv 7 with the Fertilizer Cloud |
| Beehive | Defeat 2,000 crows (all-time) |
| Rotten Eggs | 3,000 Grain in one run |
| Lasso | Lv 8 with the Scythe |
| Tractor Tire | Fell 3 Combines (all-time) |
| Pumpkin Mortar | Survive 10:00 (any mode) |
| Lightning Rod | Evolve any weapon |
| Sunflower | Run level 40 |
| Weather Vane | Hold 6 weapons in one run |
| Compost | Eat 50 bread (all-time) |
| Wind Sock | Lv 8 with the Sickle |
| Seed Bag | Lv 8 with the Hay Bale |
| Big Barrel | Defeat 10,000 foes (all-time) |
| Pocket Watch | Survive 20:00 (20 or 30 min mode) |
| Golden Egg | Bank 50,000 Grain (all-time) |

## Hats (the characters, `Config/Hats`)
| Hat | Starts with | Perk | Goal | Grain |
|---|---|---|---|---|
| Straw Hat | Scythe | +10% max HP | (start) | |
| Cowboy Hat | Pitchfork | +10% speed | Survive 10:00 | 1,500 |
| Sun Bonnet | Sickle | +20% pickup radius | Farmer Lv 4 | 2,500 |
| Hard Hat | Thresher Blades | -8% cooldown | Fell 5 Combines | 4,000 |
| Beekeeper Veil | Fertilizer Cloud | +1 armour | Survive 20:00 | 6,000 |
| Bucket Hat | Hay Bale | +10% damage | Farmer Lv 7 | 8,000 |
| Scarecrow Sack | a random weapon | +10 luck | Win a match | 15,000 |
| Corn Cob Cap | Corn Cannon | +10% area | Lv 8 with the Corn Cannon | 3,000 |
| Rain Hat (Sou'wester) | Watering Can | +1 armour | Survive 10:00 with it | 3,500 |
| Bee Antennae | Beehive | +10 luck | Defeat 5,000 crows | 7,000 |
| Chicken Hat | Rotten Eggs | +10% Grain | 10,000 Grain in one run | 12,000 |
| Ranger Hat | Lasso | +10% speed | Evolve the Lasso | 6,000 |
| Trucker Cap | Tractor Tire | +10% shot speed | Fell 15 Combines | 10,000 |
| Pumpkin Head | Pumpkin Mortar | +10% damage | Survive 20:00 with it | 8,000 |
| Storm Hood | Lightning Rod | -8% cooldown | Evolve 3 different weapons | 14,000 |
| Flower Crown | Sunflower | +0.5 HP/s regen | Win a 20 or 30 min match | 15,000 |
| Reaper Hood | Scythe | +5% damage | Beat the Reaper in Classic (no price, goal or skip) | |

The 6 old goal hats keep their own Robux shortcuts (29-199); the new ones use the skip tiers.
Perks are full strength in PVP. A hat's starter weapon is given even while it's locked in the
card pool (the weapon is the hat's identity).

## Farmer Level (the account level)
- **XP per run** (rounded to 5): 10 per minute survived + 1 per 500 kills + 1 per 10,000 wheat +
  50 for reaching 30:00. A bad 4:00 run 40, a new player's run 180-270, mid Barn ~455, maxed ~485.
- **Curve:** 20, 150, 250, 350 for Lv 1-4, then 700 + 450 a level. Lv 2 after any 2:00 run, Lv 5
  on run 3, Lv 10 ~20 runs, Lv 20 ~125, Lv 30 ~320; no hard cap (999).
- **Rewards** (auto-claimed): Grain, eggs, chests with Rerolls, Head Starts, XP Boosts, and two
  hats moved onto Lv 4 (Sun Bonnet) and Lv 7 (Bucket Hat). Old saves got a one-time back-pay
  estimated low (60-85% of what their runs earned).
- Tuned by reusing 40 saved bot matches (`tools/scratch/farmer`) instead of re-running them per
  agent.
