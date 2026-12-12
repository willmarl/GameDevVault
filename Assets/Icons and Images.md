---
tags: [assets, images]
---
# Icons and Images

UI icons, pass and product images, and any 2D art the game shows. Page art (thumbnails, the page
icon) is on [[Store Page and Art]]; the upload calls on [[Open Cloud Recipes]].

## The rule: no emoji
Rule: **no emoji as icons, not even as placeholders, in a Roblox build** (HUD, cards, config
`Icon` fields). Use a StudKit icon (`icon = "coin"`) if one fits; otherwise generate one with the
owner's image generator ([[Environment]]; by default StudKit `tools/thumbgen`'s icon prompts)
the same day the thing is added. Emoji are only OK in a throwaway HTML
prototype. (They stay forever once in, and look cheap next to the kit's art. The game page
description is the one place emoji belong: [[Store Page and Art]].)

In order:
1. A UI-kit icon fits (StudKit `Core/Icons`, ~45 keys): use it.
2. Otherwise generate it when the item enters the config: add it to `prompts.json`, run
   `gen_icons.py`, pick from the contact sheet, `process_icons.py`, upload, put the id in the
   config's `Icon` field. Batch a whole new set (all weapons) in one lease.
3. Until the upload is done, a plain kit icon (`star`, `lock`) stands in, never an emoji.

## The rule: no flat images (hard rule, owner 2026-11-30)
Every image in the UI is a **detailed icon** in the shaded cartoon style (thick navy outline,
cel shading, highlights), like DigPower's HUD: StudKit `Core/Icons` or a generated one. Never a
flat, primitive-looking graphic. The owner: "why does the gift logo look primitive like
something you made. should use icon just like excavator game has".
- **The trap:** StudKit's `Primitives/Icon` looks a name up in `Core/Assets` BEFORE
  `Core/Icons`, and Assets holds FLAT versions of `coin`, `check`, `lock`, `gift`, `star`,
  `trophy` and `plus`. So `icon = "gift"` drew a flat blue box while DigPower's HUD (which reads
  `Core/Icons` directly) drew the pink box with a bow. Until StudKit is fixed, check those seven
  keys in every game.
- Example (HarvestHex, 2026-11-30): the Gifts button; fixed by pointing `Assets.gift` at the
  Icons image (HarvestHex 22dd0f9). The other six were still flat in HarvestHex and DigPower.

## Icon set rules
- One generated set in one style: no mix of glyphs, 3D renders and emoji, no primitive SVG
  look.
- **One icon per meaning**: never reuse a currency's icon for something else (it reads as buying
  that currency).
- A currency or pickup must explain itself: a cartoony icon of the thing (an XP badge), not an
  abstract gem or a word.
- Icons sit clipped inside their frame (overflow hidden) with complete outlines in every state
  ([[UI and HUD Rules]]).
- Make a generic template set (coin, gem, lock, star, gift...) plus the game's own icons.
- **An item's icon shows its model.** Same object, same main colours, same shape: a wooden
  track is not drawn as toy bricks. Make item icons after the models exist, from a capture of
  the model as the reference image, and before every owner playtest put each icon beside a
  capture of its model on one contact sheet and redraw the ones that don't match
  ([[Testing#Before every owner playtest]]).
  > Example (BuildMarbleRun, 2026-12-12): the owner spotted the Block Straight's toy-brick icon on
  > a wooden track; the icon-vs-model sheet then found 16 more to redraw or recolour.

## The prompt template (one style across a whole set)
```
A single 2D casual mobile game UI icon of {subject}, centered, isolated on a solid pure white
background. Cartoon vector art style with a thick dark navy-blue outer outline, simplified
toy-like proportions, {details}. Clean cel-shaded game asset, vibrant saturated colors, no
ground, no dirt, no shadow, no text.
```
e.g. subject "a chunky yellow construction excavator in a three-quarter side view", details
"black treads, gray metal scoop bucket, glossy blue cab window". Only `{subject}` and `{details}`
change per game.

## Workflow
- Tools for a local ComfyUI + Flux 2 Klein server (when [[Environment]] lists one):
  `tools/icons/` from StudKit (copy into the game): `gen_icons.py` (standard library only; takes
  a lease if the server needs one, heartbeat thread, release in `finally`), `workflow_flux2.json`
  (the ComfyUI API workflow; node `"4"` sets width and height), `process_icons.py` (cut-out + trim),
  `tools/brand/gen_brand.py` (any size, reuses gen_icons). About 45 s per batch of 4 at 1024².
- `prompts.json`: a template + items `{name, subject, details, seed, pick}`. Output
  `OUTDIR/<name>/a<attempt>_<k>.png` (k = image in the batch of 4) + `gen_log.jsonl`.
- Contact sheet with ffmpeg `tile` (`drawtext` crashes on some Windows builds); pick; record `seed` + `pick` so a
  rerun reproduces the winner. Seed scheme: item seed x 100 + attempt; a batch of 4 shares it.
- White background -> cut out to transparency; for circles, an alpha mask a few pixels inside the
  outline drops the white halo (check on a dark background).
- Short quoted names render correctly as text in images (a studio name in quotes).

## Sizes and uploads
- UI icons at 512 px; Roblox downsizes every upload to 1024 px max.
- **Pass images are shown in a circle**: keep the subject inside ~86% of the radius
  ("circle-safe" copies in `art/icons/passes/`); check by eye at 150 and 48 px.
- Upload as Decal (or Image) through Open Cloud; the UI needs the **image** id. After the first
  upload, load one in an ImageLabel: blank means a decal id, so resolve the image id
  ([[Open Cloud Recipes]]).
- Ids go in `Config/Images` and `art/icons/uploads.json` at once; an `Images.icon(art, fallback)`
  helper returns the uploaded image or the kit icon while the id is 0.

> Example: DigPower's 23 icons in one style from this template; HarvestHex's 45 UI icons plus 7
> circle-safe pass images ([[DigPower]], [[HarvestHex]]).
