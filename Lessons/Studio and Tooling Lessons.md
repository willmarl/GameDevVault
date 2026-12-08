---
tags: [lessons, tooling, studio, performance]
---
# Studio and Tooling Lessons

Lessons about Studio, the test tools, phones and the asset pipeline. Each one is
Symptom / Cause / Rule / Example; the rule's full wording lives on the linked page. Index:
[[Lessons Index]].

## Generic Roblox, Studio and Lune traps
These are API and tool traps with a one-line fix. They live on [[Roblox Gotchas]] (stated once
there, not here):
- PowerShell 5.1 `Set-Content` wrote BOMs that broke Lune (DigPower, 2026-11-21).
- R15 root `C0` is read-only (DigPower, 2026-11-21).
- Merge-resolving regexes failed on CRLF (DigPower, 2026-11-22).
- "UI looks the same": a stale open Studio window (DigPower, 2026-11-22).
- A Python script wrote `\n` into a Luau string literal (DigPower, 2026-11-23).
- Lune has no `Color3` (DigPower, 2026-11-23).
- A reset from Roblox's menu left floating arms (DigPower, 2026-11-23).
- Studio MCP `execute_luau` has its own module cache (HarvestHex, 2026-11-25).
- The app's browser pane serves local files as `data:` URLs (HarvestHex, 2026-11-25).
- A heredoc edit script lost its backslashes (HarvestHex, 2026-11-26).
- `Model:PivotTo` with a rotated PrimaryPart (HarvestHex M3, 2026-11-26).
- A React hook missed an attribute set between render and listen (HarvestHex M3, 2026-11-26).
- A server `Humanoid:MoveTo` doesn't move a client-owned character (HarvestHex M3, 2026-11-26).
- `task.cancel` on the running thread errors "cannot cancel thread" (RetailHideout M1, 2026-12-02).
- A code-posed avatar never moved: live avatars' joints were AnimationConstraints, not Motor6D
  (SpiritDrift, 2026-12-02).
- Open Cloud: the universe PATCH ignores the name; an icon PATCH with JSON gives 404
  (DigPower, 2026-11-23; recipes on [[Open Cloud Recipes]]).
- Open Cloud 401 "Missing API Key": a tool had copied a helper's key at import, and the helper
  had gone lazy (DinoDig, 2026-12-03).

## Testing in Studio

### The AI playtester's dead buttons
- **Symptom:** the AI playtester reported buttons that did nothing; two fix rounds went to it.
- **Cause:** its clicks landed ~58 px off (screenshot vs input coordinates); one real bug was in
  a remote's reply.
- **Rule:** treat "button did nothing" as unverified until reproduced by the instance path or a
  hotkey; give every card or menu action a hotkey ([[AI Playtester]]). In the Device Simulator
  x is skewed too (a click aimed at x 564 landed at 502 on a big phone), so read positions from
  the instance, or click by `instance_path` with the simulator off. With the simulator on, MCP
  mouse input may not reach the emulated screen at all (`GetMouseLocation` never moved): give
  the client small debug BindableFunctions (open a window by name, jump to a tutorial step) and
  drive the phone check through them.
- **Example:** HarvestHex, 2026-11-26. Again in ToyFactory M1, 2026-12-02: a "Build toggle ignores
  3 of 4 clicks" finding cost a fix round; with corrected clicks it worked 10 of 10. GemMine round 2,
  2026-12-05: on the Galaxy A06 preset no click landed; `MusicDebug:Invoke("open", name)` and a
  Tutorial `Debug` hook opened every window for the screenshots.

### A test walk that cut nothing
- **Symptom:** a scripted test walk cut no wheat.
- **Cause:** Head Start's free level-ups had paused the solo run on its first cards, and the
  server-side MoveTo didn't move the character anyway.
- **Rule:** pick pending cards first in test scripts; drive the character from the client (MCP
  `character_navigation`) ([[Testing]]).
- **Example:** HarvestHex M3, 2026-11-26.

### Studio restarts are slow
- **Symptom:** a rebuilt `.rbxl` reopened in a new Studio took 2-4 min before Studio MCP listed
  it.
- **Rule:** batch fixes per Studio restart; check several screens per Play before rebuilding
  ([[Studio MCP]], [[Testing]]).
- **Example:** HarvestHex, 2026-11-26.

