---
tags: [case-study, log]
---
# HarvestHex - Milestone Log

What each milestone of [[HarvestHex]] built, in order, with how it was built and checked. The
full notes are in the repo's `docs/handoff.md` (newest first), `docs/m4/*.md`, `docs/m5/*.md` and
`docs/waveA` / `docs/waveB`; M3's long notes are in git (`git show fec18d0:docs/handoff.md`).
Check counts are `lune run tools/check` passes.

| Date | Milestone | Checks |
|---|---|---|
| 11-25 | HTML prototype, owner decisions, Gate A | |
| 11-25 | M1 graybox | 981 |
| 11-26 | M2 the complete match, Gate B | 1,506 |
| 11-26 | M3 Hub + meta | 1,822 |
| 11-26 | M4 store, art, sound, page, analytics, phone | |
| 11-27 | Gate C: published privately, uploads done | |
| 11-27 | Owner playtest fixes, Hub waves, Farmer Level, trailer director | 14,472 (Hub wave 2 fixes) |
| 11-28 | Minimap, MVP waves A and B, trailer fixes | 17,849 to 18,150 |
| 11-28 | M5 roster, evolutions, unlocks, modes | 27,951 |
| 11-29 | StudKit blocks, trailer round 3, M5 playtest fixes, pricing pass | 28,474 to 29,260 |
| 11-29 | Gate D: public, store live, ad test | |

## 2026-11-25: the prototype and the plan
- `prototype.html` (Canvas 2D): 6 weapons (Scythe, Sickle, Pitchfork, Thresher Blades, Hay Bale,
  Fertilizer Cloud) and 8 passives, 6 slots each; rerolls and banish; crows, rats, boars, the
  Tusker elite, tractors that charge along a red telegraph lane, scarecrows (ranged), the Corrupt
  Combine (elite, drops a chest), bull stampedes and toxic crop dusters. The field turns Wheat ->
  Barley (5:00) -> Corn (12:00) -> Blight (20:00, spits rats). Gold Wheat (x5) is 3% of stalks at
  home, 8% in the field, 16% by the centre.
- The Rust Reaper: 3 phases (charges, scrap rain, summons); a win banked Grain x2. A Barn of 12
  upgrades, Grain eggs with odds shown, a mock Robux Shop with every planned price.
