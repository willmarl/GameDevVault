---
tags: [launch, marketing, art]
---
# Store Page and Art

The game page: name, description, promo text, icon, thumbnails and the video. The fields and
their limits are on [[Game Details Form]]; the upload calls on [[Open Cloud Recipes]]; the order
on [[Launch Checklist]].

## Naming
- Rule: **the agent picks the name** as the search expert. The owner reviews but doesn't need to
  invent it.
- A good name = a short brand + the genre's search word + the verb: "Harvest Hex: Scythe
  Survivors" (brand "Harvest Hex", search word "Survivors", verb "Scythe"). The brand part comes
  first so it still shows when a phone tile cuts the end.
- Check: under 50 characters with the update tag; no word that reads badly to kids; not
  confusable with a famous game; says the genre to someone searching.
- Give 3-4 options in a table (name, why, against) with a recommendation.
- Rule: **the final name is set before the trailer is assembled and before thumbnails carry
  text.** A game renamed after its marketing had to redo it. AI working names are placeholders.
- Rule: the name lives in **one config** (`Config/Game.name`); the Shop thank-you line, mail,
  signs, trailer cards and page PATCH all read it. After a rename, every long string gets a fit
  check ([[Testing]]).

## Title
- Format: an **update tag in brackets, then the name**: `[🧪 EVOLUTIONS] Harvest Hex: Scythe
  Survivors`. Swap the tag each update ([[Post-launch Playbook]]).
- Genre variants: incremental simulators put the "+1" first (`[⛏️] +1 Strength Excavator`), the
  genre's front-page convention ([[Incremental Simulator]]).

## Description and promo text
- Rule: **the game page description uses emoji**: the "Welcome to" form, "HOW TO PLAY:" with one
  emoji per line, a hook, the like + group ask. Emoji stay out of the in-game UI
  ([[Icons and Images]]).
- Shape: "Welcome to <Name>!", one selling hook line, "HOW TO PLAY:" with one emoji + verb per
  line (4-6 lines), what's new, "Like & join the group for rewards and update news".
- Every claim is true in the game today. Don't mention the store or anything unfinished. Asking
  for likes is fine; rewarding them is not ([[Policy and Safety]]).
- 1,000 characters max. Count with `utf8.len` and keep emoji as `\u{...}` escapes in the config.
- **Promotional text:** 25 characters max, cut silently: `Evolve. Survive. Harvest!` (25).
- Rule: **save the drafted text in the repo** (`Config/Game`) and copy it into the case study, so
  the next update starts from it.

## Thumbnails
Study the front page first: the owner keeps folders of thumbnails from other games; read every
image in them before drafting ([[Design Process]]).

Rules (any genre):
- A polished "Roblox render" look, not a raw screenshot: a thick dark sticker outline round the
  subject, saturated colours, a bright sky. No dark scenes.
- **One huge subject** (50-75% of the height), low 3/4 camera, an exaggerated face.
- Text: none, or one 2-3 word feature line ("LEVEL UP!", "6 PLAYER CO-OP"), **never the title**.
- It must show the real game (Roblox's rule): real characters, foes and places, from real
  captures. Logos and branding over real gameplay are fine.
- No player's avatar or shirt art in a generated image: recolour the test avatar to a plain
  character in your own Studio copy before capturing references.
- Make 3-5 or more. More is better for the home page A/B test (Roblox picks one per player and
  keeps click stats).
- Re-check every thumbnail against the final art before launch; regenerate any that show
  replaced models or old fields.

Genre variants:
| Genre | What works |
|---|---|
| Stud-look cartoon (any) | A green studded baseplate, a saturated cyan sky with fat clouds; exaggerated faces, even on vehicles |
| Incremental simulator | Floating "+1"s round the edge (white, heavy outline, slightly rotated); a before -> after split with an absurd rainbow number; "many of X" fanned round the hero |
| Roguelite survivors | The hero mid-horde; the level-up cards; the boss for scale; co-op squad; meta (hats, pets) |
| Obby / tycoon / TD / shooter | (research, not yet tested by us) the hardest jump; the finished base; the defended lane; the hero pose with weapon |

## Icon
- One object or one face, front view, filling the square, a bold colour field that stands out
  from the genre's neighbours (many simulators are green and blue).
- Must read at 150 px (check a scaled copy). No game name needed.
- 512 x 512 upload.

## Making the art
- Rule: **the page icon and thumbnails are generated on Atlas Cloud** (StudKit `tools/thumbgen`)
  from real Studio captures. Real captures alone (cropped and captioned) are references, not the
  finished art. It costs money, so ask the owner for the cap (usually $2-3 a game: one icon and
  5 thumbnails at 3-4 takes each, plus a retry) at the gate where the other spends are asked; if
  there is no yes yet, ask, don't ship screenshots instead.
  > Example (BuildMarbleRun, 2026-12-12): the page went up with captioned Studio screenshots and
  > no Atlas run, because the spend had not been asked for. The owner: Atlas is required, it is
  > usually $2-3; approved $2, cap $3.
- **Study the niche before writing briefs** (free, no key): StudKit `tools/thumbgen/research.py`
  pulls the genre's most- and least-played thumbnails (and icons with `--kind icon`) into two
  contact sheets and a `references.md`. Count what the top games do differently, write the
  counts into its Findings, and base the briefs on them; where the niche disagrees with the
  general rules in `prompts/thumbnail.md` (never the genre word, 2-3 subjects, a render not a
  screenshot, bright, 5+ images), the niche wins. Keep the study in the game's `art/research/`.
  The images are other creators' work: patterns only, never `refs`.
- Generate with an image model, using the approved hero image as the **style** reference and real
  Studio captures as **subject** references, so the set is one family. Contact sheet per item, the
  owner or the agent picks, seeds and prompts logged ([[Icons and Images]]).
- Tool used: StudKit `tools/thumbgen` with a `job.json` (Atlas Cloud `google/nano-banana-2/edit`
  at 1K, about $0.08 an image). It is paid: confirm the budget with the owner
  ([[Asset Pipeline Overview]]).
- Finish: centre-crop 16:9, scale to 1920 x 1080; the icon to 512.
- Upload as **Open Use Image** assets, set icon and previews with alt text, read back.
- Prep the art early: thumbnails can be made as soon as the core look is approved, and redone
  after the art pass.

- AI art of a vehicle game drew a Roblox-avatar driver that read as off-model: say "a driver in
  a full helmet" (or no driver visible). When a provider's content filter refuses a prompt,
  reword it (no weapons, no "crash"), don't retry it as is.

## The video slot
The game page's video is the trailer's **brand-only cut with the game's own music**, under
100 MB, uploaded on the dashboard by the owner ([[Trailer]]).

> Example (DigPower): icon + 5 thumbnails + 2 trailer stills (1920x1080 crops of 16:9 concepts);
> 5 thumbnails in the home page test; title `[⛏️] +1 Strength Excavator`; a feature line like
> "EARNS OFFLINE"; the front-page study is DigPower `art/thumbnails/STUDY.md`, made with
> [[ForgeGUI]] using the hero image as the style reference. Example (HarvestHex): a farmer's face on purple for the icon,
> 5 thumbnails (hero, cards, boss, hats and pets, squad), about $2.48 of images
> ([[HarvestHex]], [[DigPower]]).
