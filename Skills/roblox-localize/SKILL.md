---
name: roblox-localize
description: Localize one of the owner's Roblox games - the code pass that turns UI sentences with numbers or names into keyed strings (Loc module, Text tables, the loc check, the CSV export: in every StudStart game from 2026-12-03, copied from StudStart's template into older games), then the Creator Hub setup in the built-in browser (upload the CSV past Roblox's ~50-entries-per-try timeout, turn on text capture and translated text, add every language Roblox auto-translates, turn on automatic translation of strings and of the name and description). Use when the owner asks to localize or translate a game, add languages, upload a localization CSV, or invokes /roblox-localize; also the localization step of the launch checklist.
argument-hint: [game folder] [code | hub]
---

# Localize a Roblox game

Request: $ARGUMENTS

The vault is the folder two levels up from this skill (`<vault>/Skills/roblox-localize/`; resolve
the junction to find it). The rules (what gets a key, names, numbers, fitting, limits) are on
`Launch/Localization.md`: read it first. This file is the procedure. When they disagree, the page is
newer: follow it and fix this file.

The game is the one named, or the current project. Its universe id is in its case study or
`docs/handoff.md` (or `game.GameId` from its Studio). Two parts; do A, then B. `code` or `hub` in the
request means only that part.

## A. The code pass (an agent job; split it across builders by feature)
The reference implementation is StudStart's template (`<workspace>/StudStart/template`, its
`docs/localization.md`); the catalog's features come keyed. SpiritDrift was the first (2026-12-03).
1. **Base.**
   - **A StudStart game made from 2026-12-03 already has it** (`src/shared/Core/Loc.luau` exists):
     skip to step 2. Its catalog features are keyed; only the game's own code (`src/game`, the
     features it wrote or changed) needs the pass.
   - **An older game** (one agent, commit it before the fan-out): copy from StudStart's template:
     - `src/shared/Core/Loc.luau`: `Loc.t(key, args)` (client language; English on the server and
       in Lune), `Loc.forPlayer(player, key, args)` (server text a player sees as is), `Loc.source`,
       `Loc.format`, `Loc.fitSize` / `Loc.fitLines` (longer languages); never errors, falls back to
       the English source; its header holds the rules, translate-once included;
     - `src/shared/Config/Text.luau` (prefix `core`) and the keyed `src/shared/Core/RewardMath.luau`
       lines (`text(r, player?)`, `lines(list, player?)`, `name(r)`) if the game's RewardMath is
       StudStart's;
     - `tools/lib/LocTables.luau`, `tools/checks/loc.luau` (tables load, `{param}` well formed,
       every used key exists, every entry used, format and fit tests, the CSV current),
       `tools/loc/export.luau` (writes `docs/loc/<Game>-source.csv`: `Key, Context, Example,
       Source`, with the key in Context because the cloud table refuses a duplicate Source +
       Context; the name comes from `project.base.json`);
     - wire `LocTables = require("./LocTables")` into `tools/lib/Checks.luau`'s ctx, and, if the
       game has StudStart's `tools/lib/Gen.luau`, the CSV into `Gen.render` (StudStart's Gen shows
       how: then `generate` keeps it current); copy `docs/localization.md` (fill `{{gameName}}`
       and `{{currency}}`);
     - a catalog feature the game still has unchanged: copy StudStart's keyed files over it
       (diff first: the game owns its copy).
2. **Fan out** (one builder per group of features, in worktrees, all in one message;
   `Owner and Environment/Parallel Agents.md`): each finds every player-facing sentence with a
   changing part in its features (`rg` for `..` string joins and backtick strings that reach UI or
   toasts), moves it into the feature's Text table, and calls `Loc.t` / `Loc.forPlayer`. Brief
   them with the page's rules, above all **translate once, at the edge**: a remote carries data (a
   level, a name, an amount, a reward list), never a finished sentence the other side wraps in its
   own keyed sentence. Server code that builds text a player sees as is passes the player.
3. **Merge**, then `lune run tools/loc/export` (re-run it to settle CSV merge conflicts), then
   `lune run check`, then the Studio smoke test: English output must look exactly as before.
4. Commit by file name. Push only with the owner's yes.

## B. Creator Hub (an agent job in the built-in browser; the owner only signs in)
The ledger row for this task (`~/.claude/task-ledger.md`) says why there is no API route: Open Cloud
has no localization, and the dashboard's web API would need the owner's cookie from a script. So it
is the dashboard UI, driven by `hub.js` in the page. Turning these on is the owner's request; no
further yes is needed for B's own steps. Never press anything else on the dashboard.

1. Open `https://create.roblox.com/dashboard/creations/experiences/<universeId>/localization` in
   the built-in browser. A sign-in page: ask the owner to sign in there (stay in that browser).
2. Paste the whole of `hub.js` into `javascript_tool` (again after every reload). It defines
   `window.LocHub`. Call one helper per `javascript_tool` call, `await LocHub.<name>(...)`; each
   returns within ~40 s with what it did.
3. `await LocHub.settings()`: Automatic Text Capture and "Enable translated text in experience" on
   (Roblox turns on the stale-entry cleanup with capture; it only drops unedited auto-captured
   strings, never uploaded ones).
4. Upload the CSV:
   - `python -I <skill>/csv_payload.py <game>/docs/loc/<Game>-source.csv <scratchpad>/payload.js`
     prints the file's bytes and sha256;
   - paste `payload.js` into `javascript_tool` unchanged; its `{ bytes, sha }` must equal the
     script's (else the paste changed the text: paste again);
   - `await LocHub.upload()`. Roblox saves about 50 new entries per try, then reports "upstream
     request timeout". Then `location.reload()`, re-paste `hub.js`, `upload()` again (the CSV stays
     in the tab's sessionStorage). Repeat until it returns `done: true` (Added 0). 295 entries took
     6 tries. It stops without confirming when the dialog would delete translations: ask the owner.
5. Languages: `await LocHub.targets()` lists the languages Roblox auto-translates English into (18
   on 2026-12-03). Add all of them (automatic translation is free within the quota shown on the
   Languages tab), unless the owner names a list: `await LocHub.addLanguages()` (or
   `addLanguages(['German', ...])`), repeated until `missing` is empty.
6. `await LocHub.autoTranslate(0)`, then `autoTranslate(next)` until `next` is null: automatic
   translation of the experience strings and of the experience information (the name and
   description) on for every language.
7. Reload, re-paste `hub.js`, `await LocHub.status()`: `stringsOn` and `infoOn` must equal `count`.
   Translations fill in within hours (`complete` goes to 100%).
8. Clean up: `sessionStorage.removeItem('__loccsv')`.

Every later Text change: export, check, then B.4 only.

## After
- Write it down in the game's repo (FINISH list or handoff, `docs/localization.md`): what was
  uploaded, the languages, the date.
- Append the ledger line (`~/.claude/task-ledger.md`).
- A selector in `hub.js` broke: fix it, date it, and add a lesson
  (`Lessons/Launch and Marketing Lessons.md` and the Lessons Index).
- Report to the owner: the languages, that name and description translate automatically, and
  that players see translations once the build that holds the keyed code is published.
