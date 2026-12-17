---
tags: [design, controls]
---
# Camera and Controls

Pick the camera from the genre, state it in the plan, and make every control work with a mouse,
a touch thumbstick and a gamepad.

## The default
- **Default: Roblox's free 3D camera, with no camera lock.**
- **Lock or fix the camera only when the game is clearly built for a fixed view,** and say so in
  the plan.
- **The prototype's camera is not the spec.** A top-down HTML prototype does not make a top-down
  Roblox game ([[Design Process]]).

## By genre
| Genre | Camera | Movement and aim | Notes |
|---|---|---|---|
| Incremental simulator | Free 3D third person | WASD / thumbstick; the verb acts on its own or on click | tested ([[Incremental Simulator]]) |
| Roguelite survivors | Fixed tilt from above, like an RTS (StarCraft 2, Warcraft 3) | Move only; weapons fire on their own; instant turn | tested ([[Roguelite Survivors]]) |
| Obby / platformer | Free 3D third person, zoom allowed | Default jump and run; shift lock optional | research, not yet tested by us ([[Obby and Platformer]]) |
| Tycoon / idle | Free 3D third person | Walk to buttons and pads | research, not yet tested by us ([[Tycoon and Idle]]) |
| Tower defense | Fixed or orbit camera from above the map | Tap to place and upgrade | research, not yet tested by us ([[Tower Defense]]) |
| Shooter | First person or over-the-shoulder with mouse lock | Aim with the mouse or right thumb, fire button on touch | research, not yet tested by us ([[Shooter and Combat]]) |
| Factory / grid builder | **Free 3D camera, also while building** (owner pick) | Walk and build at once; the ghost snaps to the grid tile under the mouse or finger, translucent blue = can place, red = can't; touch: tap places, quick drag turns the camera, hold then drag lays a belt line | ToyFactory, 2026-12-02: built with a fixed top-down build view; the owner dropped it for the free camera before Gate B |
| Physics-gun objective shooter | **First person only** (owner pick) | Mouse aim; the wheel is the hold distance, so no camera zoom | HaulBrawl, Gate B 2026-12-02: built with both views, the owner scrapped third person |

## Rules
- **A fixed tilt** is slightly tilted down, not straight down, so characters read.
- **Characters whose weapons hit in front turn instantly:** Humanoid AutoRotate off, snap to the
  move direction. Roblox's default turn-around breaks kiting.
- **Don't make players aim when aiming isn't the fun.** The tool acts where the player or
  vehicle faces.
- **A hit verb never moves the character.** Pressing smash/mine/swing swings at once where the
  player stands, and whiffs when nothing is in reach. No auto-walk to the nearest target, no
  dash or lock-on: a script taking over movement for half a second feels like a glitch.
  > Example (ScrapSpire, 2026-12-16): a MoveTo walk-to-the-junk read as "quick dash lock on ... kinda
  > jarring"; the owner: "get rid of auto move and let player swing even if nothing nearby".
- **A control toggle has a plain-language name and lives in Settings,** not on the HUD (for
  example "Face Forward": the action locks toward the goal while the camera stays free).
- **One-hand play** is a nice extra on phones: a toggle that points the action at the goal so
  the player only steers.
- **Under a fixed camera, the view is a fairness rule:** a minimap or radar shows nothing the
  camera wouldn't, except where the players are ([[UI and HUD Rules]]).
- **Roofs and walls must not trap the free camera:** a roof visible only from outside, ceilings
  high enough ([[World and Level Layout]]).
- **Tall solid walls around a small room collapse the camera to first person.** Roblox's default
  camera (Poppercam, `DevCameraOcclusionMode` Zoom) pulls in to the first part between it and the
  player that is `CanCollide` and under 0.25 transparency, so a narrow room with tall walls close
  behind the spawn leaves the camera 2-8 studs out. Build the tall walls as a visual part with
  `CanCollide` off plus an invisible collider (`Transparency` 1, which the camera ignores), and
  keep a thin solid strip on the far side so the camera never ends up in the next room. Never
  lock or script the camera for this; measure the distance at the spawn and the back row in Studio.
  > Example (RetailHideout): the 12 x 16 hideouts sat between 20-stud stock-room bands; the
  > camera sat 2-8 studs out until the bands became pass-through bodies with colliders
  > ([[RetailHideout]]).
