---
tags: [engineering, multiplayer]
---
# Multiplayer and places

How players share a server, how a game splits into a lobby and matches, and how teleports work.
Saves across places: [[Data Saving]]. Publishing several places: [[Publishing]]. Server size per
genre: [[Genre Index]].

## Terms
- **Universe** (the "game" or experience): one store page, one set of passes and products, one
  DataStore namespace, one analytics dashboard.
- **Place:** one map with its own scripts inside a universe. The **start place** is where players
  land; other places are reached only by teleport.
- **Server:** one running copy of a place. A **reserved server** is a private copy you create from
  code (`TeleportService:ReserveServer`) and only teleported players can enter.

## Pick a server shape
| Shape | When | Examples |
|---|---|---|
| One place, shared servers | everyone plays the same world; sessions are open-ended | simulators, tycoons, obbies, hangouts |
| One place, each player their own copy of the play area | a shared hub but personal progress areas (a "phased" mine or plot) | an incremental simulator's dig site, tycoon plots |
| Hub place + match place (reserved servers) | runs with a start and an end, lobby sizes, PVP choices | roguelites, round-based shooters, tower defense |

> Example (DigPower): one place; each player has a private copy of the dig site (an HP grid in
> server memory), shared hub. Example (HarvestHex): a Hub start place plus a Match place.

## Hub + match: the pattern
**One repo, two Rojo projects.** `hub.project.json` builds the hub, `default.project.json` the match.
Both share `src/shared` (rules, config) and `src/common` (saves, store, teleports, analytics), so the
save, the store and the products are identical in both places.

**The pad (lobby):**
- The first player on a free pad is its host; others standing on it join; stepping off leaves.
- The host sets the lobby size (1-N), PVP on/off (**off by default**) and, if the game has them, the
  mode; the host can start at once.
- A countdown (about 20 s) starts with the host and ends early when the pad is full.
- Read standing from each character's position several times a second, not from `Touched`
  (Touched misses players who stand still).
- Each player on the pad gets a state push (pad, host, size, PVP, count, ends-at in server time);
  the pad's floating text shows it ("Quick 5 min · 3/4 · PVP ON · 0:12").
- Mark each pad with a "free" attribute so a Play button can walk a player to the nearest pad with room.

**The trip:**
1. `ReserveServer(matchPlaceId)` -> an access code and a PrivateServerId.
   > **Update (2026-12, verify in the Roblox docs before building):** `ReserveServer` is marked
   > deprecated; the current way is a GUID you generate, set as `TeleportOptions.ReservedServerId`,
   > which also lets several hub servers send players into the SAME reserved server (cross-server
   > matchmaking). Found while designing SpiritDrift's race mode (`docs/race/design.md` there).
2. Write the match's settings (size, PVP, host, mode, invited user ids, time) to a **MemoryStore
   hash map keyed by the PrivateServerId**, with a TTL.
3. `TeleportAsync(matchPlaceId, players, options)` with `ReservedServerAccessCode` set. Put the same
   settings in TeleportData **only as a fallback**: it passes through the client, so it isn't trusted.
4. The match server, at boot, reads its settings from MemoryStore by `game.PrivateServerId`
   (retry a few times); only if that fails, read TeleportData from the first player's join data,
   type-checked and clamped (PVP off unless it says exactly true).
5. A match server with no PrivateServerId (Studio, or a public server opened by hand) runs solo
   defaults.

**Place ids without copying them:** leave them 0 in config and find them at runtime: each place's
`Main` sets `workspace PlaceRole = "hub" | "match"`, and `AssetService:GetGamePlacesAsync()` lists
the universe's places; "the other one" is the other place. Publishing both places is then enough.

> Example (HarvestHex): `src/common/Teleports.luau`, `src/hub/server/Services/PadService.luau`,
> `Shared/PadMath`, `Config/Hub` (`settingsMap`, `settingsTtl`, `pads`).

## Teleport rules
- **Teleports work only in a published game.** In Studio or with a place id of 0, return
  `false, reason` and show it ("Teleports work in the published game only"); step players off the pad.
- **Publish every place before testing.** Teleport error **773 "attempted to teleport to a place
  that is restricted"** means the destination place isn't published (or isn't part of this
  universe / not allowed). Publish each place into the same universe, then retry.
