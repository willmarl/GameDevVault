---
tags: [launch, analytics, live-ops]
---
# Post-launch Playbook

What to do after a game goes public: what to check and when, how to reach a continue / stop
verdict, and how to ship updates. The tooling (the analytics database, the Query API) is on
[[Analytics and Data]]; the numbers to compare against are on [[Benchmarks]].

## Day 0 (launch day)
- [ ] A real purchase on an alt works end to end (prompt, receipt, grant, the item shows).
- [ ] Analytics events arrive: the dashboard's **View Events** panel (charts fill in about 24 h).
- [ ] The owner is off every global leaderboard; a buyer shows on the boards within seconds
      ([[Leaderboards]]).
- [ ] The ad test is created with the owner's confirmed amount ([[Ads]]).
- [ ] `docs/releases.md` has the launch line.
- [ ] **Write the decision rules now, before any data:** the questions and what answer means
      what ("first prestige under 15% of new players: the nudge failed"; "D1 under 5%: fix
      retention before more ads"). Rules written first stop after-the-fact stories.

## Day 1-2
- Daily metrics land 1-2 days late. Pull and report (`python tools/analytics.py`).
- Read the funnel (near real time) for the first-minute drop-off: which step loses the most?
- Read the feedback mailbox (DataStore, one key per UTC day). Don't print senders' UserIds.
- Track the under-16 gate: the highly-engaged-player counter must reach 100 before kids can find
  the game ([[Launch Checklist]], Phase 8).

## Day 7 (the verdict)
Wait about a week after the last ad day, so D7 exists. Then:
1. **Benchmarks, fresh:** the dashboard's grey peer bands (built-in browser, owner signed in) and
   a web search for the latest GameAnalytics Roblox report and Ads Manager benchmarks. Note each
   number's date. **Never judge from memory**: models carry stale, optimistic numbers.
2. **A fresh subagent gives the verdict**, given only the report, `docs/releases.md`, the decision
   rules and the benchmarks, not the build chat (the chat that built a feature wants it to work).
3. Verdict, one of:

| Verdict | When | Next |
|---|---|---|
| Continue | D1 and session time inside or above the peer band; payers exist | Next milestone from the backlog; consider scaling ads |
| Fix retention first | Cheap players but low D1 or short sessions | Fix the first minute and the return hooks; no more ad money until a new test improves |
| Stop | Clearly below the band after a retention fix and a second test | Archive the backlog in the case study; move to the next game |

- Rule: **go / no-go:** don't invest a big new milestone until early data says the game is worth
  it. Small fixes are fine meanwhile.
- Record the verdict and its numbers in the case study and [[Ads Tests]].

## Updates
- Batch changes into one round; the owner publishes every place once ([[Publishing]]).
- Rule: **every publish, ad change or live event gets one line** in `docs/releases.md`:
  `- YYYY-MM-DD HH:MMZ: what changed` (UTC). The analytics tool compares the days before and after
  each line (the day itself is left out). Mark estimated times with `~`.
- Swap the title's update tag for each update with a player-visible feature
  (`[🧪 EVOLUTIONS] ...`) ([[Store Page and Art]]).
- Wait 1-2 days after a change before reading its effect.
- Schedule live events weeks ahead, with real UTC windows ([[Retention and Live-ops]]).
- Prices: let data move them (conversion per item, the dashboard's price testing), not guesses
  ([[Monetization and Pricing]], "After launch").

## Cadence (research, not yet tested by us)
Successful Roblox games update weekly or every two weeks in their first months, with a visible
tag in the title. Start with one update a week while the verdict is "continue".

> Example (DigPower): launched 2026-11-23, four tuning updates in five days (onboarding funnel,
> first-rebirth nudge, top-up prompts, easier second arm), each a line in `docs/releases.md`;
> the ad test showed cheap players and weak D1 ([[DigPower]], [[Ads Tests]]).
