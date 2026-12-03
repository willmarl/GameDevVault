---
tags: [launch, marketing, trailer]
---
# Trailer

How to make a gameplay trailer an agent can cut on its own: the game records its own shots from a
Dev panel (the **director**), the owner only presses record, and a script assembles the edit.
Outputs: a 40 s trailer, a 15 s cut (a short or an ad), 9:16 versions of both, and the
**video-slot cut** for the game page.

## The structure
| Section | Time (40 s) | What it shows |
|---|---|---|
| The hook | 0:00-0:05 | The core promise in the first second, then the payoff (the late-game version of it), then the title |
| The loop | 0:05-0:13 | The core verb and its upgrades: level-ups, new tools, an evolution |
| The threat | 0:13-0:20 | Escalation: the crowd, events, the timer |
| The climax | 0:20-0:27 | The big moment (a boss, a world unlock) |
| The meta | 0:27-0:35 | The hub: modes, upgrades, collection, pets, co-op |
| The end card | 0:35-0:40 | The name and PLAY NOW ON ROBLOX |

- About 15-20 shots of about 2 s, faster in the hook. Every cut on a beat.
- The music's **drop lands at 1.5 s** on the cut from "start" to "payoff"; the big drop (chorus)
  on the climax; a breakdown under the meta; the final hit on the end card; fade the last second.
- A white flash at each section change. Captions short, white, uppercase, in the top band; only
  the game's own UI as other text. Name the game, end with a call to action, hide the cursor.
- The 15 s cut reuses the same clips, keeps the drop at 1.5 s and drops the title card.
- 9:16: crop each shot at its `Focus` (0..1, 0.5 = middle) so the shot's subject stays in the
  frame; captions wrap onto two lines clear of the platform's buttons.

Genre variants: an incremental simulator hooks with "+1" numbers on screen in the first second
and escalates through bigger numbers ([[Incremental Simulator]]); a roguelite hooks with the lone
starter weapon, then the full build mowing a crowd ([[Roguelite Survivors]]).

## The director (in the game, dev-only)
- The Dev panel has a **button per shot**. A shot sets up the save on the server (currency, tier,
  level, build, pets, the clock), moves the camera along a spline, drives the character, fires
  events. All through the game's own server code: the footage is real gameplay.
- The shot list lives in **one config** (`Config/Trailer`): the director films from it, the
  assembler cuts and captions from it, the checks validate it.
- **Pure red slates:** the screen goes pure red (255,0,0) while a shot sets up, drops on the first
  frame of the move, and a 1 s red end slate follows. A recording is "anything, red, the shot,
  red, anything", so the owner starts and stops the recorder whenever. The tools find red frames by
  colour (ffmpeg -> 8x8 RGB frames at 60 fps), no OCR or vision model. The trim also accepts a
  slate that fills only the middle of the frame (an uncropped Studio window capture).
- **Under the slate**, the camera already sits at the move's first key and the director waits for
  steady frames (and for any streamed or pooled scenery to finish building) before rolling, so a
  load hitch never eats the shot's start.
- Per-shot UI mode: **full** (real HUD and windows), **popups** (only the numbers and banners the
  shot is about), **clean** (none). Chat, the cursor and the Dev button are hidden in every
  mode, and so is Robux UI (Shop button, "+" on currencies, offers). Roblox's top bar may show
  (the owner is fine with it): never crop the frame to remove it, because that cuts off the
  game's own top HUD (XP bar, timer).
- **Cinematic shots:** a shot names its subject (player, foe, boss, fight, world, hub). When a foe
  or boss is the subject, the player's orbiting weapons, their effects, the pets and the HUD are
  turned off, so nothing blocks the hero (a boss entrance). A "fight" shot keeps the weapons.
- **Wide shots:** if the game draws mass scenery per tile, far scenery in a trailer shot switches
  to large slabs in the right colour (LOD) and only the near field stays detailed, so a wide shot
  never shows a barren field or scenery building mid-shot.
