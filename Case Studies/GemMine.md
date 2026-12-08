---
tags: [case-study, game]
status: private test build; version 11 published 2026-12-06, waiting for the owner's phone playtest
---
# GemMine

## 1. Summary
**Gem Mine**, an [[Incremental Simulator]] built as a gem pusher (the phone-ad coin-pusher style).
Each player owns a lane of a cavern mine carpeted wall to wall with gems. You shove the carpet with
a scraper, later a vehicle blade, over the lane's edges onto belts on every side. The belts carry
the gems to the Ore Bin, the Smelter melts 5 gems into a bar, and bars carried to the Sell Counter
are the only pay. Cash buys upgrades, bigger pushers, Miners who carry bars, and gates to deeper
zones (20 zones, 21 gems). A free Lucky Drum pays permanent charm levels. Speed levels (+10% each,
on a big counter at the bottom of the HUD) are capped by rebirth; past zone 20 the Deep Shaft goes
on without end. Designed 2026-11-29 to 11-30, the full game and a second round built 2026-12-05,
a third round (the owner's phone playtest notes) 2026-12-06: every miner digs or hauls, six cave
worlds, zones opened from anywhere, a cleaner phone HUD.
Not built on [[StudStart]]: it has its own Rojo project, UI kit and dev toolkit.

### Owner decisions
| Question | Answer |
|---|---|
| Look and UI (2026-11-29/30) | the **Mega Mine** concept (a lantern-lit timber mine on a colossal cavern floor, lanes about 2x wide); UI kit **Miner's Map** (parchment, luggage-tag buttons, wax seals) |
| Pay to win | "Strong but fair": a payer about 3x faster, a free player at zone 20 in about 6-7 h |
| Wheel | free spins only, never sold; prizes are permanent charm levels |
| Gem physics (2026-12-01) | "writing our own gem physics", run on every device, the best quality picked per device |
| Full game (2026-12-05) | "just complete the whole game and I will test it at the end." |
| Round 2 (after v8) | belts on every side, both flowing home; ball-like gems; upgrade pictures that match world models that grow; art uploads yes. Skipped: Mine Pass, Workshop automation |
| Round 3 (after the v9 phone test) | a clear middle of the screen (teleport top right, gift timer on Daily, cash boost a purple circle, station counters at the bottom, a pulsing FULL tape); every owned miner works, the player picks haulers and the rest dig; Garage inside Upgrades; a Rebirth rail button; fire in the smelter and bars you can follow; a new rebirth monument; cave concept 5 of 5, **"Deeper and Stranger"** (the cave changes world every few zones) |
| Round 4 (2026-12-07, after v11: "the worlds feel too similar") | a new way to play: **clear a cave chamber by chamber**, gems never come back, two flush ore chutes per chamber feed the Ore Bin (which never blocks), the next chamber opens at 0 and a dotted path leads there, the last 25 glow. Phase 1 is a three-chamber greybox test behind one switch, on its own save; Phase 2 (six caves, Descend, the economy refit) waits for the owner's go |
| Tank controls (2026-12-08, the owner from the phone after v13) | in the mine only: up and down drive along the facing without turning, left and right turn; backing up lifts the blade so it never drags gems back; only the blade pushes gems (the vehicle body drives through them). Chosen alone: backing up at 0.8 of forward speed, 160 degrees/s on foot (vehicles at their Steering rate), the camera stays free, shift lock left on (AutoRotate off keeps it from turning the character). Published as v14 |
| Round 4 Phase 1b (2026-12-08, after the v12 phone test) | redo the Sandstone cave first and publish it privately as v13 before Phase 2; the top-bar counters (Gems left, Ore Bin, Bar Bin) shrink to a number by area. Asked for: push to the edges onto belts (holes only in later, bigger caves), varied cave shapes, long walls instead of round pillars, carved mined-into walls and a close ceiling, one connected world with real gems overhead, two teleport spots, no jump |

## 2. IDs and repos
| What | Value |
|---|---|
| Repo | local `H:\Programs\Roblox\GemMine` (git, `master`, no remote) |
| Universe / place | 10781099172 / 115337751099949, **private**, on the owner's account (created by the owner in Studio: Open Cloud can't create an experience) |
| Versions | v9 (2026-12-05), v10 (2026-12-06, phone fixes), v11 (2026-12-06, round 3), v12 (2026-12-07, the round 4 test cave), v13 (2026-12-08, the Sandstone cave redone), **v14 (2026-12-08, tank controls in the mine)** via `python tools/dev.py publish` (Open Cloud Place Publishing API), visibility untouched; the owner-only Dev menu is on for the test |
| Docs | `docs/handoff.md` (the live note, newest first), builder notes `docs/full-game/*.md`, `docs/game-design.md`, `reports/Efficient pushable gem physics.md` |
| Checks | `python tools/dev.py check` (luau-lsp); pace models `lune run tools/fullgame-pace`, `tools/ladder`, `tools/miners` |
| Store | 10 passes, 15 products, every id 0 until launch |
| Badges | 12; 5 made 2026-12-05, 7 on later UTC days |
| Art and sound | 59 uploads (46 meshes: gems, cave, monument, world props; textures, normal maps) in `tools/art/uploads.json`, all read `Completed` before v11; 32 sound picks (23 synthesized takes uploaded) |

