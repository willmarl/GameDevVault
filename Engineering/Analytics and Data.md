---
tags: [engineering, analytics]
---
# Analytics and data

How to instrument a game, store the numbers and read them. What to decide from them (D1/D7,
verdict rules): [[Post-launch Playbook]]. Dated benchmark numbers: [[Benchmarks]].

The SaaS equivalents: PostHog -> **AnalyticsService** (funnel, economy and custom events;
dashboards in the Creator Dashboard). Sentry -> an error forwarder (below).

## Instrument from day 1
Wire it while building each system, and check it against Roblox's `rbx-instrument-analytics`
skill before launch.
- **Funnel:** the first-session steps (joined -> first reward -> first upgrade -> first prestige
  or first match...). Roblox keeps one onboarding funnel per player and ignores repeats.
  - Step 1 is the anchor. In a one-place game log "Joined" on `PlayerAdded`.
  - **When "once for life" must survive several places,** keep the funnel in the save: step 1 logs
    when the save loads, and each step logs only right after the one before it, because Roblox
    auto-completes skipped steps and that fakes conversions. No save, no step.
- **Economy:** an event on every currency **source** (including the main faucet) and every
  **sink**, with the item id as the sku and the category as a custom field. Balances should climb
  event by event to the save's real amount. Drop unknown skus with a warning so a typo can't create
  a stray row.
- **Custom events** for asks and outcomes: favourite prompt shown/answered, run end (Outcome:
  Death / Win / TimeUp / Left), death (cause x time bucket), revives per run, lobby settings,
  prestige, a script error count.
- **Keep fields bounded.** Custom fields take 3 "Name - value" strings; use buckets (`0-5m`,
  `5-10m`...), a closed list of causes and ids, never free text or user ids.
- **Track time to key milestones** (time to level 10, to the first prestige, to the first boss), so
  tuning has data.
- One `Analytics` module is the only door to AnalyticsService: server only, every call pcall'd
  (analytics never breaks gameplay), names from one config, tested with a fake service. In Studio it
  prints and logs to a dev hook instead of sending.

Limits (Roblox docs, read 2026-11): about 120 + 20 x CCU events per minute, 100 custom event names,
3 custom fields, 10 currencies. Verify arrivals in the dashboard's **View Events** panel; charts fill
in about 24 h after the first event. Studio's Output prints "AnalyticsService: ... event fired".
> Example (HarvestHex): an 8-step save-backed funnel, Grain sources and sinks with skus, run /
> death / revive / pad events (`Common/Analytics.luau`, `Config/Analytics`, `docs/m4/analytics.md`).
> DigPower once defined funnel step 1 but never logged it and missed the main faucet: hence the
> source-text check that each step is fired ([[Testing]]).

## Playtime, match survival and time-to-first
For pacing questions ("how many runs reach 2 minutes?", "how long until the first rebirth?"):
- **Total playtime in the save** (seconds, every place), so a milestone can be timed in account
  playtime rather than wall-clock days.
- **Time-to-first events:** one custom event (e.g. `TimeToFirst`), value = minutes of playtime,
  fields `Milestone - <key>` and a minutes bucket (`0-5m` ... `480m+`). Once per account, kept in
  the save. A save migrated in after launch marks the milestones it already passed as done (-1)
  so they never log a made-up time. The API gives average/min/max per field; median and spread
  come from the bucket counts.
- **A match funnel:** a recurring funnel (`LogFunnelStepEvent` with a funnel session id per run),
  one funnel name per mode so the dashboard splits by mode; steps in order with no gaps (an early
  step waits for the ones before it, since the dashboard auto-completes skipped steps). Survival
  checkpoints use real elapsed time. Mirror each step as a custom event (mode x step) for the
  report, which reads custom events reliably.
- The report prints the survival curve per mode (% of runs reaching each checkpoint), the
  time-to-first table (average, median, p25-p75, min-max) and hatch counts per tier and rarity.
> Example (HarvestHex, 2026-11-29): `Shared/MatchFunnel`, `Common/Analytics.first` /
> `checkFirsts`, `tools/analytics.py report --fake` (the tables from made-up rows).

