---
tags: [assets, pipeline]
---
# Asset Pipeline Overview

How art, audio and 3D get from an idea into a Roblox game: who makes them, with what, when, and
how they are uploaded and tracked.

## When
- **MVP art is primitives**: Parts built in code, UI-kit icons, no music. Ship the loop first.
- **Icons the day an item enters the config** (never an emoji stand-in) ([[Icons and Images]]).
- After the core loop is approved, in this order: **store, SFX, BGM, icons and thumbnails,
  trailer** ([[Launch Checklist]]).
- Real 3D models replace primitives later, on the same attachment names, without code changes
  ([[3D Models and Meshes]]).

## Art direction first
- Rule: give the art direction as **named game aesthetics** ("WC3 human / SC2 terran: mechanical,
  cool"; "stud-look cartoon, bright lighting") and make **concept art first**, before modelling.
- Show options: contact sheets or an HTML concept page with a recommendation; the owner picks
  ([[Design Process]]).
- One style per game: the stylised stud look everywhere; realistic materials next to cartoon ones
  look wrong ([[Owner Preferences]]).
- Use what the owner already supplied first: a UI kit `.rbxl`, a Blender mockup, reference
  screenshots, a workflow JSON. Owner drops go in the project's folders (`art/`, `refs/`), never
  Downloads; read subfolders recursively.

## Tools
| Asset | Tool | Page |
|---|---|---|
| UI | The StudKit UI kit (blocks, icons) | [[UI and HUD Rules]] |
| Icons | The owner's image generator ([[Environment]]); default StudKit `tools/thumbgen` icon prompts | [[Icons and Images]] |
| Thumbnails, page icon | StudKit `tools/thumbgen` (a paid image API) | [[Store Page and Art]] |
| SFX, music | The owner's sound generator ([[Environment]]); default earshot's catalogue; ranked with earshot | [[Sound and Music]] |
| 3D | Parts in code; generated meshes as `.glb`; Tripo or Blender via `rbx-import-asset` | [[3D Models and Meshes]] |
| Trailer | The in-game director + ffmpeg assembler | [[Trailer]] |

## Cost and approval
- Uploading to Roblox through Open Cloud is **free** (no Robux, no credits).
- Paid generation (an image API, a wrapper site's credits) costs real money: state the cost and
  get the owner's yes for the amount before running it. Log what each batch cost.
- The owner's MCP permission grant at Gate C is the approval to upload the game's assets under
  their account ([[Launch Checklist]], Phase 2).
- Never use the owner's browser cookies or stored credentials for uploads: use Open Cloud
  through Studio MCP ([[Open Cloud Recipes]]).

## Uploads and ledgers
- Everything goes up through Open Cloud `POST /assets/v1/assets` (Decal / Image, Audio, Model),
  polled to done ([[Open Cloud Recipes]]).
- Rule: **every created id goes into its config and its ledger at once**, and the checks compare
  them (`art/icons/uploads.json`, `art/sound/uploads.json`, `art/models/.../manifest.json`,
  `art/thumbnails/README.md`, `docs/robux-ids.tsv`). Never re-upload a ledger row that has an id.
- Moderation takes minutes to hours: audio stays silent and images blank until approved.
- Audio uploaded by **another account** (e.g. the owner's own upload, when the game is not theirs
  or is group-owned) must be **granted to the experience** in the asset's permissions before it
  plays.
- Every asset spot in code has a fallback (a UI-kit icon, silence) while its id is 0, so uploads
  show up without code changes.
- Split upload lists across parallel agents (icons, sounds, models, page images)
  ([[Parallel Agents]]).

> Example (HarvestHex at Gate C): 45 icons, 37 sounds, 12 models and 6 page images uploaded by
> five agents in one pass, every id in its config and ledger ([[HarvestHex]]).
