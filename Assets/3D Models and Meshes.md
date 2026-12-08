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

## Generated meshes -> uploaded Models
For shapes made in code (rocks, a tool head) that must work on phones ([[Performance and Mobile]]):
1. Dump the triangles from the shape module (e.g. `tools/<shape>_export.luau` -> `*_tris.json`).
2. Write a `.glb` in Python with `struct`: positions, normals, flat per-face `COLOR_0`.
3. **Two importer quirks:**
   - Roblox turns a glTF or an FBX **half a turn about Y**: write vertices pre-turned (x, z -> -x, -z).
     GemMine's carved kit (FBX) keeps a list of which pieces the export turns.
   - Roblox stores **COLOR_0 unconverted**: write the sRGB values as they are, not linear (linear
     came out far too dark).
4. Upload as a Model (Open Cloud), name parts `Rock1..RockN`; load on the server with
   `InsertService:LoadAsset`, share in ReplicatedStorage, clone on clients.
5. Verify by **reading vertices back**, not by eye. In Studio also check tint (not grey), facing
   (forward) and moving parts (wheels turn).
6. Ids into `Config/Meshes` and the manifest at once ([[Asset Pipeline Overview]]).
7. **Before you publish, check every upload has passed Roblox's processing and review.** Studio always
   draws your own assets, but the live game draws nothing for a mesh that isn't through yet. Ask the
   public thumbnails API (`https://thumbnails.roblox.com/v1/assets?assetIds=...&size=420x420&format=Png`,
   no key): `Completed` means through; `Pending` or `InReview` means wait; `Blocked` means rejected. The
   Assets API's `moderationResult` needs the `asset:read` scope, which upload-only keys lack.
8. **Keep a primitive fallback for every mesh,** and decide it on the device: preload the meshes on
   join (`ContentProvider:PreloadAsync` on SpecialMesh or MeshPart instances, with the status callback)
   and draw the built-in shape for any that fail.

> Example (GemMine): version 9 showed no gems on the owner's phone, while the bins filled and the
> sounds played. The gem meshes had been uploaded the same day. Version 10 added the preload with a
> per-device fallback. Round 3 waited for 8 new models to read `Completed` (about 1.5 hours after
> upload) before publishing (`tools/art/review_status.py --thumbs`).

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
