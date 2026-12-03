---
tags: [launch, marketing, ads]
---
# Ads

How to run a Roblox ad test. The results of our tests are in [[Ads Tests]]; how to read them is in
[[Post-launch Playbook]].

## What it is
- Roblox **Ads Manager** has its own billing: a card on the ad account, separate from buying Robux.
- Campaigns are created through the **Ads API** (Open Cloud `ads-management/v1`): campaign
  options, billing accounts, `campaigns:validate`, then create ([[Open Cloud Recipes]]).
- Rule: **confirm the exact amount with the owner first** ("$25: $5/day x 5 days, OK?"). No ad
  spend without a stated yes for that amount ([[Working with the Owner]]).

## The standard first test
| Setting | Value |
|---|---|
| Budget | **$25** = $5/day x 5 days |
| Objective | PLAYS |
| Audience | NEW_USERS |
| Bid | automated |
| Creatives | 3 of the game's thumbnails: the hero + two features (e.g. the boss, the cards) |
| When | right after the game is public |

Record the campaign in the repo's `docs/ads.md` (a table: campaign, id, objective, budget, run
times in UTC, creative image ids, billing account) and add a line to `docs/releases.md` for the
start and the end.

## Reading the results
- Metrics (Analytics Query API): `SponsoredAdsClicks`, `SponsoredAdsImpressions`,
  `SponsoredAdsSpendUsd`, plus the game's own new players, D1 retention, session length,
  purchases and the highly-engaged-player counter ([[Analytics and Data]]).
- Read the first report **about 2 days after the last ad day** (D1 needs the cohort's second day).
- Give the **continue / stop verdict after about a week** (D7 lands), by the rules in
  [[Post-launch Playbook]].

## Strategy
- Small tests before scaling. A "$70 equilibrium" is a community saying, not a rule.
- Expect cheap players (about $0.03 a new player in our tests). Judge the test by **D1 and
  session length**, not by cost.
- Rule: **scale only a game whose retention is good.** Ads can't fix a game players leave.
- **Ads don't open the under-16 gate.** DigPower's $25 test (~744 new players) gave 1 highly engaged
  player of the 100 needed ([[Ads Tests]]). Run a test for retention numbers, not for the age gate.
- A $25 test is a small sample: it separates "clearly fun" from "clearly broken", not the middle.
- One forum report (unverified) says ad traffic can drag down the engagement numbers that
  discovery uses.
- An alt account that made a real test purchase can stay in the game; leaving doesn't hurt the
  algorithm.

> Example: both games ran the standard test; DigPower's result (cheap players, D1 3-6%) and
> HarvestHex's running test are in [[Ads Tests]].
