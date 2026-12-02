---
tags: [engineering, data]
---
# Data saving

How to save player progress safely in any Roblox game. Global rankings: [[Leaderboards]].
Purchases: [[Monetization and Pricing]] (receipts). Moving between places: [[Multiplayer and Places]].

## Which store for what
| Need | Use | Web analogy |
|---|---|---|
| A player's progress | **ProfileStore** over a DataStore (one key per player) | an ORM with a session lock (a lease) and autosave |
| A global ranking | OrderedDataStore | a sorted index |
| Short-lived shared data between servers (match settings, queues) | MemoryStore (hash map, sorted map, queue) with a TTL | Redis |
| Messages between live servers | MessagingService | Redis pub-sub |
| Durable messages to a player's save (gifts, mail) | ProfileStore `MessageAsync` | a job queue per user |
| Per-day logs (feedback notes) | a DataStore, one key per UTC day | a table partitioned by day |

## The save layer (ProfileStore)
Split it in two:
- **A pure `Meta` (or `Save`) module:** the save's shape (`template()`), `sanitize(d)` (repair any
  field: types, ranges, missing tables) and `migrate(d)` (version bumps), plus every rule that
  changes the save (buy, bank, equip). Tested in Lune.
- **A thin `DataService`:** start the session, reconcile, sanitize, migrate, push a snapshot to
  the client, end the session. Every write goes through `DataService.Update(player, fn)`, which
  runs `fn` on the live table, sanitizes, then pushes the snapshot.

On join:
1. `store:StartSessionAsync("Player_" .. userId, { Cancel = left or waited > 60 s })`.
2. No profile: kick with "Couldn't load your save. Please rejoin in a moment."
3. `profile:AddUserId(userId)` (GDPR erasure requests find it), `profile:Reconcile()` (new
   template fields fill old saves).
4. `OnSessionEnd`: if the player is still here, the server isn't closing and they aren't
   teleporting, another server took the save: kick with "Your save was opened somewhere else".
5. `sanitize`, then `migrate`, then `sanitize` again if the migration changed anything. A save that
   errors is not used: end the session and kick.

Rule: **never save defaults after a failed load.** A load that failed or timed out means "unknown",
not "new player"; writing a fresh template over it wipes the player.

Rules:
- **Reserve save fields early** for things you know are coming (passes, purchases, Robux spent,
  settings, tokens), so the store and live features don't need a migration.
- **Version the save** (`Version` field). Each migration runs once and is idempotent.
- **Back-pay generously but low** when a new system arrives (an account level for old saves):
  estimate low so nobody is overpaid, but a veteran doesn't start at level 1.
- **New optional fields need no version bump** when `sanitize` fills them.
- **Wipe everyone before launch by bumping the store name** (`Game_v1` -> `Game_v2`); keep a
  separate Studio store name (`Game_Studio_v1`) so tests never touch live saves.
- Settings that must follow the player (music, SFX, hide-me-on-boards) live in the save.

> Example (HarvestHex): `src/common/DataService.luau` + `src/shared/Meta.luau` (template, sanitize,
> migrate, the multiplier stack, banking). Copied from DigPower's `DataService`.

## Shutdown and leaving
- `game:BindToClose`: ProfileStore ends every session in its own BindToClose. To bank game state
  (a run in progress) first, bind your own BindToClose **before** requiring ProfileStore: it runs
  first. Its hooks must not yield.
- On leave, run the "before release" hooks (bank the run), then end the session.
- **Bank on every exit path:** death, win, time's up, leave, Back to Hub and server shutdown. A
  game that only saves at the end of a match loses progress when a player quits.
- Play time that spans teleports is kept in the save and written every few seconds, so a teleport
  loses at most that window.

> Example (HarvestHex): Grain banks on a PVE death (x1), a win (x2), time's up (x1), leaving and a
> shutdown; a revive's two banks pay once (the bank grants "whole run minus already paid").

## Receipts and saves
A Robux receipt is granted only once the save holds its PurchaseId ([[Monetization and Pricing]]
has the full pipeline):
- buyer not here or save not loaded: `NotProcessedYet` (Roblox redelivers, here or in another place);
- PurchaseId already in `save.Purchases`: acknowledge again, no second grant;
- else grant, stamp the id (keep the newest ~100), then wait for a saved copy that holds it
  (`SaveAndWait`) before `PurchaseGranted`;
- side effects outside the buyer's save (a revive, a gift to someone else) run before the
  `Update` that stamps the id, never inside it, and the stamp checks the session is still active.

## Limits (check the docs before relying on a number)
From create.roblox.com "Data stores: error codes and limits" and "Memory stores" (read 2026-11):
- DataStore value: up to **4 MB** per key; keep a player's data under one key while it fits.
- DataStore requests: a per-server budget that grows with players (documented as 60 + 10 x
  players per minute for Get/Set; `DataStoreService:GetRequestBudgetForRequestType` gives the
  real number, which can be higher). Game servers and Open Cloud share it.
- Total storage per experience is capped (latest versions, compressed; a base plus 1 MB per
  lifetime user). Roblox raised the base during 2025: read the current page.
- MemoryStore: requests about 1,000 + 120 x concurrent users per minute; item values up to
  **32 KB**; memory quota scales with users; always set a TTL.
- OrderedDataStore pages hold up to 100 entries; there is no "rank of key" call ([[Leaderboards]]).
Rule: **never hard-code a budget**; ask `GetRequestBudgetForRequestType` before optional reads.

## Studio and saves
- Saves stick in Studio only with **Game Settings > Security > Enable Studio Access to API
  Services**. Without it ProfileStore uses a mock store and every Play starts fresh.
- With it on, Studio writes to the **live** game's DataStores: saves, leaderboards and free Studio
  test purchases all land in live data. Turn it on only when you mean it ([[Testing]]).
- Reading a live DataStore from tools: Studio MCP `execute_luau` in Edit mode with API access on.
  Don't print other players' UserIds unless asked.

## Privacy
- User ids are personal data on Roblox (right-to-erasure requests): `AddUserId` on every profile,
  and never send user ids or names to an outside service ([[Analytics and Data]]).
