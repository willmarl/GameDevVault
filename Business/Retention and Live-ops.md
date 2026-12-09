---
tags: [business, retention, live-ops]
---
# Retention and Live-ops

The features that bring players back tomorrow and keep them a few minutes longer today, and how
to run events after launch. Retention is revenue too: Premium Payouts pay for playtime, and D1 is
the number that decides whether a game continues ([[Post-launch Playbook]]).

## The hooks
| Hook | What brings them back | Features |
|---|---|---|
| Session | One more minute | Timed free rewards, playtime gifts, a goal just ahead |
| Return | Tomorrow | Daily calendar, a free spin timer, stored rewards waiting |
| Social | Friends | Friend boost, gifting, co-op, leaderboards |
| Events | Something new | Themed events, limited stock, update tags |
| Belonging | The studio | The community group, mail, the feedback mailbox |

Where they sit on screen: live-ops buttons (Daily, Spin, events) go **top right** (free rewards are a hub station instead, below),
never in the left nav ([[UI and HUD Rules]]).

## The standard set
| Feature | Default | Rules |
|---|---|---|
| Daily check-in | A 7-day calendar; day 7 is an exclusive item, then back to normal rewards. Layout: days 1-6 in a 3 x 2 grid, day 7 a tall card on the right, "Miss a day and it resets!", a real "Next reward in" countdown | **Opens itself on join** for a returning player with a reward due. An exclusive that can be re-equipped needs no new HUD button. Two Robux buttons under it: **Skip Day** (~R$ 25: the next day now, only after today's free claim; tomorrow's free claim continues from it) and **Unlock All** (~R$ 99: the rest of the round through day 7). A receipt that finds the state changed still pays at least one day |
| Playtime gifts | 7 gifts at 2 / 5 / 10 / 15 / 25 / 40 / 60 min, cards with a live countdown, then CLAIM, then CLAIMED | Count **play time today** (UTC day, saved), not this session: a rejoin neither resets nor farms the 2-min gift. A HUD "Gifts" button with the ready count or the next countdown; hidden once all are claimed. Rewards scale with progress (seconds of your current gain, pads of wins) |
| Daily and weekly quests | 3 a UTC day, 4 a week (Monday UTC), the same set per player and period (seeded), no two of one kind | Progress = the growth of a lifetime counter since the quest was dealt (snapshot), so no other system needs hooks. Targets fixed at deal time from the player's own rates. A Daily / Weekly tabbed window with bars and Claim; unclaimed quests lapse with the period |
| Minigames | 2-3 small 2D games (a runner, a flappy flyer, a catcher) behind a button that shows **only in the AFK area**, so they fill parked time. **Reskinned to each game's theme** (the flyer, hazards, pickups, backdrop and names), gameplay unchanged ([[Incremental Simulator]]) | The parked AFK training keeps running and the minigame sinks movement input. The server issues a run token and caps each score by real elapsed time; a few pads of wins per run, a daily cap of rewarded runs, wins per minute well under digging's (a pacing target). Best per game + a global Top 10 (the [[Leaderboards]] rules) |
| Spin wheel | A free spin every ~30 min; spins can be bought | Odds printed **on the wheel** (no separate odds card that repeats them); the buy-spins ladder inside the spin window; the rarest prize can also be bought outright; **no second spin until the prize is collected** (the button and its handler share one rule); no casino words ([[Content Rating]]) |
| Reward crates and eggs | Themed crates per tier (e.g. wooden / steel / golden), an Auto button that opens one at a time until currency runs out, working hotkeys | A crate **won** (wheel, medal, daily, mail) is **stored, never opened on the spot**: a count per type, "Free: N" at the crate station, a toast saying where to open it. Opening uses the normal reveal; the server checks the count. The reveal plays fully; nothing reopens the shop on top |
| Pity | Every Nth open without the top rarity is the top rarity (e.g. 50) | Cheap crates guarantee a lower tier (e.g. Epic) |
| Tiered eggs | Bronze / Silver / Gold for the soft currency, each with its own pool, odds on the egg and its own pity counter. **Each tier has its own spot in the world** (a themed vehicle or machine presenting that egg or crate, its own pad) and the pad opens **that tier only**; never all tiers side by side in one menu (owner, 2026-11-29). **Opening:** the menu closes, the station plays the opening in the world (the vehicle lifts, the egg shakes, the shell pops with a puff), then the result pops up and the menu comes back | The old single egg becomes the cheapest tier unchanged (price, pool, pity counter), so saves map cleanly. The window **opens on the cheapest tier** (a reflex hotkey must never spend the dearest). The reveal: the egg shakes, cracks with a rarity-coloured burst, the pet pops with its name and rarity and a sound that grows with rarity; a tap skips. Auto runs one at a time until Stop, close, out of currency, storage full or any refusal. A Robux top-up for the shortfall **never hatches by itself** |
| Friend boost | +10% to the main stat per friend in the server, up to 5 | Tooltip names the stat. Only where it can't unbalance PVP: a roguelite gives friends a non-stat reward instead |
| Favourite prompt | After 30 min in a session, at most every 3 days (`AvatarEditorService:PromptSetFavorite`) | Waits until no menu is open |
| Medals (achievements) | Claimed by hand | Claimed rows stay as a disabled "Claimed" button; rewards never pop mid-tutorial ([[UI and HUD Rules]]) |
| Limited stock | OP items with a **global** stock, rotating every few days, rainbow text | Pair a cheaper and a pricier one at a time |
| Events | Themed 2-week events with a plaza build, an event currency, an event crate, a multiplier | A strong themed look (e.g. space); **schedule them about 2 weeks ahead**, real UTC windows |
| Gifting | Buy a pass for another player in the server | [[Monetization and Pricing]] |
| Mail | In-game mail from the studio (rewards, news) | Works as a world mailbox, not a HUD button |
| Feedback mailbox | A world object that opens "Share your feedback" | [[Analytics and Data]] |
| Leaderboards | A few global boards | [[Leaderboards]] |
| Community chest | A one-time free reward for joining the studio group | Below |

