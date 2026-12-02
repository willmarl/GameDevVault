---
tags: [launch, workflow]
---
# Publishing

How a repo's build becomes a Roblox game, and how updates reach players. The full launch order is
[[Launch Checklist]].

Web analogy: a **universe** is the project (one game page, one save store, one set of passes and
products); a **place** is one deployable app inside it. Players land on the **start place**; other
places are reached only by teleport ([[Multiplayer and Places]]).

## Create the game once (owner)
No API creates a universe or adds a place, so the owner does it, once:
1. Open the start-place build (`build/<Game>.rbxl`, or `build/<Game>Hub.rbxl` when a hub is the start place), File > Publish to Roblox As... >
   **Create new game**, working title, private.
2. Multi-place games: View > Asset Manager > Places > Add New Place for each other place. Name
   them `<Game>: <Role>` (`<Game>: Match`, `<Game>: Hub`), so a later game with its own lobby
   never gets confused with this one.
3. Open each other build, Publish to Roblox As... > the same game > **that place's slot** >
   overwrite.
4. Publish **every** place before testing a teleport. A teleport to an unpublished or
   not-allowed place fails with error 773 "place restricted".

## Updates
- Rule: **publish to the existing game.** File > Publish to Roblox As... > the game > the right
  place. Publishing a fresh file with plain "Publish" can create a **new universe**; if it does,
  archive it on the Creator Dashboard and publish again to the right one.
- Rule: `open_cloud_invoke` can't send a `.rbxl`, so the owner publishes code. **Batch every code
  change** before asking: one publish per round, every place at once.
- Page text, server size, icon, thumbnails and prices change by API without a republish
  ([[Open Cloud Recipes]]). Anything in code or config (store ids, the on-sale switch) needs a
  rebuild and a republish.
- Add a line to `docs/releases.md` for every publish ([[Post-launch Playbook]]).
- Rule: `build/` holds only the owner's publish files, `<Game>.rbxl` and `<Game>Hub.rbxl` (one
  per place). Agent check copies go to the agent's scratchpad, never into `build/`
  ([[Studio MCP]]).

## Studio access to API services
Game Settings > Security > **Enable Studio Access to API Services**: turn it on only while an agent
needs Open Cloud or DataStore reads from Studio. With it on, Studio play writes live data: test
purchases (free in Studio) land on live leaderboards, and a trailer director that rewrites the save
must refuse to run ([[Testing]], [[Leaderboards]], [[Trailer]]).

## Server size
Roblox's default is 50. Set it per place by the place PATCH (`serverSize`): live for new servers,
no republish. Pick it from what phones can draw and what the game needs socially.

| Genre | Server size | Why |
|---|---|---|
| Incremental simulator | about 12 | Phones draw every player's vehicle or pet; room for a few friends for a friend boost |
| Roguelite match | the lobby cap (e.g. 6) | The pad's party fills one private match; the hub can stay larger |
| Obby / platformer | 20-30 (research, not yet tested by us) | Social, light per player |
| Tycoon | about 6-8 (research, not yet tested by us) | One plot per player on a fixed map |
| Tower defense match | 4 (research, not yet tested by us) | A small co-op party per match |
| Shooter | the mode's team size x2 (research, not yet tested by us) | Fair teams, lag budget |

## Ownership
User-owned vs group-owned decides `game.CreatorId` (the owner's userId vs the group's id). Moving
a game to a group later changes `CreatorId`: anything that recognises the owner (dev panels,
owner-off leaderboards) asks for the group's owner instead (`GameOwner.id()`, [[Leaderboards]]).

> Example (DigPower): one user-owned place, server size 12, created as a new game once and
> updated with "Publish to Roblox As" ever since ([[DigPower]]).
> Example (HarvestHex): a Hub start place plus "Harvest Hex: Match", match server size 6
> ([[HarvestHex]]).
