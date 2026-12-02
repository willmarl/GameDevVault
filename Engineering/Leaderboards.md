---
tags: [engineering, leaderboards]
---
# Leaderboards

Global all-time boards in the world (posts in the hub), built on OrderedDataStores. Saves in
general: [[Data Saving]]. The board's look lives in the UI kit (StudKit `WorldBoard`, STYLE §11).

## Which boards
- **Few boards, one naming scheme** ("Top X"). About three; more dilute each other. Which three
  depends on the genre ([[Genre Index]]):

| Genre | Typical boards |
|---|---|
| Incremental simulator | Top Spenders, Top Wins, Top <main stat> |
| Roguelite / survivors | Top Spenders, Top Level, Top Survivor |
| Others | Top Spenders plus the one or two numbers players brag about |

- **Top Spenders** (Robux spent) is shown by default, with a Settings row to hide yourself (it
  removes your entry).
- **An account level takes one slot** ("Top Level"), scored by total account XP so ties break.
- **Composite scores** rank on several things at once: encode them into one number (for example
  `wins x 1,000,000 + best seconds`, so any win beats every run without one and time breaks ties).
- Don't add a HUD button for boards when posts in the hub already show them.

> Example: DigPower Top Spenders / Top Wins / Top Strength; HarvestHex Top Spenders / Top Level
> (replaced Top Harvest when the account level arrived) / Top Survivor.

## Reading and writing
- Write each player's changed scores every 120 s and on leave; read the top 50 every 300 s (in a
  hub-and-match game, write in both places, read only where the posts are).
- Names come from one `UserService:GetUserInfosByUserIdsAsync` call per refresh.
- On errors, back off (15 s doubling to 600 s) and keep the last good cache.
- Values past 2^53 (all-time stats) are stored encoded: scientific notation packed into one integer
  that sorts the same.
- **Keys are UserIds**, so ties never overwrite each other.
- **Write a purchase within seconds** (on the spend attribute changing, coalesced), not at the next
  120 s round, so a buyer is on the board even if the server closes right after.
- **A new server reads the global top 50 at once,** before its first writes.

## Scores must always get saved
- **Only Studio may fall back** to "this server's players" (`RunService:IsStudio()`), and the board
  says so. A live server that hasn't read yet shows no rows and a "Loading the global boards..."
  label, never a local list. On a live server an error is a hiccup: back off, retry, keep the last good top 50, and
  keep writing.
- A player missing from a board means their score was never written; they come back on their next
  visit once it is.
- Check: kill the store in a test (every call errors) on a non-Studio server and assert it still
  tries to write and never shows a local list ([[Testing]]).
> Why: on DigPower one DataStore error switched a live server to the local list for good, and that
> mode skipped every write, so a friend's purchase vanished from Top Spenders ([[Lessons Index]]).

## Keep the owner off
- Studio test purchases with Studio API access on are free but land in live data, so the owner can
  top Top Spenders without spending.
- Rule: the owner (a `GameOwner.id()` helper: `game.CreatorId` of a user-owned game, the group
  owner of a group game via `GroupService:GetGroupInfoAsync(game.CreatorId).Owner.Id`, cached) is
  off the boards: never write their scores,
  remove their old entries on their next visit, skip them on every read and re-rank. Plus a config
  list (`BoardHidden`) for testers. Alts that make real purchases stay on.
- The Studio fallback list shows the owner, for testing.
- Moving the game to a group changes `CreatorId` to the group's id. A check that reads
  `CreatorId` only for user-owned games then finds no owner, and the owner reappears on every
  board (HarvestHex and DigPower, 2026-12-01). Never read `game.CreatorId` as "the owner".

## Look
Podium colours for 1st/2nd/3rd, an icon per board, coloured value text, headshots for real
players, neutral placeholder avatars for mock rows.

## A scrolling top 50
Show the whole top 50, 10 bars at a time, with a slim scroll bar on the right; the "Your rank" line
stays fixed at the bottom, outside the scroll (StudKit WorldBoard `rows = 50, visible = 10`).
- **Build the face on each client, in PlayerGui, with `Adornee` = the post** (WorldBoard `into`).
  Roblox sends wheel and touch input only to SurfaceGuis in PlayerGui, so a face the server builds on
  the part can show a scroll bar but never scrolls.
- So the server publishes the rows instead: one attribute per post (`BoardRows`, a tab/newline
  string, set only when it changes); the client decodes and fills.
- The post needs `CanQuery` on and nothing in front of it. Over the board the wheel scrolls the list,
  not the camera. Gamepad scrolling of world lists is unreliable.

## "Your rank: #104" past the top 50
An OrderedDataStore has no "rank of key" call, so read deeper and count:
- Read pages of **100** (the max): the first page is the top-50 read itself, so ranks to #100 cost
  nothing extra. After the posts update, page on to a depth (1,000) **only while
  `GetRequestBudgetForRequestType(GetSortedAsync)` has room**, keeping just the values.
- Rank = 1 + how many stored values are higher (binary search; ties share a rank). Below everything
  read on an unfinished store: a floor, "#1,001+".
- Use the player's stored value (what the board shows), else their live score; never show a rank the
  visible list already holds (`max(rank, #list + 1)`).
- Each client writes its own footer (the server sends each player their own line).
- Studio only: a dev rank (`boardRank = 104`) forces the footer past 50 to check it.

> Example: DigPower built this first; HarvestHex ported it on 2026-11-29 (its three boards, owner
> off, the Spenders hide, the 50-row trailer mock), so both games now use the scrolling version.

## Mock data for the trailer
A Studio-only `SetMock(player)`: made-up rows (`Placeholder = true`), neutral avatars, the recorder
shown as "You" leading by 35%, and "You" left off Top Spenders ([[Trailer]]).

## Code to copy
DigPower `GlobalBoardService`, `LeaderboardService`, `Shared/BoardPanel`,
`Controllers/BoardRankController`; HarvestHex (the same scrolling design, for a two-place game)
`Common/GlobalBoardService`, `Hub/LeaderboardService`, `Shared/BoardPanel`, `Shared/BoardMath`,
`Shared/BoardMock`, `Shared/BoardLooks`, `Config/Leaderboards`, `Controllers/BoardRankController`,
checks `tools/checks/boards_scroll.luau`.