## Errors (the Sentry part)
- Server: `ScriptContext.Error`. Client: a forwarder that sends message + stack to a `ClientError`
  remote. It is a public endpoint: strings only, sizes cut, a per-player token bucket, one report
  per fingerprint every few seconds.
- **Scrub every text** of player names, display names and user ids before grouping or storing.
  Nothing that leaves Roblox carries a user id (Roblox treats them as personal data).
- Group by a fingerprint (side, message without numbers, top frame); count per server; send a
  "ScriptError" custom event on a new fingerprint and then at most every N minutes.
- Optional Sentry: off until a DSN is configured; the key in the Secrets Store; back off on
  failures; switch off on 401/403.
> Example: DigPower `ErrorService`, `Controllers/ErrorForwarder`, `Shared/ErrorMath`,
> `Config/Observability`.

## Player feedback
A world object (a mailbox) opens "Share your feedback". Store notes in a DataStore, one key per UTC
day (`"Day_" .. utcDay`), with a per-player daily cap. Read them with Studio MCP `execute_luau`
(Edit, API access on). Don't print senders' UserIds unless asked.

## Reading the numbers: API, not dashboards by hand
- Studio's Assistant doesn't offer the `universe.analytics:read` permission, so Studio MCP can't
  query analytics.
- Use an API key the owner creates (Creator Dashboard > API Keys, universe analytics read, one game)
  in `~/.roblox/analytics-key` or `ROBLOX_ANALYTICS_KEY`, never in a repo.
- API: `POST /analytics-query-api/v1/universes/{u}/metrics` with `x-api-key`, body
  `{metric, granularity, startTime, endTime, breakdown, filter}`; poll `GET /analytics-query-api/{path}`
  while `done` is false. Metric names: create.roblox.com docs/cloud/guides/analytics/metrics. A
  spurious 401 under load happens: retry before calling the key bad.
- The benchmark bands (the grey peer range on Retention and Engagement charts) are only on the
  dashboard: the owner signs in in the app's built-in browser and the agent reads the pages there.

## The analytics database (one per game)
| What | Where |
|---|---|
| The tool (one copy for every game) | StudKit `tools/analytics/analytics.py` (stdlib only) |
| Per-game settings | `analytics.json` in the game repo: name, universe, db path, releases file, value events, watched funnel steps |
| The numbers | `data/analytics.db` (SQLite) in the game repo, **committed**: Roblox keeps only about 56 days, so this is the archive. Totals only, no player ids |
| What changed when | `docs/releases.md`: `- YYYY-MM-DD HH:MMZ: what changed`, one line per publish, ad change or event |
| A shim | `tools/analytics.py` in the game repo (runs StudKit's copy) |

Commands: `python tools/analytics.py` (re-pull the last 7 days and report), `pull --since D`,
`report --days N`, `sql "SELECT * FROM daily"`. Tables: `facts(day, metric, dim, value)`, `releases`,
views `daily` and `funnel_daily`. To compare games: `ATTACH` the other game's db. Why SQLite: an agent
queries just the rows it needs ("what upgrades do players pick?") instead of reading a CSV into
context.

API quirks the tool handles: funnels don't support `OneDay` granularity (it queries each day on its
own); Roblox sometimes drops a funnel step's name (steps are stored as `05 FirstCrate` and named from
other days); 0% retention on days with no players (blanked); spurious 401s (retried).

## Checking analytics (the procedure)
The decision side (write the decision rules before the data, what to read on D1 and D7, the
fresh-subagent verdict) is on [[Post-launch Playbook]]; the comparison numbers, always refreshed
before use, are on [[Benchmarks]]. The data side:
1. **Log every publish** in `docs/releases.md` the day it happens.
2. **Pull and report** with the database tool above. Wait 1-2 days after a change: players and
   retention land late (D1 needs the cohort's second day; D7 a week); the funnel and custom
   events are near real time.
3. **After launch, confirm events arrive live** (View Events) before trusting any chart.
