---
tags: [lessons, launch, marketing, trailer, ads]
---
# Launch and Marketing Lessons

Lessons about publishing, the store page, the trailer, ads and reading the first data. Each one
is Symptom / Cause / Rule / Example; the rule's full wording lives on the linked page. Index:
[[Lessons Index]].

## Publishing and the page

### Renamed after the marketing was made
- **Symptom:** the game was renamed after the trailer and thumbnails were made, so the trailer had
  to be re-cut.
- **Rule:** pick the final name before any marketing; keep the name in one config
  ([[Launch Checklist]]).
- **Example:** DigPower, 2026-11-23.

### Publishing made a second universe
- **Symptom:** a publish created a new universe instead of updating the game.
- **Rule:** publish to the existing game, the right place, overwrite ([[Publishing]]).
- **Example:** DigPower, 2026-11-23.

### Teleport error 773
- **Symptom:** "Teleport failed ... place that is restricted. Error Code: 773".
- **Cause:** the destination place wasn't published or allowed yet.
- **Rule:** publish every place of a multi-place game before testing teleports
  ([[Multiplayer and Places]], [[Publishing]]).
- **Example:** HarvestHex, 2026-11-27.

### Ages 16+ after a Minimal rating
- **Symptom:** the page said "Ages 16+" although the rating was Minimal.
- **Cause:** a new game stays 16+ until 100 highly engaged players have played it.
- **Rule:** plan the first players (an ad test, the community) to clear the gate
  ([[Launch Checklist]]).
- **Example:** DigPower, 2026-11-23.

### A description with no emoji
- **Symptom:** the owner found the page description plain next to the reference game's.
- **Rule:** the page description uses emoji line heads in the reference format; the in-game UI
  stays emoji-free ([[Store Page and Art]]).
- **Example:** HarvestHex, 2026-11-28.

### Thumbnails older than the art
- **Symptom:** two thumbnails still showed the old graybox field after the art pass.
- **Rule:** re-make thumbnails after any art change they show ([[Store Page and Art]]).
- **Example:** HarvestHex, 2026-11-28.

### Free thumbnails that didn't show the game
- **Symptom:** the store icon and thumbnails looked polished, but they showed a safari-hat hero, a
  marble museum and crystal caves that aren't in the game.
- **Cause:** to stay free, the art was made text-to-image only on the homelab GPU, with detailed
  prompts from the shot list. The method's two references were dropped (the approved hero image as
  the style reference, real Studio captures as subject references), and so was the front-page study.
- **Rule:** a free route may change the tool, not the method. Capture the real game in your own
  Studio copy first and give the image model those captures. If the free tool can't take reference
  images, use the paid one with the owner's yes ([[Store Page and Art]]).
- **Example:** DinoDig, 2026-12-03 (applied with the owner's yes, then flagged when the owner asked how
  the thumbnails were made).

## The trailer

### The first shot lost its start
- **Symptom:** the first shot after Play lost ~1.5 s of its move.
- **Cause:** the slate dropped in code, but the client hitched building the new view, so the
  screen stayed red and the trim started late.
- **Rule:** under the slate, put the camera at the move's first key and wait for steady frames
  (30 under 25 ms, capped) before rolling ([[Trailer]]).
- **Example:** HarvestHex, 2026-11-27.

### Cameras inside the weapons
- **Symptom:** shot cameras 3-7 studs behind the character sat inside its orbiting hay bales or
  filled the frame with its back; later a hay bale hid the Reaper's entrance.
- **Rule:** keep the camera ~18+ studs away or above orbiting weapons, stand the character to the
  side, and turn weapons and pets off for a boss or foe shot; review every shot on contact sheets
  ([[Trailer]]).
- **Example:** HarvestHex, 2026-11-27 and 11-29.

### A bare field in the wide shots
- **Symptom:** shots 9 and 10 showed barren or popping ground far out.
- **Cause:** the wheat streamed in mid-shot and ran past the part cap.
- **Rule:** far ground in a wide shot is cheap slabs, detail only near the camera ([[Trailer]]).
- **Example:** HarvestHex, 2026-11-29.

### The clock ran before the shot
- **Symptom (caught in review):** the portal had opened and the Reaper risen before the edit
  started.
- **Cause:** the match clock kept running through the preroll and the ready wait.
- **Rule:** the stage holds the world until the first rolling frame ([[Trailer]]).
- **Example:** HarvestHex, 2026-11-29.

### Pets dug the floor out from under the shot
- **Symptom:** in four trailer takes the player dropped out of frame about 0.7 s in.
- **Cause:** the pets' own timers (dig a block near you, else the one under you) started at
  staging, and a held dig key dug the floor once the target block was gone.