- Rule: a **"default avatar"** (trailers, mock shots) means Roblox's classic bacon-hair look (Pal
  Hair 63690008, Smile face, real body colours), never a blank HumanoidDescription, which turns
  every body colour black. A Dev toggle applies it and keeps it on respawn.
- Mock leaderboard rows (the owner is off the boards). Music off during recording, SFX on (the
  trailer has its own track).
- Studio API access must be **off** (a shot rewrites the save); the director refuses otherwise.
- Keep the camera about **18+ studs** from the character, or well above any orbiting weapons, and
  the character to the side of what the shot is about.
- Multi-place games run the director in every place; each place's Dev panel lists only its own
  shots ([[Multiplayer and Places]]).
- Review every shot on contact sheets before the owner records. An agent can capture the Studio
  window itself: `ffmpeg -f gdigrab -draw_mouse 0 -i "title=<Studio window>"`, trigger shots with
  `workspace:SetAttribute("TrailerPlay", id)` from a `task.spawn` (a long MCP call drops), then
  `--trim` and contact sheets per shot.

## Who records, and keeping takes good
- Rule: **the agent records the shots** with the capture recipe above, and reviews them on
  contact sheets. The owner records only when the agent's capture can't (and says why). In
  SpiritDrift the owner recorded 18 shots plus three rounds of retakes: the biggest owner time
  sink of the launch.
- If the owner records on another PC: **commit and push first**, name the commit, and give the
  steps: pull, rebuild the place file, close every Studio, open the fresh file. A stale build
  shows on the contact sheet as the old behaviour (SpiritDrift, 2026-12-03: an S10 retake ran
  the pre-fix shot because the fix was committed but not pushed).
- **Pin the world.** A procedural world moves ramps and props between takes. Give the director a
  seed it can pin (SpiritDrift: `workspace:SetAttribute("SD_WorldSeed", 12345)` in the Edit
  datamodel before Play), or bake it into the recording build so no one types it.
- **Check each take where it can fail:** a contact sheet of the first second after the slate drop
  says whether the lead-in ran and the move started on time; one around the shot's beat says
  whether it landed inside the cut.
- **One "trailer active" flag that every timed pop-up honours** (invites, offers, toasts), not a
  list of names: a name list missed SpiritDrift's race-invite card, which sat under a caption.
- The assembler puts a caption **below the HUD's top buttons** in a shot that shows the HUD
  (by the shot's UI mode), and higher in a clean shot.
- The most complete director to port is SpiritDrift's `src/features/trailer` (deterministic
  baseline save, pinned seeds, a pilot with a lead-in under the slate, `steadyMax`, UI modes,
  music held) with its `tools/trailer/assemble.luau`.

## When to record
- Rule: **freeze the HUD and visuals before footage.** Tell the owner plainly when it is safe to
  record; until then, record nothing.
- Rule: after any change, **say whether it needs a re-record**:

| Change | Re-record? |
|---|---|
| Prices, store items, product names | No: Robux UI is hidden in every shot |
| The name | No: the cards are drawn by the assembler from `Config/Game.name`; assemble after the final name |
| HUD, windows, pop-ups | Yes, for every full or popups shot that shows them |
| Models, world, effects, loadouts | Yes, for every shot that shows them |
| Captions or cut lengths | No: re-assemble only |

## Recording (the owner's steps)
1. Studio: open the place file; Game Settings > Security > Studio API access **off**; File >
   Studio Settings > Rendering > Quality Level 21 (Auto off).
2. OBS (free): Video 1920 x 1080, 60 fps; Recording format **mkv**, NVENC / AMF / QuickSync H.264
   (or x264), **CQP 16-18** (x264 CRF 16), keyframe 1 s; Audio 48 kHz, desktop audio on; Source
   **Window Capture** of the Studio client window, Capture Cursor off, cropped to the game view
   (Alt-drag off Studio's own toolbars and panels, not the game's top bar); hotkeys for start
   and stop. Close Studio's Command Bar (View > Command Bar) and any device-emulator bar first:
   they showed in a take.
