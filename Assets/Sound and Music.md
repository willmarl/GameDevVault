---
tags: [assets, audio]
---
# Sound and Music

Making, mixing, judging and uploading a game's SFX and music. In-game settings (Music and SFX
toggles) are on [[UI and HUD Rules]]; feel (pitch ramps on combos, hit sounds) on [[Juice and Feel]].

## Generate
Use the owner's sound generator if [[Environment]] lists one. With none, start from earshot's
catalogue (`earshot make`, or `make --set` for a family of sounds) and judge it with earshot.

**Stable Audio 3** (a local Gradio server; its URL goes in [[Environment]] as `STABLE_AUDIO_URL`):
```python
from gradio_client import Client
c = Client(STABLE_AUDIO_URL)
wav, _ = c.predict(prompt=PROMPT, negative_prompt=NEG, seconds_total=2.0, cfg_scale=1.0,
                   steps=8, seed=SEED, file_format='wav', file_naming='output.wav',
                   cut_to_seconds_total=True, batch_size=1, api_name='/generate')
```
- Always pass `seconds_total` (the default is 380 s). One request at a time. Same prompt + seed =
  same audio. A 403 on download: retry. About 0.7 s per 2 s clip.
- Use negative prompts (an early trailer batch came out as dubstep).
- Pipeline to copy: `tools/audio/` (`gen.py` -> `build_cands` / `build_loops` / `build_bgm` ->
  `picks.json` -> `finalize.py`). Save as `.ogg`.
- For music, **generate several themes and let the owner pick** the best from 2-3 finalists.

## Post-process
- **SFX:** mono, high-pass 25 Hz, start on the transient, cosine fade-out. Levels: **-16 LUFS**
  game SFX, **-18 / -20** UI, **-24** frequent ticks; true peak <= -1 dBTP; `.ogg` (libvorbis q6).
- **Loops / BGM:** cut whole bars from the middle, equal-power crossfade the seam; BGM at **-20
  LUFS** so music sits under SFX; `Looped = true`; play it twice and listen to the seam.
- Variants `_1.._3`, one picked at random, PlaybackSpeed jitter 0.95-1.05.
- Tempo: librosa's default is coarse; use hop 128 and a linear fit on the beats.

## Mixing in the game
- Rule: **level-match each music cue per area.** The hub gets a small boost, the main area medium,
  a special-mode theme much louder. Check each cue against the SFX playing there, not alone.
- A repeating hit or attack sound must not get slower as the player gets stronger (an extra tool
  that lowered the hit rate made a "machine gun" sound like a drum).
- Warm up first-time sounds at spawn so the first hit doesn't freeze a phone
  ([[Performance and Mobile]]).
- Music and SFX toggles in Settings in every place.

## Judge with earshot
Claude can't hear. `from earshot import api` -> `api.rank(paths, query)` (CLAP ranking),
`describe`, `realness`, `match`; CLI `earshot critique`, click and tail audit. Treat its verdicts
as a filter, then the owner listens to the finalists.

For a finished trailer mix: `ffmpeg -i film.mp4 -vn mix.wav`, then `earshot critique mix.wav`: it
scores loudness (-14 LUFS for the web, true peak <= -1 dBTP), realness, hit density and stereo
width against reference launch films. Mixing the game's own music at its in-game volume (0.7)
under full-volume SFX raised realness from 0.73 to 0.78 ([[Trailer]]).

## Upload
- Open Cloud `POST /assets/v1/assets` (assetType Audio), ids in `Config/Sounds` and the ledger
  `art/sound/uploads.json` ([[Open Cloud Recipes]]).
- **Limits:** Roblox's current docs say **2,000 audio uploads per 30 days for an ID-verified
  account, 100 for an unverified one** (older forum posts quote 10 / 100). Plan for the lower
  number until the account's real limit is known: a game uses 40-50 files. Never re-upload a file
  already in the ledger.
- Every upload is moderated (minutes to hours): the sound is silent until approved.
- Rule: an uploaded audio asset must be **granted to the experience** (the asset's permissions,
  "use in experience"), or it stays **silent** in the game. An upload by the account that owns the
  game is usually usable at once; audio uploaded by another account (the owner's own upload into a
  group game, a friend's track) needs the grant. When an agent can't grant it, remind the owner
  with the asset id and the experience.
- Public distribution (Creator Store) needs ID verification; a game's own sounds don't.

> Example: DigPower shipped 50 files (6.4 MB; full recipe in DigPower `art/sound/README.md`); HarvestHex 37 at Gate C (32 effects, 5 loops)
> ([[DigPower]], [[HarvestHex]]).
