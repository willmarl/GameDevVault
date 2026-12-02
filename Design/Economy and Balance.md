---
tags: [design, balance]
---
# Economy and Balance

Don't tune by playing. Write the economy as data and formulas, build test bots that play those
formulas, check them against targets, and show every number so it reads well.

## Economy basics
- List every **source** (what pays a currency) and every **sink** (what spends it). Each
  currency needs both, and each source is an analytics event ([[Analytics and Data]]).
- Few currencies: one main currency, plus one per meta layer at most. Each gets a unique icon
  ([[UI and HUD Rules]]).
- All bonuses meet in **one multiplier stack** (tiers, pets, passes, meta upgrades), so a
  balance pass changes one place ([[Architecture]]).
- Keep tunables in config (zone data, costs, curves, caps): a reference table per ladder
  (tier, HP, size, reward) beats numbers scattered in code.
- Reward data can be hand-picked; players (mostly kids) don't min-max
  ([[Core Loop and Session Design]]).

## The pacing method
1. **Test bots play the real formulas**: the same pure modules the game runs, under Lune.
2. Targets live in config; the bot run checks them and fails loudly.
3. Profiles: an active player and a mostly-idle one; several seeds; a fast mode inside the
   check harness, the long runs (24 h of play) separately ([[Testing]]).
4. The bot spends like a kid: a small share of income on random rolls (about 20%), the next
   tier as soon as it can.
5. Tune one lever, rerun, read the table.
6. **Update the bot in the same change** as any new multiplier, currency, world or mode. A stale
   bot gives confident wrong answers.

### Two bots, not one
- **The scripted bot** plays well and checks the pacing targets.
- **The naive bot** does only what the on-screen guidance and the most visible button say (it
  reads the same pure guide module the HUD uses) and logs every stall over 60 s. If it stalls, a
  new player will too ([[Onboarding and First Minute]]).

### Prototype parity
When a game starts as an HTML prototype with a headless sim, the Roblox bot must reproduce the
prototype's results (same deaths, levels and earnings at the same meta). A gap means the port
drifted. **Parity needs 5+ seeds and a band:** one seed can range 10-31 minutes, so report the
spread, not one run.

### Measure what the player keeps
A bot can log a milestone that a lucky reward or a reset takes away. Mark milestones after any
reset, run once with no lucky rewards, and compare with the live funnel.

### Check the caps before the curves
Before tuning difficulty curves, check whether a cap (enemy count, spawn rate, drops) is already
full for a strong build. When it is, tougher curves add no pressure (and can make runs longer):
change the cap or the mix instead.

## Shape rules
- **The reward rate rises with the tier.** Check per-minute earnings at every tier: a later tier
  that earns less per minute than an earlier one is a bug, even if its single reward is bigger.
- **Smooth price curves.** No jump of more than a few times between neighbouring rungs (150 to
  1,900 felt jarring). Cut a slow early rung after live play.
- **The first power spike comes early** and is one the player keeps.
- **A live re-balance never takes progress away.** Make early levels cheaper without making any
  level cost more than before, so existing saves only go up.
- Bonuses must be big enough to feel: "x1.1" doesn't sound worth buying. Incremental games use
  steps of 0.5 or doubling ([[Incremental Simulator]]).
- A difficulty or pacing question for the owner is about the player's experience ("a
  no-upgrade run reaches 30:00 2 times in 7"), and pacing bots are called "test bots (they only
  measure balance, never in the game)".

## Showing numbers
| Rule | Do | Don't |
|---|---|---|
| Round every formula cost to 2 significant figures | 10, 300, 1,900, 6,700, 24K | 1.92K |
| No K under 10,000 | `1,900`, `9,999` | `1.9K` |
| Suffixes from 10,000 | `10K`, `12.5K`, `1.2M` | `10000` |
| Progress bars show decimals when gains are small | `267.02K / 649.11K` | `17/80` that never moves |
| Trim trailing zeros | `123` | `123.00` |
| Play time | `24m / 1h` | `1440s` |
| Robux prices | end in 9 from R$ 19 up ([[Monetization and Pricing]]) | |

- Rounding moves each rung under 3%; round in one shared function and format in one shared
  module.
- If passes form a ladder (x2, x4 ... x64), say how they stack ("only the highest counts").
- Enforce every number rule with checks (rounded costs, formatter outputs), so a re-balance
  can't bring "1.93K" back.
- Pop-up style and placement: [[Juice and Feel]], [[UI and HUD Rules]].

## What to measure per genre
| Genre | Pacing metrics (targets on the genre page) |
|---|---|
| Incremental simulator | time to first reward, first upgrade, first prestige, kept power spikes, new zone, next world |
| Roguelite survivors | run length by meta level, deaths, level reached, boss reach rate, earnings per run |
| Obby | stage clear rate, time per stage, quit points |
| Tycoon / idle | time to each machine, offline vs active income |
| Tower defense | wave clear rate by loadout, economy per wave |
| Shooter | time to kill, match length, spawn-to-fight time |

See [[Genre Index]] for each genre's numbers.

## After launch
Pacing guesses are replaced by data: D1/D7 retention, session length, where players stop, what
they buy, time to key levels ([[Analytics and Data]], [[Post-launch Playbook]]).

> Example (DigPower): prototype numbers finished the game in ~30 min, so a pacing bot came
> first. The scripted bot knew to rebirth and hid that only 9% of players did. It logged the
> 2nd arm at 2 min from an averaged wheel payout, but the arm players kept came at 16-19 min.
> Code: `tools/pacing.luau`, `Config/Pacing.luau`, seed override `Pacing.Bot.Seed=N`,
> `Economy.niceRound`, `Format.short`. See [[DigPower - Catalogue and Pacing]].
>
> Example (HarvestHex): parity on 3 seeds swung to a different answer on 9; four late-game
> difficulty levers did nothing while the foe cap was full. See
> [[HarvestHex - Monetization and Pacing]].