Rule: anything granted shows where to use it (a counter, a toast, a floating "Free: N").

Free rewards speed the climb up: DigPower's playtime gifts, quests and minigames moved World 2
from 4h 06m to 3h 39m in the pacing bot, and the owner chose the faster climb over a retune
(2026-11-29; widen the pacing targets with a dated note rather than shrink the rewards to nothing).

Not built yet (ideas): a monthly subscription, rewarded video ads, daily runs or seasons for roguelites (research, not yet tested
by us).

## The community group
- **One community for the studio, not one per game.** Every game points at it, so announcements
  reach the fans of all of them. Creating one costs 100 Robux; keep its id with the owner's own setup ([[Environment]]).
- Settings: anyone can join, no approval.
- In game: a big **FREE REWARDS** chest in the hub with a **pressure plate** in front of it, visible
  from the spawn. Stepping on the plate opens the window and stepping off closes it; there is **no
  HUD button** (owner, 2026-12-03). The chest carries a floating "Free Rewards" label, and the
  window opens by itself when the player walks up (never a top-right button, owner 2026-12-08;
  [[UI and HUD Rules]]). Once claimed, the chest dims for that player (glow, sparkles and
  badge off, the plate says "Claimed") and stays as decoration. StudStart's `freerewards` builds it.
  The window has two rows:
  - **Like the Game!**: just asks. Rewarding likes is engagement manipulation, and there is no API
    to see a like anyway ([[Policy and Safety]]).
  - **Join the Group!**: `GroupService:PromptJoinAsync(GroupId)` on the client; the claim is
    checked on the **server** (`Player:IsInGroupAsync`, then `GroupService:GetGroupsAsync`, which
    isn't cached, for players who joined this session).
- Reward once per account: generous but not economy-breaking (currency scaled to progress plus a
  few spins).
- `GroupId = 0` shows "Coming soon" and refuses claims; the Dev panel can simulate membership.
- The group's value is announcing the next games, not likes.
- A **community post about a hidden feature** (an easter egg) uses a plain hint, not a riddle:
  kids won't get it. One post, and don't name a feature that a later game may lack.

## Live-ops after launch
- Plan events weeks ahead in a config of UTC windows; the countdown is the real one.
- Each event is a `docs/releases.md` line, so its effect shows in the numbers.
- Rotate limited stock every few days; watch sell-outs to set the next stock and price.
- Swap the title's update tag for each event or update ([[Store Page and Art]]).

> Example (DigPower): the whole set above shipped by launch (numbers in `Config/LiveOps`, rules in
> `Shared/LiveMath`, server in `RetentionService`), with a space event scheduled two weeks out.
> HarvestHex shipped the daily calendar, spin wheel, FREE REWARDS chest and feedback mailbox in its
> hub ([[DigPower]], [[HarvestHex]]).