- **Touch:** keep the thumbstick and jump zones clear of every button and window; a "Play" or
  "walk to" action cancels the moment the player steers.
- **Mouse-locked games:** a `Modal` button inside a ScrollingFrame frees the first-person cursor
  even while hidden. Bisect cursor-lock bugs in real play ([[Roblox Gotchas]]).
- **First-person shooters need a cursor key.** Players expect C or V (Roblox FPS habit) to
  toggle a free cursor for menus and HUD buttons: a press frees it, the next locks it, a key
  typed into chat or a text box never toggles, and a respawn locks it again. Free it the way the
  rule above allows (one tiny invisible `Modal` button shown only while free, in its own
  ScreenGui). While it is free, mouse buttons go to the UI, never to the gun. Hold-to-free keys
  (Left Alt) stay holds: as a toggle, Alt+Tab flips them and the player returns to a cursor that
  no longer turns the view.
  > Example (HaulBrawl): the owner asked for C / V like other Roblox FPS games (2026-12-03);
  > Left Alt stayed a hold after the Alt+Tab bug ([[HaulBrawl]]).
- **A follow-camera button for things that move on their own.** Builder and tycoon games where
  objects travel along something the player built (marbles on a track) offer a "watch" button
  (for example "Watch the marbles") that makes the camera follow the moving objects of the
  player's own build. The player can still orbit and zoom while it follows. **It is a hard
  toggle:** only its button (or its key) ends it; while it is on, character movement is
  switched off, so a held W or a jump never cancels it. With nothing out to follow (between
  runners, mid-respawn) it waits at the spawner, never in the middle of the plot
  ([[UI and HUD Rules]]).
  > Example (BuildMarbleRun, 2026-12-08): requested by the owner as a watch-the-marbles camera
  > ([[BuildMarbleRun]], [[Tycoon and Idle]]). On 2026-12-09 the owner asked for the hard toggle:
  > holding W and pressing V dropped the camera at once, and starting it mid-respawn parked it
  > mid-plot.
- **Never take the camera away from a new player.** No intro flyover, no cinematic on the first
  build, no timed "watch your first marble" camera, no camera switch when a mode opens: the
  player's own free camera stays. Offer a watch button instead.
  > Example (BuildMarbleRun, 2026-12-12): the owner removed the 7 s camera ride on the first
  > marble ("remove the 7sec cam on first marble"); earlier, build mode jumping to an overhead
  > view had been removed too.
- **Story cutscenes are the exception, when the owner asks for them:** a short opening and ending
  that frame the story (about 25-90 s), unskippable only the first time, never during play, and
  never a camera move in the middle of the loop.
  > Example (ScrapSpire Gate B, 2026-12-16): the owner asked for the climb to open with the survivor
  > emerging from the bunker and to end with the Sudo cutscene, "basically have beginning and
  > ending in game cutscene" ([[ScrapSpire]]).
- **Gamepad:** default movement works for free with the built-in character controller; every
  window action needs a button, not only a click.

## Vehicles
- For a vehicle with a turret or arm: WASD or the thumbstick drives the tracks or wheels, the
  body or turret looks where the camera looks (at a capped turn rate), so the player can drive
  one way and act another.
- No manual aiming: the tool acts where the vehicle faces.
- A "Face Forward" toggle locks the turret toward the goal while the camera stays free. It goes
  in Settings, not on the HUD.
- **Forward runs** (sail, fly, launch): a chase camera behind and above the vehicle while the
  run is on, steering left and right with the default move input; the free 3D camera comes back
  the moment the run ends. This counts as a game built for a fixed view, so the plan says so
  ([[Incremental Simulator#Distance runs]]).
  > Example (SailHome): the chase camera follows the duck while sailing; the island hub uses
  > the free camera ([[SailHome]]).
- Animate the tool only when there is a target in front of it ([[Juice and Feel]]).

> Example (DigPower): tank controls, the turret follows the camera, and a Face Forward toggle in
> Settings points it down the dig path ([[DigPower]]).
>
> Example (HarvestHex): a fixed RTS tilt, instant turn, the whole loadout on the HUD, wheat drawn
> only inside the camera's ground rectangle ([[HarvestHex]]).
