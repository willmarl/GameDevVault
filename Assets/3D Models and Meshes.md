---
tags: [assets, 3d]
---
# 3D Models and Meshes

From primitives in code to uploaded meshes, and the animation rules that make them look right.

## Primitives first
- MVP models are built from Parts in code (a vehicle body of 60-120 parts, foes with moving legs
  and tails). Good enough for the prototype and for small props, but **hero models get real
  detail before the first owner playtest** (see below).
- Give every part a mesh may replace later a **named attachment** (e.g. `TurretPivot`,
  `BoomBase`, `BucketTip` on a machine), so a mesh swaps in without code changes.
- Rule: **one builder per model.** Shop displays, yard displays and the equipped version all come
  from the same builder, so an upgraded sub-model (a real bucket) never leaves an old primitive on
  a display.
- Shop and product viewports show the **real model with an outline** and its quality details,
  never a primitive stand-in.

## Hero models need detail early
"Primitives are good enough through launch" is too strong for the models the player looks at
most. A hero model is a building or station on the hub's main sight line (the shop, the museum, a
tool stand, a nest). Bare boxes read as unfinished at the first owner playtest.
- Build hero models in code with real detail: a silhouette (roof, trim, awning), a few layered
  parts per feature, a sign and props around them, still from one builder per model.
- Minor props and far scenery can stay simple.
- **Organic props** (shrubs, cacti, rocks, a skeleton) can come from Roblox's own AI mesh
  generation in Studio. *Trial status: being trialled on one prop first, with Parts as the
  fallback if it doesn't hold up; no results yet, so don't plan around it.* A trial prop still
  gets the named attachments and the checks below.

> Example (DinoDig): at the first playtest the owner judged the museum and the stands that hold
> the shovels and bags primitive and asked for more model detail. Detailed Part builds for those
> and an AI-mesh trial for the organic scenery were the fix ([[DinoDig]],
> [[Design and Balance Lessons#Old primitives on display models]]).

## Attractions do the moving
When a toy or machine is the attraction (a lift, an elevator, a screw, a seesaw, a launcher), the
toy itself moves the player's object; never a generic ramp, belt or bridge running under or
through it with the toy as decoration beside it. The object sits in, on or against the toy, and
the toy's motion carries it; at most a short entry and exit stub joins it to its neighbours.
Its geometry and its animation must match the scripted path exactly (nothing floats, sinks or
passes through a wall), and it must be physically believable (a slide banks toward its axis, a
loop's floor faces its centre, nothing twists the object out).
- Every attraction model is checked from the player's distance: would a kid name the toy at a
  glance? A recognisable silhouette, layered detail (trims, bevels, bolts, stripes, wheels with
  hubs), toy colours and finishes over bare grey, smooth curves (short overlapping segments with
  fillers, never saw-tooth joints).
- Give the owner a gallery of every piece/attraction (a dev area) so they can QA them all at once.
- **The actor sits where it acts.** A boxing glove sits behind the object it punches, a seesaw
  pivots in the middle with the object on one end, a vehicle or lift starts at the bottom of its
  own track (never mid-ramp, never driving into the air). Check the first and last frame of
  every motion, not only the middle.
- **Everything stands on what holds it up.** Every placed model's lowest point sits on its
  floor or its support within 0.1 studs: nothing sinks into the plot, nothing hovers. Check it
  in code (each model's bounding box against the floor height), like the coplanar scan
  ([[Testing#Before every owner playtest]]).
- **The quality bar before the owner sees a model:** a fresh subagent looks at a capture of each
  model from the player's distance and names it without being told; a model it can't name, or
  one built from a few plain blocks, is redone before the playtest. Primitive models are what the
  owner notices first.
  > Example (BuildMarbleRun, 2026-12-09/10): "models are just bad, super primitive"; the seesaw
  > didn't read as a seesaw, the screw lift wasn't a screw, the slingshot sank into the plot, and
  > the toy train started mid-ramp and drove into mid-air. Each was a separate owner note.

> Example (BuildMarbleRun, 2026-12-09): in the Dev Gallery the owner found the Twisty Screw Lift,
> the Toy Train Lift, the Bucket Elevator and the Toy Elevator all carrying the marble on a plain
> ramp inside or beside the toy, a Coil Drop that was just a ramp, jagged spiral and loop slides
> that rolled the marble sideways, and models "so primitive" they read as unfinished (a castle
> drawbridge "i dont even know what im looking at"). The xylophone, whose keys are the track,
> was the model to follow. Round 10 reworked them with per-piece channel spans
> (`track = { {u0, u1} }`, `{}` = none) ([[BuildMarbleRun]]).

## Generated meshes -> uploaded Models
For shapes made in code (rocks, a tool head) that must work on phones ([[Performance and Mobile]]):
1. Dump the triangles from the shape module (e.g. `tools/<shape>_export.luau` -> `*_tris.json`).
2. Write a `.glb` in Python with `struct`: positions, normals, flat per-face `COLOR_0`.
3. **Two importer quirks:**
   - Roblox turns a glTF **half a turn about Y**: write vertices pre-turned (x, z -> -x, -z).
   - Roblox stores **COLOR_0 unconverted**: write the sRGB values as they are, not linear (linear
     came out far too dark).
4. Upload as a Model (Open Cloud), name parts `Rock1..RockN`; load on the server with
   `InsertService:LoadAsset`, share in ReplicatedStorage, clone on clients.
5. Verify by **reading vertices back**, not by eye. In Studio also check tint (not grey), facing
   (forward) and moving parts (wheels turn).
6. Ids into `Config/Meshes` and the manifest at once ([[Asset Pipeline Overview]]).

## Other routes
- Tripo or Blender meshes, imported with the Studio MCP `rbx-import-asset` skill onto the same
  attachment names.
- Blender is also good for **map mockups**; the agent reads the `.blend` and builds the hub to it
  ([[World and Level Layout]]).
- Natural things don't sit on a perfect grid: use voxel or Voronoi-style placement.

## Animation
- Follow a reference motion path (the owner may give one as an HTML file). Smooth, realistic
  paths; never triangle-shaped ones.
- Mechanical arms: inverse kinematics for the joints, an extra part so hydraulics read as linear
  actuators (pistons).
- Animate a tool only when a target is in front of it, and never on a target the player can't
  use yet (a locked rock).
- Rule: **fake interactions by timing, not physics.** When two moving things must meet (a bucket
  scooping a rock), sync the timing (after X ms, parent the item to the bucket) instead of
  simulating collision.
- Early-game visuals get the polish: size and pace the starter tool for the first minute;
  jank under heavily stacked late-game upgrades is acceptable.

> Example (DigPower): excavators of 58-117 Parts with named attachments; rocks and the bucket as
> generated `.glb` meshes (`tools/rocks_export.luau`, `bucket_tris.json`,
> `art/models/bucket/make_glb.py`; the importer quirks checked in Studio); IK arms with piston cubes. HarvestHex: 12 field models (the wheat tuft,
> 11 foes) uploaded at Gate C ([[DigPower]], [[HarvestHex]]).
