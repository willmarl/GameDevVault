---
tags: [case-study, ads]
---
# Ads Tests

Every paid ad test we have run, with its result. How to run one is on [[Ads]]; how to read the
numbers is on [[Post-launch Playbook]] and [[Analytics and Data]]; dated KPI comparisons are on
[[Benchmarks]].

The first two tests have the same shape, so they compare directly: **$25 = $5 a day for 5 days**,
objective PLAYS, audience NEW_USERS, three of the game's thumbnails as creatives, created through
the Ads API (Open Cloud `ads-management/v1`: `campaigns:validate`, then create) after the owner
confirmed the amount. The ad account is billed to a card, separate from
buying Robux.

| | [[DigPower]] | [[HarvestHex]] | [[SpiritDrift]] | [[DinoDig]] |
|---|---|---|---|---|
| Runs | 2026-11-23 11:24 to 11-27 23:59 Pacific (ended 11-28 07:59 UTC) | 2026-11-29 21:00 to 12-04 07:59 UTC | 2026-12-03 22:52 to 12-05 07:59 UTC ($5/day x 2: **$10**) | 2026-12-04 15:51 to 12-09 07:59 UTC ($1/day x 5: **$5**) |
| Bid | default | automated | automated | automated |
| Creatives | hero, +1 numbers, crate | hero, level-up cards, the Reaper | hero drift, recruit spirits, boss | the dig, the hatch, the Magma Crust |
| Spent | $22.64 | running | running | running |
| Impressions / clicks | ~53.6K / ~1.27K (2.4% CTR) | | |  |
| New players | ~744 (~$0.03 each) | | |  |
| D1 retention | 3-6% | | |  |
| Session length | 6-8 min | | |  |
| Revenue | R$ 392 | | |  |
| Ledger in the repo | `docs/ads.md` | `docs/ads.md` | `docs/ads.md` |  |

## DigPower (2026-11-23 to 11-27)
- **Why:** seed real players for Roblox's recommender, reach the 100 highly engaged players that
  unlock under-16 players (the game read "Ages 16+" until then), and get real retention numbers.
- **Interim (11-24):** $4.63 spent, 10,788 impressions, 206 clicks; the first 100 players' funnel
  showed only 9% did the first rebirth, which started the rebirth nudge.
- **Result (pulled 2026-11-29):** players were cheap; **retention was the weak spot**. D1 3-6%
  sat under the dashboard's peer band (~7-16%), and sessions of 6-8 min under its ~9.5-20 min.
- **Caveat:** the big 11-28 patch (easier 2nd arm, free crates) went out after the ads ended, so
  the ad cohorts played the old version.
- **Verdict:** waiting on the D7 read of the 11-23 / 11-24 cohorts (~12-01 to 12-02; a 12-05 pull
  adds the last cohorts' D7). The owner said more work on the game depends on it. The reading so
  far: don't buy more players until retention improves.

## HarvestHex (2026-11-29 to 12-04)
- **Why:** the same three reasons, for the second game.
- **Report ~2026-12-06** (two days after the end, so D1 is in): `python -I tools/analytics.py
  --since 2026-11-29 pull`, then `report`. Read ad spend, impressions, clicks, new players, D1,
  session length, mode picks, Starter Pack and other purchases, and the engaged-player counter.
- **Verdict to give:** keep going, or fix retention first. Compare against DigPower's row above.

## SpiritDrift (2026-12-03 to 12-05)
- **Why:** retention numbers only, so a smaller test: $10 = $5/day x 2 days (the owner, after seeing that
  DigPower's $25 left its highly engaged counter at 1 of 100, so no ad test opens the under-16 gate).
- **How:** `SpiritDrift/tools/ads/campaign.py` (options, validate, create with `--yes`, get). The game is
  group-owned and a group's ad account pays only with ad credit, so the campaign runs from the owner's
  personal ad account (card). All three ads were APPROVED by the ad review within a minute of creation.
- **Report ~2026-12-07** (two days after the end): the same metrics as HarvestHex. Verdict: keep going or
  fix retention first.

## What the two tests taught
- About $0.03 a new player is the going rate for a $25 PLAYS test on a new game. Judge a test by
  D1 and session length, not by the cost per player.
- A $25 test separates "clearly fun" from "clearly broken", not the middle.
- Ads can't fix a game players leave: scale only after retention is good
  ([[Launch and Marketing Lessons]]).
- An alt account that made a real test purchase can stay; quitting doesn't hurt the algorithm.
- **A $25 test does not unlock under-16 players.** DigPower's ~744 ad players left its highly engaged
  counter at **1** of the 100 needed (the owner, 2026-12-03): with D1 at 3-6%, almost nobody plays long
  enough to count. Don't sell an ad test on the age gate; that needs players who stay.