### A tool flag that did nothing
- **Symptom:** `Pacing.Seed=` changed nothing.
- **Cause:** the override path is `Pacing.Bot.Seed=N`.
- **Rule:** check a what-if override's full config path ([[Economy and Balance]]).
- **Example:** DigPower, 2026-11-22.

### A long string cut off after a rename
- **Symptom:** the Shop's thank-you line was cut off once the game had its longer name.
- **Rule:** a fit check for every long string, run again after any rename ([[Testing]]).
- **Example:** DigPower, 2026-11-23.

### Smooth in Studio, stutter in the real client
- **Symptom:** the owner saw stutter launching the live game on a PC that Studio never showed;
  frame rates measured in a background Studio window read low.
- **Rule:** also check the production Roblox client, and measure performance in a focused window
  (Studio throttles background windows) ([[Testing]], [[Performance and Mobile]]).
- **Example:** DigPower, 2026-11-21 and 11-23.

## Phones and performance

### The tutorial coach covered the window on a phone
- **Symptom:** a read-only UI review computed that on an 844 x 390 phone the tutorial coach card
  sat on the open window's lower rows and price tags and ate their taps; the desktop check had
  passed.
- **Cause:** a 340-tall window leaves free bands above and below it on a desktop, but on a
  phone the window fills the screen, so the coach fell back onto it.
- **Rule:** an overlay that talks over a window reserves its own room: the window it is about is
  built shorter while it shows; over other windows it hides when no band fits. Check overlays
  on the shortest phone preset (Galaxy A06, 800 x 360), not only the desktop.
- **Example:** GemMine round 2, 2026-12-05 (`Root.setWindowRoom`, `Plan.CoachFor`).

### Rocks became balls on phones
- **Symptom:** the rocks fell back to SpecialMesh balls and the bucket to one block, on phones
  only.
- **Cause:** EditableMesh has a per-client memory budget that phones and low-end PCs run out of.
- **Rule:** upload meshes as Model assets and clone them; EditableMesh only as a fallback
  ([[Performance and Mobile]]).
- **Example:** DigPower, 2026-11-23.

### The first hit froze the phone
- **Symptom:** the first rock hit froze a phone for ~1 s; invisible in Studio.
- **Cause:** the first draw of a new particle, pop-up or sound.
- **Rule:** warm up first-time draws and sounds at spawn ([[Performance and Mobile]]).
- **Example:** DigPower, 2026-11-23.

### A loading screen held live players 10-15 s
- **Symptom:** fast in Studio, but on live servers players waited 10-15 s.
- **Cause:** the screen waited for every start-up job, which is slow on live servers.
- **Rule:** don't make players wait for start-up work; a rare hitch beats a long wait
  ([[Performance and Mobile]]).
- **Example:** DigPower, 2026-11-23 (the loading screen was removed).

### A crowd of foes cost 31 ms a frame
- **Symptom:** 400 foes at 8-10 Parts each cost ~31 ms a frame.
- **Cause:** `BulkMoveTo` costs ~4.5 µs per part; part count, not triangles, drives a moving
  crowd's cost.
- **Rule:** count parts per crowd model (about 6 for common foes) ([[Performance and Mobile]]).
- **Example:** HarvestHex M4, 2026-11-26.

### Wide trailer shots ran out of parts
- **Symptom:** a bare or popping field in wide shots.
- **Cause:** the renderer culled to where the screen corners hit the ground, which on a tilted
  camera ran hundreds of studs out and past the part pool's cap.
- **Rule:** far ground draws as cheap slabs or LOD, real detail only near the camera
  ([[Performance and Mobile]], [[Trailer]]).
- **Example:** HarvestHex trailer, 2026-11-29.

## Assets

### glTF came in rotated and dark
- **Symptom:** an uploaded glTF model was rotated and too dark.
- **Rule:** pre-rotate x,z to -x,-z (an FBX turns the same way) and write sRGB colours
  ([[3D Models and Meshes]]).
- **Example:** DigPower, 2026-11-23. GemMine, 2026-12-07: the art spike's first carved wall (FBX)
  faced into the rock until the export pre-turned it.

### Gems drew nothing on the live game
- **Symptom:** on the owner's phone, version 9 showed no gems; the bins filled and the sounds played.
- **Cause (most likely):** the gem meshes were uploaded that day and hadn't passed Roblox's
  processing and review. Studio always draws your own assets, so every Studio test passed.