- The "+1 hook": Lifetime Harvest goes +1 per stalk forever, for a small log-scaled damage bonus.
- Dev keys `T` time x1/2/5/10, `B` jump to 29:50, `L` level, `G` god, `H` hitboxes. The headless
  bot: `HH.simStart({sharp:5})`, then `HH.simStep(200)` until DEAD or WON (it overwrites the
  save's Barn levels).
- 5 bot neighbours on the other spawn cells stood in for multiplayer (farming their own and
  next cells, sometimes brawling in the centre). Not carried into Roblox.
- **Owner decisions:** 30-min runs with the boss at 30:00 (not 3-8 min); the map, spawns,
  Bloodlust centre and "only weapons break wheat" from the owner's sketch; a Hub with pads; the
  farmer on foot, the hat as the character; the RTS camera; one shared boss; a death screen with
  Spectate / Back to Hub / Revive (R$); the host can start early; client-only wheat. Full notes:
  `docs/roblox-plan.md`.

## 2026-11-25: M1 graybox
One match place, playable solo in Studio: the 37-hex map, the RTS camera, ~72k wheat stalks
rendered on the client, server cut maths over buffers, data-only enemies, Scythe, Thresher
Blades, Fertilizer Cloud, 8 passives, level-up cards (a solo match pauses), a StudKit HUD, the
death screen. 60 fps with ~1,300 wheat clumps on screen.

## 2026-11-26: M2 the complete match, Gate B
- One deterministic `src/shared/Sim` that the server and the Lune bots both run.
- Three worktree agents in parallel: projectiles and pickups; new enemies and events; the boss,
  the portal and PVP. Then a drift check (13 findings) and an AI playtest (9 issues), all fixed.
- `tools/pacing`: the kite and naive bots plus prototype parity (12:57 vs 13:44, Lv 31 vs 32).
- 14 icons generated on HallPass (`art/icons`).
- **Gate B passed:** "mechanically good, visually not". Built in from the owner's answers: packed
  wheat (one block per 2.2-stud square, pay per square scales by area, 60 fps with ~1,600
  squares); the near-impossible Reaper (rises 15 s after the portal, bigger waves if it falls,
  the match ends at 35:00); a colour per event banner; first-grab pickups; kill credit to the
  killer; scrap rain that grows with players; level-up stasis to try (`Match.levelStasis`).

## 2026-11-26: M3 Hub + meta
- Two places from one repo: `hub.project.json` and `default.project.json`, sharing
  `src/shared` (rules) and `src/common` (saves and teleports).
- The Hub graybox: Barn north, hat rack west, egg stand east, 4 pads south (2-4 s on foot each);
  a pad's host sets size 1-6 and PVP (off by default), Start now or a 20 s countdown;
  ReserveServer + TeleportAsync with the settings in a MemoryStore map keyed by PrivateServerId
  (TeleportData as the fallback); ground arrows lead a first visit to the pads.
- ProfileStore saves, rules in `Shared/Meta`; one multiplier stack in `RunMath.stats`; Grain
  banks on death x1, win x2, time's up x1, leaving and shutdown.
- 7 hats, each a starter weapon and a perk, unlocked by a goal or for 1,500-15,000 Grain. Eggs
  1,000 Grain: Dog 40%, Cat 30%, Goose 20%, Owl 10%.
- The death screen: Spectate (X), To Hub (Enter), Revive (F); a free Second Wind first, then
  R$ 19 / 39 / 79 (SOON until launch).
- Barn prices x2.5 the prototype's and the egg x2, because a Roblox match pays about twice the
  prototype's Grain.
- 19 more icons. A drift check (29 items) and an AI playtest (top 5 fixed).
- **The owner's answers:** the foe cap raised to 400 per player and 1,500 per server (from 250 /
  900); the Scarecrow Sack unlocked by winning a match; field survivors keep x1.
- This milestone was built one feature after another with only 3 helper agents, which made the
  owner set the parallel-agents hard rule ([[Parallel Agents]]).

## 2026-11-26: M4 store, art, sound, page, analytics, phone
- **8 worktree agents at once** on a shared base (the store catalogue with ids 0, the asset-key
  tables `Config/Images`, `Sounds`, `Meshes`, a mesh loader with a graybox fallback, store remotes,
  per-feature check files). Merge conflicts came only in the `Main.*` scripts and one HUD block.
  Then a drift check (26 items), an AI playtest (8 top issues) and the pacing bots, each its own
  agent, then 4 fix agents. The whole wave hit the 5-hour usage limit mid-task
  ([[Agent and Workflow Lessons]]).
- The store (the first catalogue: [[HarvestHex - Monetization and Pacing]]), an idempotent
  ProcessReceipt in both places, the top-up on real packs; the XP pass became x1.5.
- Art: stud-look wheat per tier, 12 foe models with motion (dark keys, bright rims), 7 hat
  models and pets that follow you (built from Parts so legs and tails move), the Golden Combine's
  gold trail, the Hub and map dressed.
- Sound: 32 effects and 5 loops from Stable Audio, ranked with earshot, loudness matched, music
  crossfading by game state.
- The page: an icon and 5 thumbnails (StudKit thumbgen, about $2.48 on Atlas), the name in
  `Config/Game`, a 780-character description.
- Analytics: an 8-step funnel (step 1 logs when the save loads), Grain sources and sinks, run
  events. Phone: windows clear of the touch controls, 11 px text and 36 px tap floors.

## 2026-11-27: Gate C and the Hub waves
- **Gate C:** the owner published both places and granted the MCP scopes; 5 parallel agents ran
  the upload list through Open Cloud: 45 icons, 37 sounds, 12 field models, the page icon and 5
  thumbnails, 7 passes and 22 products off sale. `Store.onSale = false` kept everything SOON.