- **Rule:** a shot stages pets at rest and fires their powers on cue; a pilot presses once per
  block and lets go ([[Trailer]]).
- **Example:** DinoDig M4, 2026-12-02.

### A caption the game couldn't back
- **Symptom (caught in review):** "UNLOCK 16 WEAPONS", though only 10 weapons have goals.
- **Rule:** every caption is checked against the configs ([[Trailer]]).
- **Example:** HarvestHex, 2026-11-29.

### Recording before the freeze
- **Symptom:** the owner asked whether to record or wait, and later whether a change meant a
  re-record.
- **Rule:** freeze HUD and visual changes before footage, tell the owner when it's safe, and say
  whether a change needs a re-record (prices don't; visuals do) ([[Trailer]]).
- **Example:** DigPower, 2026-11-23; HarvestHex, 2026-11-28 and 11-29.

### The upload was too big
- **Symptom:** a 107 MB trailer failed the upload.
- **Rule:** Roblox's video upload takes at most 100 MB: compress before uploading ([[Trailer]]).
- **Example:** HarvestHex, 2026-11-29.

### Music the video slot wouldn't take
- **Symptom:** the AI-made trailer track isn't from Roblox's catalog.
- **Rule:** the in-game video uses catalog music or the game's own uploaded tracks; a brand-only
  cut with the game's music for the video slot ([[Trailer]]).
- **Example:** DigPower, 2026-11-23.

### Boss shots that filmed the back
- **Symptom:** the owner said the three boss shots were too close to tell what was going on; the
  camera sat behind each boss, and the attack started before the shot rolled.
- **Cause:** the orbit angle assumed every boss model faces its pivot's LookVector (one faced its
  RightVector), and the client's steady-frame wait (up to 4 s on a busy PC) pushed a timed attack
  out of the shot.
- **Rule:** frame bosses far (r 140-250) at the face, with the face angle checked per model in a
  still from the shot's pose; time the attack to the roll and cap the steady wait per shot
  (`steadyMax`) so the measured roll-to-attack gap holds ([[Trailer]]).
- **Example:** SpiritDrift S11-S13, 2026-12-03 (`TrailerShots`, `features/trailer/CARD.md`).

### The CSV upload stopped at 50
- **Symptom:** uploading a 295-entry localization CSV in Creator Hub ended with "upstream request
  timeout"; only 50 entries were saved.
- **Rule:** refresh and upload the same file again until the confirm dialog shows 0 added (each
  try saves ~50). Then add every language Roblox auto-translates from English and turn on
  automatic translation of strings and of the experience information (name + description) per
  language, plus automatic text capture and "Enable translated text" in Settings.
- **Example:** SpiritDrift, 2026-12-03 (6 tries; `docs/localization.md`).

## Data, ads and the first week

### The funnel's first step never fired
- **Symptom:** the onboarding funnel's "Joined" step was defined but never logged; the win pads
  (the main faucet) weren't an economy source.
- **Rule:** check analytics wiring against Roblox's rbx-instrument-analytics guide before launch
  ([[Analytics and Data]]).
- **Example:** DigPower, 2026-11-23.

### Funnel steps logged out of order faked conversions
- **Symptom:** the first egg usually came before the first shovel, so most players would have
  counted as converting at FirstShovel before they bought one.
- **Cause:** each funnel step was logged the moment it happened; Roblox counts a step logged early
  as if every step before it was done.
- **Rule:** keep the funnel's progress in the save and log a step only right after the one
  before it (a step that happens early waits), once per account ([[Analytics and Data]]).
- **Example:** DinoDig M5, 2026-12-02 (`Core/FunnelMath`).

### Cheap players, poor retention
- **Symptom:** the $25 test brought ~744 new players at ~$0.03 each, but D1 was 3-6% and sessions
  6-8 min.
- **Rule:** judge an ad test by D1 and session length; fix retention before buying more players
  ([[Ads]], [[Post-launch Playbook]]).
- **Example:** DigPower, 2026-11-23 to 11-27 ([[Ads Tests]]).

### A patch after the test cohorts
- **Symptom:** the big 11-28 patch shipped after the ads ended.
- **Rule:** log every publish in `docs/releases.md` and don't credit a change to cohorts that
  played before it ([[Post-launch Playbook]]).
- **Example:** DigPower, 2026-11-28.

### A riddle for kids
- **Symptom:** the draft community post for the hidden easter egg was a riddle ("kids won't get
  it").
- **Rule:** a hint for a hidden feature is plain (kids won't solve riddles), one post, and names
  nothing a later game may lack ([[Retention and Live-ops]]).
- **Example:** DigPower, 2026-11-24.