- Filter out players who left before calling TeleportAsync: one missing player fails the whole group.
- Retry TeleportAsync a few times (2 s, 4 s...): it fails now and then on Roblox's side.
- Listen to `TeleportInitFailed`: a teleport can fail after TeleportAsync returned.
- Return `(ok, reason, retry)`: `retry = true` when trying again can work (Roblox's side), false when
  it can't (Studio, unpublished place).
- On a retryable failure, keep the lobby on the pad and restart the countdown, doubling per failure
  in a row (cap about 2 min).
- Set a `Teleporting` attribute on each player while in flight. The save layer reads it: a save
  taken by the next server during a teleport is a hand-off, not a stolen session, so don't kick.
- Before teleporting, ask for a save and release the session (`DataService.SaveNow`, `Release`) so
  the next server gets the lock at once.

## Busy teleport buttons
Rule: a button that starts a slow action (a teleport, a match start) goes busy **at once** and
ignores repeat presses until the action ends. "Ok" from the server only means the teleport
STARTED; the player is still here for a few seconds.
- Busy from the press until: the client leaves the server; the server says no; the `Teleporting`
  attribute clears (retries ran out); or a timeout (about 20 s). Then one error toast ("..., press
  To Hub again") and the button is pressable again.
- Show a spinner and a label on the button ("Going to the Hub...", "Going to the match..."), and the
  whole lobby sees the pad's busy label. Other buttons on the same screen go off while leaving.
- Only the first end counts: two failure reports give one toast.
The look of busy buttons is a UI rule ([[UI and HUD Rules]]); the state machine is pure and
tested in Lune.

> Example (HarvestHex): `Shared/TeleportBusy` (rules), `Shared/UI/TeleportButton` (hook), a
> `Spinner` primitive and a `busy` prop on the kit's Button.

## Naming places
Name sub-places "<Game>: Match", "<Game>: Hub" (or "Match"/"Hub" inside the game) so later games
with a lobby don't get confused in the Creator Dashboard or the agent's notes. Set server size per
place: the match gets the lobby's maximum, the hub its own (via Open Cloud, [[Open Cloud Recipes]]).

## Multiplayer rules for shared play
- **Solo means playing alone, like the genre.** No AI bot players in an MVP; bots that stand in for
  players belong to a test harness or a post-launch feature. (In the HTML prototype, bot neighbours
  may stand in for multiplayer to test the design.)
  > Owner exception (HaulBrawl, 2026-12-14): a team PVP game where an empty server can't start a
  > match got server bots in the MVP: they fill empty slots in public matches, are marked as bots,
  > and never earn coins, counters or board places. Bots share the players' code path through an
  > actor seam (one list of players and bot holders that the gun and movement sims read).
- **Loot goes to whoever grabs it first; kill credit to whoever lands the kill.** Simple and
  obviously fair.
- **Shared bosses scale with the players they can hurt** (HP x a per-player-count multiplier,
  raised as more join, keeping the damage dealt).
- **PVP is optional and fair:** off by default, chosen by the host; permanent power (meta upgrades,
  Robux bonuses) is softened in PVP (for example square-rooted), and an account level gives no stats.
- **Safe zones:** a player's spawn area is safe from players (not necessarily from PVE). Leaving it
  flags you for PVP for a few seconds after you return.
- **A dead player can spectate** the rest of the match (cycle with a key), go back to the hub, or
  revive ([[Monetization by Genre]]).
- **Friends:** count Roblox friends in the server for a friend boost only in games where a stat boost
  doesn't break fairness ([[Retention and Live-ops]]).
- **Client-owned characters:** the client moves its own character; the server checks it
  ([[Security and Exploits]] "Movement").

## Every place runs the shared code
- Rule: every place's Rojo project includes every shared bootstrap the players notice (sound and
  music, cosmetics data, settings, the trailer director, analytics), not just the place's own
  feature. A check compares the project files, and the Studio smoke runs in every place.
- Example (SpiritDrift, 2026-12-02): the race place didn't start the sound code ("i cant hear
  audio either during race") and lacked the cosmetics data; the owner found it in a playtest.

## Testing multiplayer
- Studio **Test > Clients and Servers** with 2-3 players: test players have no account (negative
  ids, no Premium), so numbers match the formulas.
- The real trip, saves across places, two players on one pad and spectate only work published:
  test them at the publish gate with an alt account ([[Testing]]).
