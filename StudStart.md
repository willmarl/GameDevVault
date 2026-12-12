---
tags: [moc, starter]
---
# StudStart

> **Built 2026-11-30. Start every new game here** ([[Start a New Game]] step 0).

StudStart is the starter repo every new game begins from: the `StudStart` folder next to the
vault (its own git repo). It's made for agents: deterministic scripts do the mechanical work (copy, wire, register, check), so
the agent spends its effort on the game's own loop, balance and art. Web analogy:
`create-next-app` for the base, plus shadcn's `add` for features you copy in and own.

| Command (run in `Documents\roblox\StudStart`) | What it does |
|---|---|
| `lune run new <Name> --preset base\|simulator` | `..\<Name>`: a game that runs in Studio at once: save, store, Shop, HUD, settings, toasts, dev panel, checks, a placeholder "Foo" loop (step on a plate, gain 1 Coin), plus the preset's features; checked and built |
| `lune run add <feature> --into ..\<Name>` | copies a tested feature from the catalog into the game, regenerates the registry and project file, runs its checks, prints the `TODO(agent)` items it leaves (also `lune run add` from inside the game) |
| `lune run remove <feature> --into ..\<Name>` | takes it out again, as cheaply |
| `lune run doctor --into ..\<Name>` | every [[Golden Rules]] item a script can check (no emoji, no flat images, prices end in 9...); `--launch` also fails on any `TODO(agent)` left |
| `lune run list` | the catalog, one line per feature (`docs\INDEX.md`) |
| in the game: `lune run check` / `check-one <names>` | the core's and every installed feature's checks |

**Smoke test in Studio** (your own Studio, Playing, one player), every installed feature at once,
in `execute_luau` (Server): `return require(game.ServerStorage.Smoke.RunAll:Clone())` gives one
PASS / FAIL line per feature.

Nothing is wired by editing shared code: the save template, remotes, services, HUD slots, Dev
buttons, the world layout (no overlaps) and checks are generated from the installed features, so
`add`/`remove` never conflict, and parallel agents can each add a feature.

## The catalog (2026-11-30)
- **base** preset: `daily` (7-day calendar, Skip Day / Unlock All), `spin` (wheel, odds, MEGA
  prize with pity), `freerewards` (join-the-group chest), `friendboost`, `playtime` (7 gifts a
  day), `quests` (3 daily + 4 weekly), `leaderboards` (world boards, top 50 + your rank),
  `starterpack`, `devgallery` (dev-only: every model beside its icon, go / back / give one of
  every item, and the filmed tour cut into contact sheets: [[Testing#Before every owner playtest]]).
- Every game's core has `Shared/Core/Coplanar` (z-fighting) and `Shared/Core/Ground` (sinking /
  floating models) for its checks and smoke scripts.
- **simulator** preset: base + `pets`, `crates` (bronze / silver / gold world stations, x1 / x10
  / Auto, pity), `inventory`, `rebirth`, `afkpit`, `minigames` (DigPower's three, at the pit).
- `hello`: the example feature (every plug-in point once): copy its shape for a new feature.
- Later: the roguelite run loop and the Hub + Match places (from [[HarvestHex]]), the trailer
  director.

## Where to read more
`Documents\roblox\StudStart\README.md` (quickstart), `docs\SPEC.md` (what and why),
`docs\CONTRACT.md` (the plug-in API a feature codes against), `docs\INDEX.md` (the catalog),
each feature's `catalog\<id>\CARD.md`. The UI comes from StudKit.