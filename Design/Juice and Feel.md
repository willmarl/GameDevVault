---
tags: [design, feel]
---
# Juice and Feel

Juice is the feedback that makes an action feel good: motion, pops, flashes, sounds. Feel also
covers the look: art that reads, tiers that escalate, nothing flickering. The house taste (stud
look everywhere, smooth realistic motion, hats that keep hair, spacing) is on
[[Owner Preferences#Taste: look and feel]]; this page is the how-to.

## Feedback on every action
| Moment | Feedback |
|---|---|
| Every gain | A floating "+N": white with a dark stroke, heavy rounded font, sized by value |
| Every hit | Damage numbers, or the tool's icons popping at random over the screen to show damage dealt |
| Pickups in quick succession | **Pitch ramping:** each pickup sound goes up a semitone step, reset after a pause (a combo counter feeding PlaybackSpeed) |
| Big moments (level-up, prestige, legendary, purchase) | A confetti burst |
| Every Robux purchase | A screen effect and sound, bigger for OP items (for example a short rainbow wash in its own layer over the HUD, under the toasts) |
| A badge appears | A short sound, only when it newly appears |
| Hover on a button | Sound and a small grow |

Rules:
- **Something moves and pops in the first second** of play, and early rewards come every ~2 s
  ([[Core Loop and Session Design]]).
- **Respect reduced motion:** confetti, flashes and floating pops shorten to a fade.
- Pops are confined: idle/AFK pops stay in a small area mid-screen; one row per kind, stacked,
  never overlapping ([[UI and HUD Rules]]).
- **The attack and sound rate never drops as power grows.** A new tool or arm must not lower the
  hits per minute; more power should sound faster, never slower.
- Fake a multi-actor interaction by timing (after X ms, parent the item to the bucket) rather than
  simulating collisions: cheaper and it looks the same.
- Warm up first-time effects and sounds at spawn so the first hit doesn't freeze a phone
  ([[Performance and Mobile]]).
- Sound sources and loudness: [[Sound and Music]].

## Hands-on minigames
Crafting and cooking games (Cooking Mama, Papa's games) chain short hand actions: trace, swipe, rub,
drag, hold-and-release, circles. Rules:
- **No short timing windows on moving targets.** A target that moves, a short window, and many repeats
  together make a minigame rage-inducing. Use still targets, wide zones, or scoring by amount (coverage %,
  accuracy %). If something must move, it waits for the player.
- **5-20 s a round, never a hard fail.** The worst grade still finishes the item, just with a smaller tip;
  grades are forgiving (Perfect / Great / OK), with a character's reaction.
- **Vary the input across a chain:** the same gesture several times in a row reads as a chore.
- **Prototype them as a gallery:** one small file per minigame on a shared kit, one card each with
  👍/👎 for the owner, plus a "whole item" mode that chains them like a recipe.
> Example (Bug Cobbler, Gate A 2026-12-16): tracing a pattern, swipe-cutting and the stitch belt were fun;
> tapping each moving centipede leg in a short window to put a shoe on was "not fun and rather rage
> inducing cus short window". Fitting became dragging shoes onto still, glowing feet.

## Menus that feel alive
- An animated bevel shine, a slow animated background (a drifting galaxy or studs), hover sound
  and motion: the CSS-level bells and whistles come from the kit (StudKit Motion).
- A gentle wave or pulse on the key target panel of an upgrade or prestige window.
- Paid and special things look special: **floating world text with colour gradients beats flat
  billboards; paid items get fancier VFX (a black hole, sparkles); OP items get slow
  rainbow-gradient text.**

## Animation
- **Animate only when there's a target in front** (not around: in front). A tool on a locked or
  unowned target must not animate, or it looks usable.
- Motion paths are smooth curves, never triangles; use IK for arms; machine parts that slide read
  as linear actuators (pistons). An HTML motion-path page helps when a motion looks jagged
  ([[Design Process]], [[3D Models and Meshes]]).
- A tool must read as the real tool: real geometry, a real cavity, the opening facing the right
  way.
- **Polish the early game first:** a smaller tool and a slower animation for the starting
  experience. Some jank under stacked late-game upgrades is acceptable.
- Extra tools land in a wave (offset), not in unison.
- Short-lived marks (tread tracks, cut lanes) fade after a few seconds and are pooled.
- **A wrong animation is worse than none.** A lid that swings the wrong way or a door that
  clips through itself reads as broken; a still model reads as fine. If an animation can't be
  checked from the player's view before the owner sees it, ship the model still.
  > Example (BuildMarbleRun, 2026-12-09): the free-reward chest's opening animation was wrong; the
  > owner: "just dont have opening animation at all".

## Visual readability
- **Tiers escalate visually:** early tiers are plain and readable, the top tier has a distinct
  apex look (a colour and a silhouette nothing else has).
- **Weapons must look distinct:** each its own silhouette and colour, never a white glow
  rectangle. The same goes for any set of items the player tells apart in motion.
- One look everywhere: stud-look props next to a cartoon world; chunky blocky rocks beat spheres
  (a sphere fallback on phones is a bug); bright lighting with readable zone colours.
- **Themed set dressing, not abstract shapes:** an idle area built from ore clumps rather than
  floating balls; a crate dispenser that is a machine from the game's world (a dump truck, a
  forklift) with a crate model per tier (wood, steel, gold). One station per tier, each its own
  machine; opening hides the menu so the player watches the machine open it, and the result card
  follows. A pure station builder (`build`, `rig`, `pose(t)`, `Duration`) lets the checks test the
  animation; the client plays it only near the camera and puts every part back.
  > Example (DigPower): forklift / wheel loader / dump truck with wooden / steel / golden crates.
  > Example (HarvestHex): wheelbarrow / tractor loader / farm truck with bronze / silver / gold eggs.
- **Display and shop models use the same builder** as the equipped item, so no display shows an
  old primitive part.
- Head gear replaces avatar hats only ([[Owner Preferences#Taste: look and feel]]).

## No z-fighting
Two flat faces in the same plane flicker, and it gets worse while the camera moves (a spawn
square on a path, a ring on a floor, a flare on a portal).
- **Never overlap coplanar faces.** Lift one (0.05+ studs) or merge them into one part.
- Split a crossing into pieces instead of laying one strip over another.
- **A plot's rim or border against the world ground is the classic case:** a frame laid flush on
  the ground flickers all along its edge. Lift the rim above the ground, or cut the ground to
  the rim's outer edge, so only one face is ever at that height.
- A coplanar check (any two block faces within 0.05 studs that overlap) runs on every builder in
  the check harness ([[Testing]]).
- Fix it in shared art modules so every place gets the fix.
- Textures tile as squares, never stretched into skinny strips.

## Easter eggs
A hidden extra (click a cell 10 times, it becomes a buyable upgrade with a funny line) is fine
when it is visual only: the hitbox and the rules stay the same, so it adds no new test surface.

> Example (DigPower): arms swing in a wave and gain is per bucket hit; tread marks fade; the
> purchase flash is a 0.9 s rainbow (0.35 s with reduced motion). See [[DigPower]].
>
> Example (DinoDig): the owner's first playtest: "z fighting on dig perimeter and ground of world".
> The rim of each dig site lay flush on the ground ([[Design and Balance Lessons#Plot rims flickered on the ground]]).
>
> Example (HarvestHex): Scythe, Sickle and Thresher first read as identical white rectangles and
> each got its own shape and colour; a spawn ring flush with the path flickered until it was
> lifted 0.06 studs. See [[HarvestHex]].