- **Owner playtest fixes:** the spawn flicker (z-fighting: the spawn ring top level with the path)
  and other flush faces, plus the new `Shared/Coplanar` check; no hotkeys on the left nav; a
  clearer host pad panel (labelled rows, a segmented PVP Off | On, a PVP ON / OFF chip).
- **Hub additions,** each built by parallel agents: nav badges (a red "!"); the
  hat card at the right centre (the owner found the Hub bare; a builder, a checks writer, a
  phone reviewer and a HUD audit in one round); a Play
  button that walks you to a free pad, a best-run chip, a next-hat bar, a pets chip; three global
  boards and the Settings gear. The 3D Play sign was removed (it stacked under the HUD button).
- **Farmer Level:** the account level, with a WorldText badge over every head and a bar by the
  Grain counter; Top Level replaced Top Harvest ([[HarvestHex - Monetization and Pacing]]).
- **The trailer director,** ported from DigPower by 5 parallel agents on a shared base: 19 shots
  (15 in the match, 4 in the Hub), red slates, a stage per place, a StudKit Dev panel, the
  assembler and a Stable Audio track (120 BPM, drop at 4.035 s). Checked in an agent's Studio with
  gdigrab recordings; the owner records with OBS (`docs/trailer.md` "Record"). Studio only, so no
  republish.

## 2026-11-28: minimap, MVP waves, M5
- **Minimap** in the match (the owner was getting lost). Phones: top right under the music / DEV
  row at `x = X-182, y = 136`, 166x182 design px (about 80x88 screen px; the A06's left column and
  thumbstick leave no room on the left). PC and tablets: under the HP / Grain column at
  `x = 40, y = max(70, safe.top) + 220`, 192x210. A tap enlarges it to 0.8 of the screen height
  with no dim; any tap closes it.
- **MVP wave A:** daily calendar, spin wheel, free x2 Grain, friend boost, egg pity, community
  chest, favourite prompt, feedback; 1,361 live checks with 58 proven mutations.
- **MVP wave B:** "+N" pop-ups, confetti, the pickup combo, pet sounds, a late Scarecrow wave,
  polish, the content-rating sheet and the analytics files. Wave B started from a stale
  origin/master, and its headless orchestrator once ended its turn with subagents running
  ([[Agent and Workflow Lessons]]).
- Trailer Hub-shot fixes and round 2 from Windows Studio checks.
- **The owner played the published game** on PC and phone (no issues, not a full run) and asked
  for M5: more weapons with evolutions and unlock goals, Music and SFX toggles, distinct weapon
  looks, more space between the pops, an emoji page description, run modes of 5 / 10 / 20 / 30
  min, and a secret dev skip (`docs/m5/design.md`).
- **M5:** 16 weapons, 14 passives, 16 evolutions (each 1.89-2.15x its base at Lv 8), 17 hats
  (incl. the Reaper Hood, Classic's Reaper kill only), unlock goals in a Collection, the four
  modes with per-mode XP and elite HP, 42 new icons (ids 0 until the launch upload). Four Opus
  forks after a salvaged base.

## 2026-11-29: launch
- **StudKit blocks:** Daily and Spin moved top right; Settings became the coloured-rows block.
- **Trailer round 3:** far-field slabs for wide shots, `HideFx` for boss and foe shots, M5 shots,
  the match clock held through the preroll, captions fixed to "16 weapons".
- **M5 playtest fixes:** stacked pops with a cartoony XP badge, busy teleport buttons with a
  spinner, the Reaper that hunts one player.
- **Pricing pass:** x4 Grain 149 -> 89, spins and the Starter Pack added, offers and tags.
- **Icon upload:** the 42 M5 icons, the cartoony `xp` pop badge and the `starter_pack` and
  `spin_pack` icons uploaded through Open Cloud and approved by moderation; their ids are in
  `Config/Images`.
- **Launch prep:** the final name, the emoji description, genre Survival, the promo text, the
  content rating at Mild (JACKPOT -> MEGA PRIZE), the z-fight fix, all 36 store items on sale,
  the trailer cut, both places republished by the owner. Then the owner's phone check, "Release
  publicly", and the $25 ad test ([[Ads Tests]]).