3. Each shot: **Test > Clients and Servers, 1 player, Start** (not Play: the test player has no
   Premium bonus and no passes). In the client window: DEV > Trailer > record > the shot's button.
   Backslash stops a shot early.
4. Name files by shot code first (`S01_Plow.mkv`, `S01 take2.mkv`): the newest per code wins. One
   folder for all.

## Assembling (agent, after the final name)
`lune run tools/trailer/assemble --clips DIR --music track.ogg --music-drop <seconds>`
- Per shot: find the slate, cut, scale or crop to 1920 x 1080 (or 9:16), 60 fps, white flash and
  a rising caption; join; music laid so the drop lands at 1.5 s; normalised to -14 LUFS.
- `--placeholders` cuts an animatic before every shot is recorded; `--trim DIR` only trims.
- **The video-slot cut:** `--cut Full --no-vertical --brand-only --music <the game's own BGM .ogg>
  --music-start <s> --game-volume 1 --music-volume 0.7`: only the name on the cards, the game's
  own music at its in-game balance.

## Music
- Roblox's video rules: music from Roblox's audio catalog is allowed; lyrics and voice-over are
  not; a track that isn't from the catalog (an AI track) may be rejected. So the video-slot cut
  uses the game's own uploaded music; the 40 s and 15 s cuts (social, ads) may use a generated or
  licensed instrumental.
- A generated track: instrumental, 120-128 BPM, a measured drop, a negative prompt against
  dubstep; pick from many takes with earshot, then the owner listens to the finalists
  ([[Sound and Music]]).
- Judge the final mix with `earshot critique` (loudness -14 LUFS, true peak <= -1 dBTP).

## Upload
- The page video upload is **dashboard only** (owner) and limited to **3 uploads a month**; a
  rejection still counts.
- The file must be **under 100 MB** (a 107 MB export was refused). The assembler's brand cut
  defaults to CRF 21 for this. If a file is still too big, re-encode before handing it over: `ffmpeg -i in.mp4 -c:v libx264 -preset slow -crf 22 -c:a aac -b:a 160k out.mp4`, or for a
  hard target use two-pass with video bitrate = (95 MB x 8) / seconds minus the audio bitrate.
  Check the size before handing it over.

## Honesty
Roblox's advertising standards and thumbnail and video guidelines require promotional media to
show the real experience ([[Policy and Safety]]). The checks hold every shot to:
- **Real gameplay** in the real place: the director only sets up a save and moves the camera.
- **Plausible end states:** each shot's level and build is one a player has at that clock time
  without Robux (at or below the pacing bot's curve).
- **Captions are checked against the real configs and formulas:** every number in a caption needs
  a claim the code backs ("5 SPINNING BLADES" = the weapon's level table). Change a number in the
  game, and a false caption fails the checks.
- **Nothing Robux-only on screen:** no pass effects, products, Shop window, gold trails.
- No Premium bonus in any number (record with Clients and Servers, 1 player).

> Example (DigPower): 20 shots, a 40 s and a 15 s cut, landscape and 9:16, plus the video-slot
> cut, which earshot rated launch-grade; its structure came from a ~31 s +1 hill-climb trailer
> (hook mid-action with "+1" on screen, hub, upgrade, bigger numbers, pets, finale); the music
> measured exactly 120 BPM with the drop at 2.024 s (`--music-drop 2.024`); a caption like
> "+3,000 PER HIT" was checked against the setup's real gain. Full doc: DigPower `docs/trailer.md`. Example (HarvestHex): 23 shots across two places, the
> HideFx and far-field fixes came from the owner's first viewing ([[DigPower]], [[HarvestHex]]).
> Code to copy: `TrailerService`, `TrailerController`, `Config/Trailer`,
> `tools/trailer/assemble.luau`, `Shared/TrailerClaims`.
