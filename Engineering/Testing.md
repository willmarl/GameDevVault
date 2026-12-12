---
tags: [engineering, testing]
---
# Testing

Roblox QA doesn't need boundary-value theory; it needs fast automated checks, bots, an AI
playtest, real devices and a short list. When each runs in a milestone: [[Milestones and Gates]].
Balance bots: [[Economy and Balance]]. Agent playtests: [[AI Playtester]].

## The layers
| Layer | Tool | Catches | When |
|---|---|---|---|
| Check harness | `lune run tools/check` (Lune) | compile errors, rule bugs, config mistakes, layout overlaps | before every commit |
| Test bots | `lune run tools/pacing` | balance, pacing, prototype parity | every milestone, every balance change |
| AI playtest | a fresh agent in its own Studio | dead time, confusion, overlaps, stuck AI, console errors | every milestone |
| Studio multi-client | Test > Clients and Servers | multiplayer logic, numbers | while building |
| Published game | the owner's phone, an alt account, the PC client | phone perf, teleports, real purchases, real saves | the publish gate |

## The check harness
`lune run tools/check` is the game's `pnpm test`. Copy `tools/check.luau` and `tools/lib/Loader.luau`
from a previous game to start.
1. **Compile every script** under `src/` and `tools/`.
2. **Unit-test pure shared modules** through the Loader, which builds a fake instance tree over
   `src/` so `require(script.Parent.X)` works in Lune.
3. **Config sanity:** costs rise, odds add to 100, every item has an icon and (once live) an id,
   prices end in 9, every string fits its box.
4. **Service tests with fakes:** load a real server service with fake Players, DataStores and
   Remotes and drive it (a claim once per account, refusals, idempotent receipts, a DataStore that
   errors).
5. **Source-text checks** where behaviour is hard to fake ("the window calls
   `PromptJoinAsync(Config.GroupId)`", "the warm-up sets volume 0", "step 1 of the funnel is logged").
6. **Layout checks:** phone fit at several device sizes, no overlaps, triggers reachable, signs not
   inside walls, and **no z-fighting**: the coplanar check flags any two block faces in the same
   plane (within 0.05 studs), facing the same way, that overlap. Run it on the pure builders in Lune
   and on what the server built in Studio (`Coplanar.scan(folder)`); the fix is always geometric
   (inset, lift at least 0.05 studs, or stop short). The build rule: [[Juice and Feel]].
7. **The test bots** in fast mode.
8. **Ledger checks:** every uploaded id in config matches its ledger file.

Conventions:
- One `tools/lib/<Feature>Checks.luau` (or `tools/checks/<feature>.luau`) per feature, each
  returning a one-line summary, called from `check.luau`. Parallel agents each add their own file,
  so merges don't conflict.
- A check that swaps in fake Remotes goes **last**. In a merge conflict in `check.luau`, keep both
  sides and keep the "last" check last; run the compile check at once after any append-only merge.
- The Loader's module cache is shared by every check: a check that loads modules under a stub
  unloads them after.
- Checks that pin a number (`== 0`) break when config changes on purpose: set the state they test
  and restore it after.
- **Marketing claims are checked too:** trailer captions, store text and the game description
  against the real configs and formulas.
- Make "now" injectable in pure date logic (daily rewards, events, limited rotations), and test the
  windows in the harness.
> Example: DigPower's harness grew to about 9,000 checks, HarvestHex's to about 29,000; both
> caught most regressions before Studio. `Shared/Core/Coplanar.luau` is the z-fighting finder,
> `Shared/Core/Ground.luau` the sinking / floating finder.

## Standing test rules
- **A fresh save owns nothing.** Check every pass and product reads as not owned on a new save (in
  Studio a new save owns no pass either; test a pass by "buying" it).
- **Reproduce on a fresh save, and question the geometry before the code.** A "rocks don't respawn"
  bug was dead corners in the level layout.
- **Verify a bug claim before reporting it.** "Button did nothing" from an agent is unverified until
  reproduced through the instance path or a hotkey (agent clicks can land off target). Don't report
  what the owner can't reproduce.
- **On a regression, bisect before theorising:** check out the last good build in a worktree and
  compare, or bisect per-merge builds with real play.
- **Every report says what was NOT verified** (fps in a throttled window, a feature that only
  works published, a build not opened in Studio).
- **Real mouse and touch:** hit areas must line up with what is drawn in scaled or scrolling
  windows; test with a real pointer, not only scripted clicks (a simulated mouse can't reproduce
  cursor locks: [[Studio MCP]]).
- **Measure performance only in a focused window;** Studio throttles background windows
  ([[Performance and Mobile]]).
- **Check the production Roblox client on a PC** for hitches and stutter, not just Studio.
- **Every premium display in the world has a buy prompt that can be triggered** (big enough, not
  blocked), or a stated reason it has none.
- **Game-dev blindness:** at each gate, play like a new player on an alt account with a fresh save,
  and ask whether the real audience (often young players) would keep doing this.
- **Re-check the owner's QA list after any merge that touches what it covered** (a UI merge after
  the QA pass).
- QA notes for the owner use plain words a player would use, never internal names.