## 3. What we built vs the checklist
Against [[Genre Feature Checklist]] (version 9):

| Area | Built | Not built |
|---|---|---|
| Core loop | carpet, belts, Ore Bin with a queueing gate, Smelter, Bar Bin, Sell Counter; 10 pushers; 20 zones behind 19 gates (12 frames each) | |
| Sub upgrades | 7 tracks with a new look every 2 levels; Speed levels; drum charms; Miners with Walk and Pack levels | Workshop automation |
| Endgame | the Deep Shaft with Shiny gems | |
| Social | friend boost (+10% cash, up to 3), co-op helper lanes, gifting, 5 boards (Most Cash, Deepest Zone, Most Rebirths, Top Speed, Motherlodes) | Top Spenders board |
| Retention | 7-day streak, playtime gifts, quests, codes, Offline Vault, Ore Rush, Gem Index, 12 badges | Mine Pass |
| Monetization | 2x Cash, VIP, Auto-Push, +2 Crew Slots, 6 premium twins, cash packs, Server Boost, Starter Pack, top-up | real ids (Gate D) |
| Onboarding and testing | tutorial (cut-scenes, a follow-cam down the belt, a floor guide line, a coach); a Dev menu and debug hooks | |

## 4. Decisions and why
**Gem physics**
- **Our own physics on each client, not native parts.** Native parts cost 50-60 ms a frame when a
  Twin Blade pass woke about 1,000 gems. Each client now simulates only its own plot with
  position-based dynamics (PBD) and draws other plots as still parts. This breaks
  [[Factory and Automation#Do not use physics for items]] on purpose: there items ride fixed
  paths, here the shove is the toy.
- **Gems are balls with a support count.** The owner after v8: "think about balls." A gem on 0-1
  gems gets no friction and a small nudge, so it rolls off; on 2 it rolls out of the groove; on 3+,
  the floor or a wall, it grips. The collision ball is fixed for life: when the drawn gem's turning
  fed back into contacts, floor gems rocked forever and never slept.
- **Quality tiers per device:** Low to Ultra (substeps 1/1/2/3, contact passes 1/2/2/3) against a
  3.5 ms budget. A micro-benchmark picks the first tier; the controller steps down after 0.6 s over,
  up after 5 s when the next tier fits the player's busiest moment, and saves the tier per device
  type.
- **The server keeps the books, not the physics:** a ledger of ids, sizes and resting poses. It takes
  a drop only within 15 s of pushing, at most 150 a second, and bins a gem only after its ride
  time. Tallies Dropped, Binned and Taken prove nothing is lost or made twice
  ([[Security and Exploits]]).

**The mine**
- **Belts on every side.** The owner: "don't block off the right side ... so players can sweep back
  and forth." No side walls, only a 0.4-stud kerb; invisible walls stop players, not blades. The
  right belt crosses under a glass deck at the mouth to join the left belt at the bin.
- **One belt map** in `Layout` (`beltDir`, `rideSpeed`, `rideTime`) feeds the sim, the server's
  ride-time floor, stripes, sound, the tutorial camera and Auto-Push: a relayout is one edit. Deep
  belts hurry (433 studs/s at zone 20) so gems don't ride for minutes.
- **Only the newest 2 zones keep a carpet:** gem parts stay at two zones' worth (about 2,500 gems in
  zone 1, 870 bigger ones in zone 20) however deep a player gets ([[Performance and Mobile]]).
- **Upgrades you can see:** `Shared.Art.Tiers` builds one model per look (6 a track). The world wears
  it and the Upgrades window shows the same model in a viewport, so the picture can't drift.

**Progression and balance**
- **The pipeline sets income** (belt, Smelter, carrying); pushing only keeps the bin full. So big
  vehicles cost a quarter of their gate (comfort, not cash), and Miners stay at about 0.4 of the
  Smelter so the player's own carrying still matters.
- **Rebirth splits its x1.5 income** into a Smelter part (+40% of its first speed) and cash. As pure
  cash, the crew out-carried the Smelter up to 8.2x and carrying did nothing.
- **Old gates reopen in one buy at 8%.** Paid again in full, the model's re-climb took 29-89% of
  each life.
- **The speed counter opens Rebirth** and pulses when one is ready ([[Onboarding and First Minute]]).
- **Reward cash comes from a formula** of the belt and Smelter pipeline, never a measured rate: a
  carpet-based rate paid about 20x too much ([[Economy and Balance]]).

**Co-op and endgame**
- **Co-op helper lanes.** "Help a friend" sends a player into another lane in the same server with
  a copy of their best hand scraper. The lane owner's sim tags gems the helper's blades touch; the
  helper is paid one gem of their own deepest zone per tagged drop, capped at their own solo pace.
  Helping pays like your own lane, never more, and the owner's pay is unchanged.
- **The Deep Shaft** re-digs zone 20's floor as Shaft 21 and on, with no new geometry: gems x1.4 a
  level, prices x1.61 (gates rise about x3.4, but past zone 20 a life's multipliers stop growing).
  1 in 50 gems is a Shiny with a star and a light, visible on a phone.

**Tooling and process**
- **Builders never upload:** `Shared.Art` returns nil for art not uploaded yet and every caller
  builds a Parts fallback; the orchestrator uploads and merges the ids ([[Asset Pipeline Overview]]).
- **The owner's Dev menu works live** (`Debug.allowed` = `game.CreatorId`) for the test; others
  see "Coming soon". Decide at Gate D.
- **Ten builders plus reviewers** in parallel worktrees, twice in one day ([[Parallel Agents]]):
  nine builders and a balance reviewer for the full game; in round 2 ten builders and a balance
  reviewer, a balance-fix builder, three more (Deep Shaft, co-op, badges) and a read-only UI
  review. Each owned named files and sent other changes as requests for the merge. The physics
  builder was resumed three times, with its context, for each bug the tests found.

## 5. Numbers
**Store** (R$, ids 0 until launch): 2x Cash 299, VIP 199, Auto-Push 249, +2 Crew Slots 199; premium
twins 99-1,299; cash packs 49 / 149 / 449; Server Boost 99; Starter Pack 149. Open for the owner: the
payer is 2.06x (target 3x); the whale is 6.12x, over its 5x limit (4.55x without the R$ 449 pack).

**Ladder:** gate 1 $199, gate 2 12 x $599, then 1.5 x 1.45^(k-4) full carpets of the zone (about
14 min a gate); rebirth r needs zone 3 + 2r. Speed caps at level 5 + 3 a rebirth.

**Pace** (`tools/fullgame-pace`, a cheap buyer at 25 spins an hour; design targets: zone 20 in 6-7 h,
first rebirth in 20-25 min): first rebirth 21:57; zone 20 7:01:55 (9:22:00 at 12 spins an hour);
Shaft 30 4 h 47 min after zone 20. One tutorial pass pushes 10 gems in about 6.5 s, enough for the
$9 first upgrade.

## 6. Results
**Version 9 published privately 2026-12-05** for the owner's playtest. No players yet; six owner
questions wait for the test.

- **Physics cost:** Medium peaked at 1.9-2.8 ms with 270-440 awake (Twin Blade), against 50-60 ms
  native. The 84-stud Mega Steam Plow peaked at 8.4-8.5 ms with 960-980 awake at Medium in the
  builder's runs, and at 10.2 ms with 743 awake in the final test, which ended at Low: the
  controller stepped down, as designed. Studio numbers on a busy PC; no real phone measured yet.
- **Tallies:** zone 1, 2 and 20 runs with the Hand Scraper, Twin Blade and Mega, Dropped = Binned =
  Taken = 3683, 0 lost. Final test, the Mega on Auto-Push 45 s in zone 1: 650 dropped (604 binned,
  46 queued at the full bin), 0 lost, 0 sunk, 50 awake after.
- **Phones:** the Device Simulator, driven through debug hooks since MCP clicks don't reach it
  ([[Studio and Tooling Lessons#The AI playtester's dead buttons]]). iPhone 17 Pro and Galaxy A06:
  no HUD overlaps; Upgrades, Miners, Index and Garage fit; the Rebirth bar fits on the A06.
- **Badges:** 5 of 12 made free with `tools/art/make_badges.py`; 7 follow on later UTC days.
- **Not checked:** the Welcome Back card after a real absence, real Robux prompts, a two-player co-op
  visit, a real phone.

**Bugs and what fixed them**
- **Gems pressed through the floor:** a vehicle over a pile pushed 67 gems through the lane. A pusher
  never pushes down now, a gem inside a floor leaves by the nearest free face at once, and only a
  gem over a belt counts as dropped. Parked suction also kept 472 gems awake; a stopped vehicle now
  pulls nothing.
- **Deep-belt pile-up:** riders at 400+ studs/s ran into woken gems moving at the plain belt speed
  (8) and heaped over the kerb. A belt now carries a woken gem at its ride speed (capped at 40).
- **The coach covered windows on phones:** the window it talks about is now built shorter
  (`Root.setWindowRoom`) ([[Studio and Tooling Lessons#The tutorial coach covered the window on a phone]]).
- **The camera sat inside the plow's cab:** on mount the camera offset now clears the model's top
  and the minimum zoom fits its size, restored on dismount ([[Camera and Controls]]).
- **Zones past 5 carpeted into zone 6:** the wire format packed z in 16 bits at 1/64 stud (512 studs
  at most); now 1/16 stud.

**Round 3 (2026-12-06): version 10 the same morning with the phone fixes, version 11 with the
round.** Seven builders in worktrees (gates, factory, art, hud, miners, cave, windows), then a UI
review fix pass, merged on a shared base with no lost work. Diggers tuned to 20-24% of the player's
own push in lives 1-5 (target 25%) by the time a gem pick-up takes (3.3 s). Checked in my own Studio
and on the Galaxy A06 in the Device Simulator; not yet on a real phone.

**Round 4, Phase 1 (2026-12-07): version 12, the test cave.** A shared base on master (`Config.Cave`,
the layout data `Cave.luau` every builder reads, a Lune level-rule check that every gap is 8+ studs and
no floor cell is out of a scraper's reach), then four builders in worktrees (sim, ledger, world, ui), a
design-doc writer and a Sonnet balance model in parallel. Real carpets 337 / 858 / 1,251 gems. In my
own Studio: server and client tallies matched on every push (Ore-Tub Dozer: 64 down the chutes, gem
physics at most 2.15 ms), clears, seals, the path and the last-gem marks all worked; a Sonnet review on
the Galaxy A06 and iPhone found seven UI items and six were fixed before the publish.

**Round 4 findings**
- **Clear time is set by the push, not by cash:** with no gate prices a player who only pushes clears
  the three chambers in about 6 minutes (the plan said 3 / 6 / 10); a player who sells as they go
  takes about 21. Bigger carpets would break the part budget, so pacing waits for the economy refit
  ([[Economy and Balance]]).
- **A parked vehicle hid gem cells for good:** the carpet skips cells under a vehicle, and after a
  Dev rejoin with the dozer parked in the chamber 14 gems were gone. Real joins park at the bay.
- **A cave post wedged a dozer for good:** the post fit the gap between the chassis and the blade.
  A hidden massless bumper now fills that gap; trials near every post drove free.
- **Phone review:** taps measured 40-41 px and the Gems left title 13 px on the A06, because the HUD
  canvas scales to 0.928 there; design sizes went to 48 and 16 to stay at GemMine's own 44 / 14 floor.

**Round 4, Phase 1b (2026-12-08): version 13, the Sandstone cave redone** from the owner's phone notes
on version 12 (a cluttered HUD, holes hard to push to, round pillars hard to steer round, a cheap look
with a far-off cavern that didn't belong). A shared base on master, then seven builders in worktrees
(level, sim, art, cave-world, mine-world, client, hud), a Sonnet UI review on the Galaxy A06, and fix
passes for the playtest, the yard overhead, the dressing and the fader. Each chamber opens onto the
side belts along a straight lip; three shapes with long ribs (about 340 / 900 / 1,250 gems). The look
is our own 41-piece carved kit, made in Blender by script and uploaded as models (8,368 triangles a
set, 129,754 a plot against a 150k budget), with timber shoring, seals, gem veins and six lanterns a
chamber; 1,090 cave parts a plot (budget 1,400). A client fader keeps the character in view, and zoom
is capped at 50.

**Round 4 Phase 1b findings**
- **A variant check that failed only in the game:** game scripts can't read `MaterialVariant.ColorMap`,
  so the kit drew plain until the check only tested that the variant exists
  ([[Studio and Tooling Lessons#Carved meshes drew without their texture]]).
- **The camera left the closed cave** at Roblox's default zoom of 400
  ([[Design and Balance Lessons#The camera zoomed out of the cave]]).
- **The first fader faded more than what blocked the view, flickered and opened a seam at doorways:**
  thin cones to the head, middle and feet, a dead band, a 0.2 s hold and no roof hiding under your own
  room's ceiling fixed it ([[Camera and Controls]]).
- **Brighter lanterns washed out the floor,** so global lighting stayed as it was and the floor went to
  a calmer flagstone tone.
- **HUD text at 14 read under 14 px on the Galaxy A06** (its canvas scales to 0.928), so all of it went
  to 16.

**Round 3 bugs and what fixed them**
- **No gems on the phone:** most likely the gem meshes were still in Roblox's review (Studio always
  draws your own). Every mesh now loads with a per-device status check and a primitive fallback, and
  the Dev menu shows how many loaded ([[Studio and Tooling Lessons#Gems drew nothing on the live game]]).
- **Stuck at belt gaps, so zone 3 (the first rebirth) was out of reach:** an open gate's sign went
  invisible but stayed solid at head height ([[Roblox Gotchas]]).
- **Walls flickered:** the next plot's bank started on this plot's wall face, three slabs in one plane.
- **Thrown off the vehicle at the mouth:** the exit check ran on the first frame of a mount.
- **The monument's meshes never showed:** `PreloadAsync` was given bare id strings, which it fetches
  as images; it now preloads `SpecialMesh` instances ([[Roblox Gotchas]]).
- **A reviewer's wrong claim:** "zone 1 always has gems for a weak digger"; only the newest zone keeps
  a carpet. Caught by a Studio readout (`diginfo`) before it reached the owner
  ([[Agent and Workflow Lessons#A reviewer's assumption about the running game was wrong]]).

## 7. What we'd do differently
- **Time thousands of pushable items in a spike before building the carpet.** The slice was built on
  native parts and redone at 50-60 ms a frame ([[Performance and Mobile]]).
- **Build the ledger tallies with the sim, then test the biggest vehicle in the deepest zone.** The
  hand scraper in zone 1 found none of the physics bugs.
- **Check packed wire formats against the world's final size.**
- **Model income as the minimum of its limits** before pricing tools: pushing was 10-50x over what
  the Smelter could melt, so new vehicles added nothing ([[Economy and Balance]]).
- **Run the balance review before the content builders** (as in [[ToyFactory]]): the miners builder
  and the reviewer found the same problem separately, and a third builder retuned after the merge.
- **On a 409 from the Place Publishing API, check Team Create first:** no retry passes while it is
  on and Studio has the place open (`dev.py collab off`;
  [[Studio and Tooling Lessons#Publishing a place said "Server is busy"]]).
- **Read the free badge quota before skipping badges:** it read 5 a UTC day, so all 12 can be made
  free over three UTC days.
- **Measure on a quiet machine or a phone:** with 4-6 Studios open the same run swung by 50%.
- **Check uploads passed review before publishing** (`review_status.py --thumbs`): v9 shipped meshes
  still in review, and a phone drew nothing ([[3D Models and Meshes]]).
- **Work out the clear time from the push area before setting time targets for a level:** the round 4
  plan promised 3 / 6 / 10 minute chambers that the swept area could never give.
- **Verify game code from the running game, not by re-running it in `execute_luau`:** the MCP runs
  as a plugin, so a read that game scripts can't do passed there and failed in the game.
- **Make hidden parts non-solid and give neighbours' walls a gap:** both bugs passed every Studio
  test and showed only on the owner's first ride.

## 8. Reusable code
Generic, safe to copy into a new game (never its content):

| What | Path in GemMine |
|---|---|
| Client physics for many pushable items (PBD, ball contacts, support count, box pushers, belts, sleep) | `src/client/GemSim.luau` |
| Device quality controller (benchmark, ms budget, step down and up, saved per device type) | `src/client/GemSim.luau`: `TIERS`, `controller`, `benchmark` |
| Server ledger for client-simulated items, and its packed wire format | `src/server/Services/Gems.luau`, `src/shared/Game/GemWire.luau` |
| Tooltip with a touch hold, a "press me" pulse, a model in a ViewportFrame | `Kit.tooltip`, `Kit.pulse`, `Kit.viewport` in `src/client/UI/Kit.luau` |
| Room under a window for an overlay | `Root.setWindowRoom` in `src/client/UI/Root.luau`, read in `src/client/UI/Windows/init.luau` |
| One model per upgrade look for the world and the UI (the pattern) | `src/shared/Art/Tiers.luau`, `src/server/World/Stations.luau` |
| Art by name with a nil fallback | `src/shared/Art/init.luau` |
| Art upload with a sha1 ledger; Model and Decal ids resolved to Mesh and Image ids in Studio | `tools/upload_assets.py`, `tools/art/resolve.py` |
| Free-only badge maker (public quota read, expectedCost 0, ids into Config) and icons | `tools/art/make_badges.py`, `tools/art/badges.py` |
| Badge awarder (once each, backoff, Studio only logs) | `src/server/Services/Badges.luau` |
| Sync server and plugin gated by a Workspace attribute; Open Cloud publish; Team Create on and off | `tools/dev.py` (`publish`, `collab`), `tools/studio/GemMineSync.plugin.luau` |
| Vehicle camera fit | `fitCamera` in `src/client/Mount.luau` |
| Board value that never overflows: `floor(1000 x log10(1 + x))` | `src/server/Services/Leaders.luau` |
| Art review check before a publish, no key needed (public thumbnails API, exits 1 unless all `Completed`) | `tools/art/review_status.py --thumbs` |
| Per-device mesh check with a primitive fallback and a Dev readout | `src/client/AssetCheck.luau`; the `SpecialMesh` preload in `src/client/Monument.luau` |
| Coplanar-face scan for z-fighting walls (run in Studio Edit) | `tools/studio/zfight-scan.luau` |
| A "why was each item skipped" debug readout for AI workers (per-reason counts) | `Gems.digInfo` in `src/server/Services/Gems.luau`, `diginfo` in `Debug.luau` |
| Fade only tagged pieces between the camera and the character (cones to head, middle and feet; dead band; hold) | `src/client/CaveFade.luau` |
| Tank controls in one area: the stick as throttle and turn, a shared state with a test input (`Debug "inject"`), on foot with an AlignOrientation turn, a vehicle with a wanted yaw that never winds up | `src/client/Drive.luau`, `src/client/Tank.luau`, `src/client/Vehicle.luau` |
| Lift a pusher's blade on the client: Hinge/Grip welds with a "Rest" CFrame attribute, eased up and tipped about a pivot; the gem sim takes blade speed from the rest pose | `src/client/BladeLift.luau`, `src/server/Services/Pushers.luau`, `src/client/GemSim.luau` |
| Kit pieces loaded once on the server from uploaded models, cloned and scaled, with a Parts fallback each | `src/server/World/KitParts.luau`, `src/shared/Art/CaveKit.luau` |
| A stylized carved-rock kit made in Blender by script (one-sided wall faces, roof tiles, timber), and its textures | `tools/art/carve.py`, `tools/art/carve_tex.py` |