- **Rule:** check every upload reads `Completed` before publishing, and keep a per-device primitive
  fallback ([[3D Models and Meshes]]).
- **Example:** GemMine, 2026-12-05 (v9), fixed in v10; round 3 waited about 1.5 hours for 8 models.

### Carved meshes drew without their texture
- **Symptom:** every uploaded cave-kit mesh drew as plain Sandstone in the game, while the same
  check run through the Studio MCP's `execute_luau` said the MaterialVariant was fine.
- **Cause:** a game script can't read `MaterialVariant.ColorMap` ("lacking capability Plugin"). The
  code read it inside a `pcall` to test that the variant had a map; the read failed, so every piece
  skipped the variant. `execute_luau` runs with plugin capability, so the check passed there.
- **Rule:** test a variant by existence (`MaterialService:FindFirstChild(name)` and
  `IsA("MaterialVariant")`), never by reading its maps from game code. Verify game code with a
  readout from the running game, not by re-running its logic in `execute_luau` ([[Roblox Gotchas]]).
- **Example:** GemMine, 2026-12-08 (round 4 Phase 1b; fixed before version 13).

### Owner-uploaded music stayed silent
- **Symptom:** a music track the owner uploaded didn't play in the game.
- **Cause:** audio must be shared with (granted to) the experience before it plays.
- **Rule:** grant every uploaded sound to the experience as part of the upload step
  ([[Sound and Music]]).
- **Example:** DigPower, 2026-11-22.

### A live patch through execute_luau didn't change the game
- **Symptom:** a module edited or re-required through the Studio MCP's `execute_luau` changed
  nothing in the running game; a window opened that way didn't appear.
- **Cause:** the MCP's code runs with its own `require` cache: the game's scripts keep the
  module they already loaded.
- **Rule:** to change game code, edit the source, rebuild the place and restart Studio; drive the
  UI with real input (clicks by `instance_path`, keys), not by calling the game's modules
  ([[Studio MCP]]).
- **Example:** SpiritDrift, 2026-12-03 (a trailer shot's lead-in "didn't run" until a rebuild).

### Studio QA forks ran out of turns with Studio open
- **Symptom:** two Studio QA subagents hit their turn limit mid-test and left their Studios
  running (the orchestrator killed them by pid).
- **Cause:** a broad brief; the close step was last and never reached.
- **Rule:** a Studio subagent gets one narrow test, writes its Studio's pid to a file right after
  launch, writes results to disk as it goes, and the orchestrator reaps the pid when the agent
  ends ([[Studio MCP#Studio hygiene]]).
- **Example:** SpiritDrift, 2026-12-02.

### A failed script still got committed
- **Symptom:** conflict markers were committed; another time 4 files gained a BEL character, and
  one replace inserted 450,000 lines.
- **Cause:** `script; git add ...; git commit` ran the commit after the script failed (a
  PowerShell `>` wrote a BOM the script choked on); `\a` inside a heredoc'd Python string became
  BEL; a Python `replace` with an empty search string matched between every character.
- **Rule:** commit only after the script's exit code is 0 and `git diff --stat` looks right; never
  `replace("", ...)`; keep backslashes out of heredoc'd code or use raw strings
  ([[Toolchain#Windows gotchas]]).
- **Example:** SpiritDrift, 2026-12-02.

### Publishing a place said "Server is busy"
- **Symptom:** the Place Publishing API answered `409 Conflict: Save failed. Server is busy`.
- **Cause:** usually Roblox's side, transient. But if the place has collaborative editing (Team
  Create) on and is open in Studio, the 409 never clears: the edit session holds the place.
- **Rule:** retry every 45 s in the background; it went through within a few minutes
  ([[Open Cloud Recipes]]). If it still fails and Team Create is on, turn Team Create off over the API
  (`PATCH /legacy-develop/v1/universes/{u}/teamcreate` with `{"isEnabled": false}`, scope
  `legacy-team-collaboration:manage`); that closes Studio's collaborative session, and later API publishes
  work with Studio open.
- **Example:** SpiritDrift, 2026-12-03 (main v21), transient. GemMine, 2026-12-04: Team Create on, no
  retry helped; `tools/dev.py collab off` fixed it ([[GemMine]]).