## Dev panel and dev hooks
A dev panel speeds up every test and the trailer.
- **Who:** Studio for everyone; on a live server only admins (a config list) or the game's owner
  (`GameOwner.id()`: the user, or the owning group's owner; [[Leaderboards]]). The server decides; a client attribute that
  shows the panel is only a UI hint, and every dev remote checks again on each call.
- **Typical actions:** add currency, set level or prestige, time scale, skip the clock, reset the
  save, simulate a purchase through the real receipt pipeline (the same PurchaseId twice grants
  once), simulate a gift, set pity counters, force an event, jump a day, toggle a policy
  (paid random restricted), simulate group membership, claim again, default-avatar toggle, trailer
  shots, mock leaderboard rows, **give one of every item** (every piece, pet or tool, for icon and
  model QA).
- **Studio starts as a fresh player.** In Studio the creator owns every game pass, so pass
  checks go through one ownership function that reports "not owned" in Studio unless the dev
  panel's "Own all passes" is on. The owner's first Studio play must feel like a new player's.
  > Example (BuildMarbleRun, 2026-12-12): "im making a lot of money really fast, how do i go
  > about simulating fresh player?" The owner had every pass in Studio.
- **Command-bar hooks:** expose Studio-only dev actions through a `BindableFunction` in
  ServerStorage (`DevHook:Invoke(player, action, value)`), so tools and agents reach the live
  services (why: [[Studio MCP]], the `execute_luau` module cache).
- Route dev actions through one table per place (an admin route table mounted only on localhost).

**The owner's end-game skip.** Every game with a long run, a boss or a late game gets a hidden
owner-only skip to the end (max gear, the clock just before the boss) so the owner can test the
late game on a phone in minutes:
- hidden (for example a 5-tap zone on the timer), live only for the owner, Studio for everyone;
- a dev run banks currency only: no stats, goals, unlocks or leaderboard entries.
> Example (HarvestHex): `Common/DevAccess`, `Server/Services/DevSkipService`, `Shared/Sim/DevSkip`,
> `Shared/UI/DevEndgame`; DigPower `AdminService` + `DevActions`.

## Before every owner playtest
The owner's playtest is for taste, so the agent runs these first and fixes what they find. Each
one replaced an owner note in BuildMarbleRun:
1. **The full check suite and the pacing bots** (as every milestone).
2. **A real-input new-player run** of the first 5 minutes on a fresh save, in the agent's own
   Studio: real keys and clicks, the tutorial to the end, captures at each step
   ([[AI Playtester]]).
3. **Coplanar scan** for z-fighting (StudStart `src/shared/Core/Coplanar.luau`), run on the whole
   map and on the Dev Gallery (`workspace.DevGallery`), not only on the pieces.
4. **Ground-contact scan:** every placed model's lowest point against its floor or support
   (sinking and floating, 0.1 stud either way): StudStart `src/shared/Core/Ground.luau`
   (`Ground.scan(folder, { floorY, supports })`, each child one model; `GroundSkip = true` floats
   on purpose; unit tests `tools/checks/ground.luau`). Run it on the map, on every plot and
   on what each builder places, in the feature's check and smoke (StudStart's freerewards does).
5. **Gallery contact sheet:** StudStart's `devgallery` feature (in the `base` preset): register
   every item's model and icon in `src/features/devgallery/shared/GalleryItems.luau`, then
   follow its `CAPTURE.md`: the Dev "Gallery: tour" films each model with its icon beside it, a
   page of 12 per Studio `video_capture` recording, `lune run tools/gallery/sheet -- --video
   <page 1> --video <page 2> ...` cuts the contact sheets (`.qa/gallery/sheet-K.png`, never in
   `build/`), and a fresh subagent given only the sheets names each model and
   flags icon/model mismatches and primitive models ([[3D Models and Meshes]], [[Icons and Images]]).
   Dev buttons "Gallery: go / back" and "Gallery: give one of every item" serve the owner's walk.
6. **Camera lint:** no camera writes outside the watch camera (grep client code for
   `CameraType` and `CFrame` writes to the camera in build, tutorial and shop code).
7. **Arrows and prompts from the player's view:** a capture from behind the character at each
   tutorial step: the arrows point at the goal and nothing covers them.
8. **The look review** ([[Milestones and Gates#Look review (before Gate B and before "done")]]).

Then hand the owner a short playtest list in plain words (what to try, what should happen), not
"play it" ([[Working with the Owner]]).

## Studio traps
- **Studio API access ON writes to the live game's DataStores** (saves, leaderboards). Studio test
  purchases are free but still recorded: the owner topped a live Top Spenders board this way.
- Use Test > Clients and Servers for clean numbers (test players have negative ids and no
  Premium); Studio Play with your own account shows Premium bonuses ([[Studio MCP]]).
- Leaderboards "not persisting offline players" in Studio is Studio, not the game.
- A stale Studio window, a reopened file not yet listed, unfocused-window input and fps: see
  [[Studio MCP]].
- The server tick can overwrite stats you set by hand: pause or use the dev hook.
- Teleports, MemoryStore, real saves, real purchases, uploaded audio and meshes only work published.
More: [[Roblox Gotchas]].

## Where to test what
- **Phone:** publish (private is fine) and play on the phone early: mesh budgets, first-draw
  freezes, text that doesn't fit and overlapping buttons only show there ([[Performance and Mobile]]).
- **Saves:** the leave-and-rejoin test on the published game: earn, spend, leave, rejoin, everything
  is still there (and, multi-place, across a teleport both ways).
- **Purchases:** one real low-price purchase on an alt account proves the store end to end. The alt
  may stay on the boards.
- **Multiplayer:** two clients in Studio for logic; two real accounts at the publish gate for
  teleports, shared lobbies, spectate and trading or gifts ([[Multiplayer and Places]]).
- **The production PC client:** launch the published game outside Studio once per milestone.

## A QA list that worked (owner + phone)
Spacing and reachability of world triggers; every window on a phone (text overflow, overlap,
expanding menus); the first-minute flow; each purchase path in Studio test mode; tooltips explain
what a boost does in game words; music levels per area; props clipping walls.
