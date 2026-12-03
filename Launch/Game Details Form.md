---
tags: [launch, reference]
---
# Game Details Form

The Creator Dashboard page an agent fills at launch: the game > Publish settings > **Game
details** (`create.roblox.com/dashboard/creations/experiences/<universeId>/game-details`). With
this page, the agent can fill it without researching the options again. Saving changes the live
page, so get the owner's yes first. What to write in each field: [[Store Page and Art]].

## The fields and their limits
| Field | Limit | Notes |
|---|---|---|
| Name | 50 characters | An update tag in brackets, then the name. Also settable by Open Cloud (place PATCH `updateMask=displayName` on the start place) |
| Promotional text | **25 characters** | "Displays secondary or temporary information about your game". It is the input's maxlength: longer text is cut silently. Write it to fit |
| Description | 1,000 characters | The emoji "Welcome / HOW TO PLAY" form. Open Cloud: `updateMask=description` |
| Genre | one of the list below | **Locked after a save.** The docs say 3 months; one save showed "Changes restricted" for about a month. Treat it as a one-time choice. Dashboard only |
| Subgenre | depends on the genre | Optional: None is fine when nothing fits |

Icon, thumbnails and the video come from the start place (their own pages). Devices and voice
chat aren't on this page: set them over Open Cloud ([[Open Cloud Recipes]]: a new game starts with
Console and voice chat on). The Name counter counts UTF-16 units (an emoji counts as 2), and the
genre lock showed "Changes restricted until" a date 30 days later (DinoDig, 2026-12-03).

## Genres and subgenres (Roblox's list, checked 2026-11)
Roblox charts each genre in its own top and trending sorts, and may re-label a wrong pick (the
owner can appeal). Rule: **pick the genre of the core loop**, not of a side system.

| Genre | Subgenres | Examples |
|---|---|---|
| Action | Battlegrounds & Fighting · Music & Rhythm · Open World Action | |
| Adventure | Exploration · Scavenger Hunt · Story | |
| Education | (none) | |
| Entertainment | Music & Audio · Showcase & Hub · Video | |
| Obby & Platformer | Classic Obby · Runner · Tower Obby | [[Obby and Platformer]] |
| Party & Casual | Childhood Game · Coloring & Drawing · Minigame · Quiz | |
| Puzzle | Escape Room · Match & Merge · Word | |
| RPG | Action RPG · Open World & Survival RPG · Turn-based RPG | the alternative for a roguelite (level-ups, stats) |
| Roleplay & Avatar Sim | Animal Sim · Dress Up · Life · Morph Roleplay · Pet Care | |
| Shooter | Battle Royale · Deathmatch Shooter · PvE Shooter | [[Shooter and Combat]] |
| Shopping | Avatar Shopping | |
| Simulation | Idle · Incremental Simulator · Physics Sim · Sandbox · Tycoon · Vehicle Sim | +1 games: Incremental Simulator ([[DigPower]], [[Incremental Simulator]]); Tycoon ([[Tycoon and Idle]]) |
| Social | (none) | |
| Sports & Racing | Racing · Sports | |
| Strategy | Board & Card Games · Tower Defense | [[Tower Defense]] |
| Survival | 1 vs All · Escape | Survivors-likes: Survival -> None ("survive, escape or defeat something threatening them" is the loop; neither subgenre fits) ([[HarvestHex]], [[Roguelite Survivors]]) |
| Utility & Other | (none) | |

The same list with Roblox's internal ids (e.g. `simulation` / `incremental_simulator`), for a
script or a check: [genres.json](../Reference/genres.json), read from the dashboard's dropdowns.

Source: create.roblox.com/docs/production/publishing/experience-genres (the descriptions of each
genre and subgenre are there).

## Agent recipe
- The Dashboard's own endpoints called with a cookie can be blocked by Roblox's web firewall
  (a description PATCH got 403). Don't retry or work around it: fill the form in the built-in
  browser. The pages are `.../experiences/<universeId>/game-details` and `.../content-rating`
  (`/configure` and `/audience` were 404 in 2026-12).
1. Pick the genre and subgenre from the table, and the name, promo text and description.
2. Ask the owner once, naming the lock: "Genre X / Y (locked for weeks after saving), title ...,
   promo ...; save?"
3. On yes: in the built-in browser (owner signed in), fill the fields, **read the input values
   back** (the maxlength cuts text silently), Save, and reload to confirm.
