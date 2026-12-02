---
tags: [design, level-design]
---
# World and Level Layout

How to lay out hubs, play areas and signs. Engineering for hubs and matches (places,
teleports, reserved servers) is on [[Multiplayer and Places]]; rendering budgets on
[[Performance and Mobile]].

## Plan the map before building it
- **Mock it first,** in Blender or on paper. The agent reads the `.blend` export and builds to it.
- **Place by footprint maths, not by eye:** bounding boxes, a grid, BFS for routes. A clean blocky
  arrangement beats scattered props.
- **Measure walk or drive times by script.** In a hub every station is a few seconds from spawn
  (2-5 s worked). When walking anywhere takes over ~10 s, add teleport buttons to the top bar.
- **Leave empty plots** for post-launch features (an event plaza, a new station).
- Generous, consistent spacing, the same at every tier ([[Owner Preferences#Taste: look and feel]]).
  Give buffers in floor squares in config, so the layout check can count them.
- Natural things (rocks, ore, trees) don't sit on a perfect grid: use a voxel or Voronoi
  arrangement.

## The hub
- Small and basic. It holds the stations, not a second game.
- **Reserve the centre** for one big moment: an event plaza, a boss portal, a PVP arena. Nothing
  else spawns there.
- Put the premium item where players look (in front of the main activity). **Make room by moving
  the world,** never park a paid item in a bad spot.
- Display models stand on a platform with a slightly higher platform behind them.
- Every premium display model has a Robux prompt (or a stated reason it doesn't), and every buy
  prompt is big enough to trigger.
- **Keep triggers apart:** a run-up to one pad must not open another (a ramp was opening the spin
  wheel). Keep trigger platforms away from things players want to reach.
- World objects replace HUD buttons: leaderboard posts instead of a Boards button, a mailbox
  that opens "Share your feedback" instead of a Mail button ([[UI and HUD Rules]]).
- Live-ops props (a spin wheel, a free-rewards chest, a limited lot) form one attractions row
  ([[Retention and Live-ops]]).

### Hub with match pads
For games that play in separate matches:
- Pads in the hub. The first player on a pad picks the lobby size (for example 1-6) and the
  options (PVP starts off).
- A countdown (about 20 s) sends everyone on the pad to a private match server. The host can
  start early.
- Each toggle's state is unmistakable on the pad, both on its panel and on a world sign
  ([[UI and HUD Rules]]).
- Name sub-places "<Game>: Hub" and "<Game>: Match" ([[Multiplayer and Places]]).

## Play areas
- **Resource beds are packed to the brim.** A field, crop or ore bed shows no ground until the
  player cuts it. Graybox it as one full tile per grid square (pixel art you cut), never sparse
  sticks or clumps with gaps. A cut path shows contrasting ground. Wide clumps (~80% of the grid
  step) at knee height don't hide the player or small enemies.
- **Mass decoration renders on the client only,** only what the camera sees, from a shared seed;
  the server holds the state and does the maths ([[Performance and Mobile]]).
- Far detail uses lower detail or a proxy; near detail is the real thing.
- Roofs and ceilings must not block the camera: a roof visible only from the hub, ceilings high
  enough that floating labels aren't clipped.
- Floating zone labels (name plus HP or tier) sit ahead of the player.
- Secondary areas get background props and shrubs; nothing clips into a wall. Seeded placement.
- Barriers keep players from dropping into areas meant for later.
- Large roaming maps get a minimap in the match (not the hub) showing the player and home
  ([[UI and HUD Rules]]).
- Flat surfaces never overlap coplanar: see the z-fighting rule on [[Juice and Feel]].
- Textures tile as squares, never stretched into long skinny strips.

## Signs
- Big enough to read from where players stand, and placed next to the thing they describe.
- Floating text with gradients and effects beats flat billboards; paid zones get VFX.
- Remove old signs when an area is rebuilt; they end up inside walls.

> Example (DigPower): stations around the spawn with the mine north, the AFK pit east, misc
> (pets, boards, spin) south and the vehicle Yard west, the event space in the middle, World 2
> as a quarry spiral with the same hub copied. See [[DigPower]], [[Incremental Simulator]].
>
> Example (HarvestHex): Barn north, hat rack west, egg stand east, 4 match pads south, each
> 2-4 s on foot; 37-hex match map with the centre cell kept for PVP and the boss portal. See
> [[HarvestHex]].
