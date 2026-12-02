---
tags: [case-study, game]
status: M1 (core loop graybox) done, waiting on Gate B, 2026-11-30
---
# SpiritDrift

## 1. Summary
**"Spirit Drift"** (working title), an [[Open-World Action RPG]] where **you are a car**. Drive seeded
procedural American suburbs, knock elemental spirits down (a weakness hit or a fast crash), then
negotiate (pay scrap, chat, race them) or finish them for XP. Contracted spirits are instant-swap
forms (1-4) with two powers each (Q around you, F in front). Mario-Kart-style item boxes help the
early grind; cul-de-sac portals open mission-style bosses for whoever is nearby. PvE only. Started
2026-11-30 from the owner's pitch (mechanics referenced from SMT, Persona 5 Scramble, Ben 10, WoW,
Mario Kart DS; all characters original).

## 2. IDs and repos
| What | Value |
|---|---|
| Repo | local `Documents\roblox\SpiritDrift` (branch master; no remote yet); start from `docs/handoff.md` |
| Plan | `docs/plan.md`; design notes `docs/design.md`; M1 contract `docs/m1/brief.md` |
| Prototype | `prototype.html` (built from `prototype/*.js` by `tools/build-prototype.mjs`; headless `tools/smoke.mjs`; parity refs `tools/proto-ref.mjs`) |
| Published | privately by the owner, 2026-11-30 |

## 3. Decisions and why
- **Gate A (2026-11-30), owner:** "fun". Changes: roads way bigger (~2x), offroad only -5% speed,
  Mario Kart item boxes for the early-game grind (rubber-banded by zone level and HP; never sold).
- **Zones, not level scaling** (rings around Downtown), level sync only in dungeons; EXP share for
  the whole party (owner).
- **One place for the MVP:** dungeons are pocket arenas in the same server (genre research: "nearby"
  is rarely anyone, so portals also ping the whole server); 12 players; a new seed per server.
- **Pure modules in prototype units (px)** with one scale constant, so parity with the HTML
  prototype is exact; the prototype's mulberry32 ported bit-exact (`sdcore/shared/Rng`).
- **Gate B (2026-11-30):** chase camera kept; MK8-style driving tuned in a Drive Lab with presets;
  a Guard meter instead of spin-outs on every weakness hit; Q/E spirit powers + F personal ability,
  menus by click only; HUD direction A (a car-dashboard arch) picked from 3 mocks; zone biomes;
  a bigger race-track world; 2 Item Slots pass.
- **Built as StudStart features** (`src/features/<id>`, one per builder) talking through a shared
  registry (`sdcore/server/SD`: `SD.World`, `SD.Car`, `SD.Combat`...), so six builders never share a
  file.

## 4. Numbers
Prototype parity references in the repo's `docs/m1/parity.json`; prices in `docs/plan.md` section 6.

## 5. Results
- M1 built in one day by 6 parallel feature builders + 2 fix rounds (5 + 2 fixers), merged with
  zero conflicts outside generated files: 16 StudStart features, 1,814 Lune checks, 15/15 Studio
  smoke tests, pacing bots (scripted + naive, 5 seeds) passing every target.
- The AI playtester found what the checks couldn't: the Lv 7-10 ring seconds from spawn (map grown
  19x19 -> 27x27), a Talk prompt cropped by its BillboardGui, a race that "escaped" from banked
  safe-zone time, phone buttons under the minimap.
- The prototype's XP numbers ended the game in minutes (scripted bot Lv 10 in 4.5 min); tuned to
  950 x lv^2.1 (Lv 10 at ~3.6 h).

## 6. Reusable code
| What | Path (SpiritDrift repo) |
|---|---|
| Bit-exact JS mulberry32 in Luau | `src/features/sdcore/shared/Rng.luau` |
| Feature registry + signals (no BindableEvent table copies) | `src/features/sdcore/server/SD.luau`, `client/SDClient.luau` |
| Seeded suburb generator (maze + loops + cul-de-sacs) | `src/features/world/shared/WorldGen.luau` |
| Arcade top-down car maths with drift tiers | `src/features/car/shared/CarMath.luau` |
| Lune open-world pacing bots (scripted + naive) | `tools/pacing/` |
| Prototype parity references from a headless JS prototype | `tools/proto-ref.mjs`, `tools/smoke.mjs` |
