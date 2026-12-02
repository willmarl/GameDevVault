---
tags: [engineering, performance, mobile]
---
# Performance and mobile

Most Roblox players are on phones. Plan every system for a mid-range phone, then check it on a
real one: many phone problems never show in Studio. Phone layout rules (touch zones, text and tap
floors): [[UI and HUD Rules]]. How to test on devices: [[Testing]].

## Test devices
| Device | Why |
|---|---|
| The owner's phone (Galaxy S21 Ultra, Vulkan) | the real-device check at the publish gate |
| Device Simulator: a short phone (Galaxy A06, 706 x 339 after insets), a small phone (iPhone SE / 7, 667 x 375), a big phone, a tablet | layout sweeps; Roblox skill `rbx-device-simulator-lua` |
| The production Roblox client on a PC | hitches and stutter that Studio hides |
Rules:
- **Measure performance in a focused window.** Numbers from a throttled background Studio are
  meaningless ([[Studio MCP]]); say so in any report.
- Studio's own numbers are not a phone's. Profile with the MicroProfiler (Roblox skill
  `rbx-perf-profiling`) and confirm on the device.

## Server size
Every client draws every other player's character, pets, vehicles and effects. Pick server size per
genre and per place ([[Genre Index]]), not Roblox's default 50: small for heavy per-player visuals,
larger for social or shooter games. Set it via Open Cloud; it applies to new servers with no
republish ([[Publishing]]). It can wait until launch.
> Example: DigPower runs 12 (phones draw every excavator; room for a few friends). HarvestHex's
> match place runs 6 (the lobby maximum).

## Part count drives crowd cost
- For anything that moves in numbers (enemies, pets, projectiles), **the number of Parts per model,
  not triangles, sets the cost.** Budget Parts per model (about 6 for a common enemy) and multiply
  by the crowd cap.
- Move many parts with one `workspace:BulkMoveTo` per frame, not per-part CFrame writes.
- Only the collider collides; visual parts are massless, `CanCollide`, `CanTouch` and `CanQuery`
  off.
- Hide small details on other players' models past a distance (about 90 studs).
- **Keep part counts bounded by design:** anything spawned in a stream is destroyed (or pooled) at
  the end of its path. For tycoons, cash parts are destroyed at the collector; for obbies, one
  SpawnLocation for stage 0 and checkpoints as data, not one SpawnLocation per stage
  ([[Tycoon and Idle]], [[Obby and Platformer]]; research, not yet tested by us).
> Example (HarvestHex): 400 foes at 8-10 Parts each cost about 31 ms a frame; BulkMoveTo costs about
> 4.5 us per part. DigPower: an excavator stays under about 120 parts including 7 arms.

## Client-side mass decoration
The design rule (client-only, only what the camera sees, from a shared seed, the server keeps the
state) is in [[World and Level Layout]]. The technique, for fields, crops, grass, rocks or any dense
dressing:
- **Render it on the client only.** The server holds the state as bits (a buffer per cell) and does
  the maths; it never creates the Parts.
- **Draw only what the camera can see.** Keep a fixed pool of Parts and reassign it each sweep to
  the visible, alive cells (a virtualised list), then move them all with one BulkMoveTo. Sweep when
  the camera moves a step, when changes arrive, or a few times a second.
- Derive per-cell variation (height, shade) from a hash of the cell index, so every client agrees
  without sending it.
- **Far away, draw proxies:** simple slabs or low-detail chunks past a distance, merged into greedy
  rectangles, with a blend band so there's no hard edge. Near the player, the real detail.
- A culling box from a tilted camera can run hundreds of studs out and blow past the pool: cap the
  distance, and use far-field proxies for wide shots.
> Example (HarvestHex): `Client/Controllers/WheatRenderer.luau` (a pooled field of ~72k cells,
> 60 fps with ~1,300-1,600 squares on screen), `WheatFarField` + `Shared/FarFieldMath` (about
> 3,100 slab parts for trailer wide shots). DigPower streamed rocks by chunk near the player with
> far chunks as simple proxies.

## Meshes: upload, don't build at runtime
- **EditableMesh has a per-client memory budget that phones and low-end PCs run out of.** When it
  runs out, the mesh silently falls back (a sphere, a block) on phones only.
- Fix: export meshes (glTF), upload them as **Model** assets, load them on the server with
  `InsertService:LoadAsset` into `ReplicatedStorage.Meshes` (set an attribute `Loaded` when done),
  and clone the MeshParts on clients. EditableMesh only as a fallback; keep a graybox fallback until
  the upload exists ([[3D Models and Meshes]]).
> Example: DigPower's rocks became balls on phones until `MeshService` + `Config/Meshes` loaded
> uploaded meshes; HarvestHex copied the loader.

## First-time freezes: warm up at spawn
- The first time a phone draws something new (a particle texture, a material, a light, an image)
  or plays a new sound, its driver can freeze about 1 s: FPS, CPU and GPU drop together. Studio
  never shows it.
- Fix: a warm-up once per session, about a second after the character spawns: draw each new visual
  once in front of the camera at ~0.97 transparency for a couple of frames (moving parts drift so
  trails draw), play each new sound at volume 0, then remove them.
- **Rule: a start-up wait that holds live players 10-15 s is worse than a rare hitch.** A loading
  screen that waited for every warm-up and asset did exactly that on live servers (it was fast in
  Studio), so warm up behind play instead. A short loading screen for a genuinely big map is fine;
  measure it on a live server.
> Example: DigPower `Controllers/WarmUpController`; HarvestHex `Shared/WarmUp.luau` (the generic
> version: `WarmUp.run(steps)`, `WarmUp.ghost(root)`).

## Effects budgets
- Pool pop-ups, damage numbers, trails and ground marks (tread marks that fade).
- Cap live effects per device class (phone vs desktop) with an age-ordered budget: when full, the
  oldest effect goes ([[Combat and Enemies]]).
- Confine screen-space confetti to a small area; phones pay for every full-screen particle.

## Streaming
Both our games ran with `StreamingEnabled = false` and their own near/far rendering. For a big
open map, StreamingEnabled is the engine's built-in version of this page (stream parts in by
distance); design for parts that may not exist on the client yet (`WaitForChild` with a timeout,
never assume a far part is there).

## Phone checklist (per milestone)
- Frame rate late in a session at the worst case (full crowd cap, full field, every effect).
- Every window and the HUD at the small and short phone sizes: nothing under the thumbstick or jump
  button, under Roblox's top bar or the notch ([[UI and HUD Rules]]).
- First hit, first pickup, first level-up: no freeze.
- Meshes are real meshes, not fallbacks.
