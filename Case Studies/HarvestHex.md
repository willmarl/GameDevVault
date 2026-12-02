---
tags: [case-study, game]
status: public 2026-11-29; $25 ad test running to 2026-12-04
---
# HarvestHex

## 1. Summary
**"Harvest Hex: Scythe Survivors"**, a [[Roguelite Survivors]] game in the style of Vampire
Survivors. A farmer on foot cuts packed wheat with weapons that fire by themselves (no aiming).
Wheat gives XP, each level-up offers 1 of 3 cards, and corrupt machines and animals get tougher
until a portal opens and the near-impossible Rust Reaper hunts the players. Up to 6 players share
a hex map with an optional PVP centre. Between runs, a Hub sells permanent upgrades (the Barn),
hats (the characters) and pets. Started 2026-11-25, published privately 2026-11-27, public
2026-11-29.

Sub-pages: [[HarvestHex - Milestone Log]] (what each milestone built, with check counts),
[[HarvestHex - Monetization and Pacing]] (the 36-item store and every pacing result),
[[Ads Tests]].

## 2. IDs and repos
| What | Value |
|---|---|
| Repo | private `willmarl/HarvestHex` (branch master), local `Documents\roblox\HarvestHex`; start every session from `docs/handoff.md` |
| Places | two: the Hub (start place) and "Harvest Hex: Match" |
| Build files (the owner's two) | `build/HarvestHexHub.rbxl`, `build/HarvestHex.rbxl`; agents work in their own copies |
| Store page | name "Harvest Hex: Scythe Survivors", title tag `[🧪 EVOLUTIONS]`, promo text "Evolve. Survive. Harvest!", genre Survival (no subgenre), description with emoji (`Config/Game`) |
| Content rating | Roblox label **Mild** (Violence Repeated / Mild); the full sheet is `docs/content-rating.md` (from `docs/content-rating.json`), summary on [[Content Rating]] |
| Server size | the match 6 (the lobby maximum) |
| Thumbnails | 5: hero, cards, the Reaper, the Hub, the squad (`art/thumbnails/README.md`) |
| Store | 36 items live: 7 passes, 29 products; ledger `docs/robux-ids.tsv` ([[HarvestHex - Monetization and Pacing]]) |
| Uploads | Gate C: 45 UI icons, 37 sounds (32 effects, 5 loops), 12 field models. Launch (2026-11-29): the 42 M5 icons (`docs/m5/icons.md`) plus the `xp` pop badge and the `starter_pack` and `spin_pack` icons, all uploaded and approved by moderation; ids in `src/shared/Config/Images.luau` |
| Ad test | $25, 2026-11-29 to 12-04 ([[Ads Tests]]) |
| Trailer | 40 s and 15 s cuts, landscape and 9:16, plus a brand-only version: `build/trailer/` |
| Checks | `lune run tools/check`: 29,260 at launch; 30,522 after the egg tiers (2026-11-29) |
| Prototype | `prototype.html` (one file, Canvas 2D, headless sim on `window.HH`); plan `~\.claude\plans\compressed-giggling-spark-*.md` |
| Key docs | `docs/handoff.md`, `docs/roblox-plan.md`, `docs/m4/*.md`, `docs/m5/design.md`, `docs/trailer.md`, `docs/ads.md`, `docs/releases.md` |

## 3. What we built vs the checklist
Status against [[Genre Feature Checklist]] on 2026-11-29 (launch):

| Feature | Status |
|---|---|
| Like + join group reward | built (FREE REWARDS chest) |
| Friend boost | built |
| Favourite prompt | built |
| Gifting | built (a gift product per pass) |
| Leaderboards | built: Top Spenders, Top Level, Top Survivor; scrolling top 50 with "Your rank" past 50 since 2026-11-29 |
| Feedback mailbox | built |
| "+N" pop-ups | built (Grain over XP, one stacked column) |
| Screen confetti | built (six big moments) |
| Pitch ramping | built (pickup combo, a semitone a step, up to 8) |
| Robux purchase effect, thank-you line | built |
| Rebirth | N/A: the Barn and the Farmer Level are the meta |
| Sub upgrades | built: Barn (12 upgrades), 17 hats, 13 pets from Bronze / Silver / Gold eggs (2026-11-29) |
| Tech tree | N/A: the Barn is a list |
| Achievements | built as unlock goals in a Collection window, plus the Farmer Level |
| Earns offline | N/A |
| Roguelite roster | built: 16 weapons, 14 passives (a run holds 6 + 6) |
| Evolutions | built: 16 |
| Unlock goals | built, with Grain and three Robux Unlock Skip tiers |
| Run length modes | built: Quick 5, Short 10, Long 20, Classic 30 min, with a reward table |
| Dev end-game skip | built (owner-only Dev panel, 5-tap on the timer on a phone) |
| Stat ladder passes | built (x2 / x4 Grain, +50% XP) |
| Top-up | built |
| Pay to speed up time | N/A (no timers) |
| Pity | built (eggs) |
| Limited supply OP item | not built |
| Free spin | built (wheel top right, MEGA PRIZE slice, paid 1 / 3 / 10 spins) |
| Free x2 boost early | built (x2 Grain) |
| Daily reward | built (7-day calendar, top right) |
| Events | not built |
| TP buttons | partly: the Play button walks you to a free pad |
| Match minimap | built (see section 4) |

On 2026-11-28, before MVP waves A and B, the column read "missing" for the group reward, friend
boost, favourite prompt, feedback mailbox, confetti, pitch ramping, pity, free spin, free x2 and
daily reward; "partly" for the pop-ups and achievements; and "M5" for the roster, evolutions,
unlock goals, modes and dev skip. Waves A and B and M5 built all of them.

## 4. Decisions and why
**Match**
- **The map came from the owner's sketch:** 37 flat-top hexes (radius 3), named `0101` to `0707`
  (column then row, centre `0404`). Six green spawn cells (0402, 0603, 0605, 0406, 0205, 0203)
  are safe from players only. The red centre, the Bloodlust, has no wheat, is always PVP with
  x1.5 PVP damage and x2 loot, and holds the portal. Every other cell is packed wheat.
- **Only weapons break wheat;** machines and animals don't mow. The field is packed to the brim,
  one full block per 2.2-stud grid square ("pixel art you cut"): the Gate B owner verdict was
  "mechanically good, visually not" for thin sticks.
- **Wheat renders on the client only,** inside the camera view, from a shared seed; the server
  holds bits and does the cut maths. 60 fps with ~1,600 squares on screen.
- **PVP is secondary:** leaving your cell flags you (5 s after you return). A PVP death costs 25%
  of the run's Grain and sends you home, not out. Meta and Robux power soften to their square
  root in PVP. Hat perks apply at full strength.
- **The Reaper is near impossible** (the genre's Reaper). Since the 2026-11-29 playtest it
  appears next to ONE target 15 s after the portal opens, stands 1 s, then runs at 44 studs/s
  (the fastest player is 33.6). If one falls, a bigger wave rises; the match ends at the mode's
  end time (35:00 in Classic). Portal-goers bank x2, field survivors x1.
- **Run modes** (owner, 2026-11-28: 30 min may be long for kids): 5 / 10 / 20 / 30 min on the pad,
  longer pays more, per-mode XP and elite HP.
- **Multiplayer rules:** pickups go to whoever grabs first, a PVP kill pays the killer, scrap rain
  grows with players, the boss's HP counts every player it could hunt. Level-up stasis (you and
  foes within 12 studs freeze 3 s on cards) is on by default only with 2+ players; a solo match
  pauses.
- **No in-game bots:** solo means playing alone, as in the genre. The prototype's 5 bot
  neighbours stood in for multiplayer only there.
- **Camera and controls:** a fixed RTS tilt (like StarCraft 2 or Warcraft 3), stated in the plan.
  The farmer turns instantly (AutoRotate off) so front-facing weapons can kite. The HUD shows all
  6 + 6 slots.
- **The minimap** (owner: "im getting lost"): the 37 hexes, home ringed, you as an arrow, other
  players as dots (red while flagged), the portal. No foes or events on it: the fixed view is a
  fairness rule. No hotkey.

**Meta and Hub**
- **Two places from one repo:** the Hub (Barn north, hat rack west, egg stand east, 4 match pads
  south, each station 2-4 s on foot) and the match. On a pad the host picks size 1-6 and PVP
  (off by default), then Start now or a 20 s countdown; the pad teleports to a reserved server,
  with settings in a MemoryStore map keyed by PrivateServerId ([[Multiplayer and Places]]).
- **The hat is the character** (Roblox can't swap avatars): each hat brings a starter weapon and
  a perk, unlocked by a goal or for Grain. Game hats replace avatar hats only and keep the hair.
- **One multiplier stack** (Barn, hat, pets, Lifetime Harvest meet the passives in
  `RunMath.stats`). Grain banks on death x1, win x2, time's up x1, leaving and shutdown.
- **Farmer Level:** an account level, cosmetic plus rewards, **no stat bonus**, so PVP stays fair
  and the Barn keeps its value. XP is ~90% time survived, so a run's XP stays steady and "levels
  take N runs" holds. Top Level replaced Top Harvest on the boards.
- **Eggs cost Grain only** (no paid random eggs); paid wheel spins are the one random paid item,
  with odds shown and PolicyService respected.
- **Egg tiers (2026-11-29):** Bronze 1,000 (the old egg, unchanged, its pity carried over),
  Silver 5,000, Gold 25,000 (Moon Hare, Mythic, 7%, pity every 25th). The pacing bots put Bronze
  after the first run, Silver after 2-3 runs, Gold at 4-5 mid runs. Pet Grain adds up in one
  source so no egg team beats the x2 pass. A hatch reveal (shake, crack, pop, tap to skip) and
  Auto. Table: the repo's `docs/m5/eggs.md`.
- **Pacing analytics (2026-11-29):** total playtime in the save, a per-mode match funnel
  (survived 1/2/5/10/15/20/30 min, portal, Reaper, won) and time-to-first events (first
  evolution, unlock, hat, egg, Farmer Lv 5/10, Classic win), with report tables in
  `tools/analytics.py` ([[Analytics and Data#Playtime, match survival and time-to-first]]).
- **Live-ops top right:** Daily and Spin are labelled icons with a red "!" beside the gear and
  the music note; Settings is the coloured-rows block with Music, Sound effects and the Top
  Spenders toggle.

**Store page:** the owner left the name to the agent: "survivors" is the genre's search word,
"scythe" the verb, "Harvest Hex" the brand. Sub-places are named "<Game>: Match" so a later
game's places don't clash. The prize wheel's "JACKPOT" slice became "MEGA PRIZE", which moved
Roblox's label from Moderate to Mild ([[Content Rating]]).

## 5. Numbers
See [[HarvestHex - Monetization and Pacing]]: the store with every id, the pricing reasons, and
every pacing result from the prototype to M5.

## 6. Results
- The owner played the published Hub on 2026-11-27 and the whole game on PC and phone on
  2026-11-28 ("didn't experience any issue"); that playtest started M5.
- Public 2026-11-29 with the store live (36 items) and the trailer cut.
- The $25 ad test runs 2026-11-29 to 12-04; the report is due ~12-06 ([[Ads Tests]]).
- No live player data yet. The benchmark to beat is DigPower's D1 3-6% ([[DigPower]]).

## 7. What we'd do differently
- Start a roguelite with the full genre kit (big roster, evolutions, unlock goals, run modes,
  dev skip, distinct weapon looks) instead of 6 weapons ([[Design and Balance Lessons]]).
- No emoji stand-ins: generate each icon when its item is added ([[Design and Balance Lessons]]).
- Call pacing bots "test bots" when asking the owner ([[Agent and Workflow Lessons]]).
- Push master before spawning worktree agents; never end a headless turn with agents running
  ([[Agent and Workflow Lessons]]).
- No casino words anywhere from day one ([[Monetization and Policy Lessons]]).
- Freeze the HUD before footage, and keep trailer cameras off orbiting weapons
  ([[Launch and Marketing Lessons]]).

## 8. Reusable code
Generic parts worth copying (paths in the HarvestHex repo). Several started as DigPower ports
([[DigPower]] section 8).

| What | Path |
|---|---|
| Deterministic match sim shared by server and Lune bots | `src/shared/Sim`, `RunMath` |
| Pacing bots (kite, naive, chests, evolve, hunt; `-- assert`) | `tools/pacing` |
| Per-feature check files, mutation self-tests | `tools/checks/*.luau`, `tools/lib/LiveKit.luau`, `docs/waveA/` |
| Saves, teleports, the store (both places) | `src/common/DataService`, `Teleports`, `StoreService`, `Shared/StoreMath` |
| Busy teleport buttons | `Shared/TeleportBusy`, `Shared/UI/TeleportButton`, StudKit `Primitives/Spinner` |
| Leaderboards (scrolling, PlayerGui faces) | `Common/GlobalBoardService`, `Shared/BoardPanel`, `BoardMath`, `BoardMock`, `BoardLooks`, `Controllers/BoardRankController` |
| Tiered eggs, hatch reveal, Auto | `Config/Barn.eggs`, `Shared/HatchMath`, `UI/EggCard`, `UI/HatchReveal`, `Shared/PetModel` |
| Match funnel, time-to-first | `Shared/MatchFunnel`, `Common/Analytics` (`first`, `checkFirsts`, `matchObserve`), `tools/analytics.py` |
| Account level | `Config/FarmerLevel`, `Shared/FarmerLevel`, `common/FarmerService` |
| Retention (daily, spin, boosts, community, favourite) | `DailyService`, `SpinService`, `common/BoostService`, `Shared/CommunityMath`, `FavoriteService` |
| Pop-up stack, confetti, pickup combo | `Shared/GainPopMath`, `ConfettiMath`, `ComboMath` |
| Minimap | `Shared/MinimapMath`, `UI/Minimap` |
| Coplanar-face (z-fighting) check | `Shared/Coplanar`, `tools/checks/coplanar.luau` |
| Corner and HUD geometry | `CornerLayout`, `PolishLayout` |
| Revive countdown | StudKit copy `CountdownRing` |
| Trailer director for two places, far-field slabs | `TrailerService`, `TrailerMath`, `Shared/FarFieldMath`, `Controllers/WheatFarField`, `tools/trailer/assemble` |
| Page text in one config with claim checks | `Config/Game`, `tools/checks/gamepage.luau` |
| Store ledger | `tools/store-ledger` |
| Analytics | `analytics.json`, `tools/analytics.py`, `docs/releases.md` |
