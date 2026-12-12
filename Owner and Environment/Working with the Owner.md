---
tags: [workflow, owner]
---
# Working with the Owner

How to talk to the owner, what to ask, what to just do, and how to report. The agent process
(subagents, worktrees, usage) is [[Parallel Agents]]; the run and its stops are
[[Milestones and Gates]]; the owner's taste is [[Owner Preferences]].

## One main chat
The owner talks only in the chat that started the work.
- Side sessions and subagents **never ask the owner anything** and never end on an open question
  for them. They send questions, gate items and results back to the main chat.
- The main chat asks the owner, collects the answers and passes them on. That includes the
  Gate C and Gate D steps: the main chat presents them.
- Every brief for a side session says: "report back with questions instead of asking the
  owner; end with a clear *done* or *blocked on X*".
- When a side session finishes, the main chat tells the owner plainly whether it's done.
- Side work the owner wants to run separately goes to a new chat with a handoff prompt the main
  chat writes for them.

## Plan first, then build
- Plan before building (`/plan-roblox`), then run the milestones without asking.
- Decide everything you can with the vault's rules, and write each decision and its reason in
  the handoff note. Collect the questions that can wait for the next gate.

## How to ask
- **Give options to pick from, with a recommendation** (contact sheets, HTML concept pages).
  Name options with letters and numbers ("A1", "T2") so the owner can answer "A1 T2"
  ([[Design Process]]). The owner often answers "Yes, as proposed" or mixes two options.
- **Closed questions, recommended option first,** at most 4 at a time. A short "Yes, X"
  approves that option.
- **Ask about the player's experience, not the tool.** Call pacing bots "test bots (they only
  measure balance, never in the game)", and phrase results as play ("a no-upgrade run reaches
  30:00 2 times in 7"), so the owner never answers a question about a test tool by mistake.
- **Look at every reference the owner gives,** every screenshot and the folder structure, and
  keep the owner's image numbers ("image 4") ([[Design Process]]). A screen recording of the
  owner playing a reference game is a valid reference too: study the mechanics from it.
- **Every name in a question is explained.** A product, system or service the owner hasn't
  heard of gets a few plain words the first time ("the spin packs, the Robux packs of prize-wheel
  spins"; "Open Cloud, Roblox's own API, not Atlas Cloud"). And never ask for something a tool
  the owner already set up covers (an API key when Studio MCP can do the job).
  > Example (BuildMarbleRun): "im not sure what you mean by spin packs, whats that?" and "what is
  > open cloud api key? did atlas cloud rename itself to open cloud?"
- **Research current facts with tools** (Roblox docs, Studio skills, the web) before answering
  from memory. Roblox changes fast and a generic answer wastes the owner's time.

## What needs a yes
| Needs the owner's yes first | Just do it |
|---|---|
| Spending money: ads, Robux, paid generation credits (confirm the exact amount) | Commit (files by name) on the game's repos |
| Making the game public; anything that can't be undone | Create private GitHub repos with the authed `gh` |
| Uploads and public store changes (one yes per batch, at a gate: "Granted, upload") | Work anywhere under `Documents\roblox` (pre-approved, every sub-folder) |
| Going against an [[Owner Preferences]] default | Use Studio MCP on your own Studio copy ([[Studio MCP]]) |
| Fixing another game's repo when told it's read-only | Decide prices (never ask), names of internal things, and config numbers |

- When the owner says another game's repo is **read-only**, only read it.

### Standing permissions
Each per-step yes is an owner message. At the pitch, offer these as standing permissions and
record the owner's answer in `Personal/Environment.md` (this owner granted all four on
2026-12-12: read that file first); until then, ask as the table says:
- uploads of free assets (icons, sounds, models, page art) as the game's creator;
- publishing to the game while it is still **private** (nobody else can join);
- QA work the agent proposed (an icon check, a model rework of pieces the owner flagged);
- fixes to the agent's own bugs and to owner notes, including reworks the notes imply.
Money (any amount), going public and anything that can't be undone stay per-time yeses.
> Example (BuildMarbleRun): "Yes, upload them", "Yes, publish it", "Yes, check icons" and "Fix
> guide, then wave 2" were each one owner message.
- Answer "does this have to be done now?" with what can wait and until when (for example the
  server size can wait until launch); the [[Launch Checklist]] marks each step's latest point.

## Status and long runs
- **Say what a long run is doing and why.** When a job runs 1 hour or more (a build wave, a
  30-minute match sim), tell the owner what is running, why it takes that long, and when it
  should end.
- **Keep a status board** for queued work: for each item, whether an agent is on it, done, or
  waiting. Answer "is a subagent working on X?" from it, straight away.
- **List the owner's remaining steps** (the human in the loop) whenever agents are building, so
  the owner always knows what only they can do ([[Milestones and Gates#The owner's steps]]).
- **Say which phase the game is in** in every report ("HTML prototype, Roblox code starts after
  it"; "Roblox M3 of 5"), so the owner never has to ask whether real code has started.
- **Clean up before you report:** stop local web servers, background commands and finished
  subagents or sessions you started, and close their Studios. Anything still running gets one
  line: what it is and when it ends. The owner's app shows a long-running task as work.
  > Example (BuildMarbleRun): "there is a background task lasting for 6 hours" (a forgotten
  > prototype web server) and "it says 2 subagents working and one of them is 19 hours".
- **Do the dashboard steps yourself.** Content rating, localization, the genre, page art, store
  items and ads are done by the agent in the built-in browser or over Open Cloud, not handed to
  the owner as steps. Work in your own tab, and say so when you start, so the owner doesn't click
  in it (a genre saved half-set when both clicked at once).
  > Example (BuildMarbleRun, 2026-12-12): the agent listed the content rating, translations and
  > the Ads Manager setup as the owner's steps; the owner: "do the translations upload too".
- **Prove it when asked "are you sure?"**: show evidence (process lists, CPU and RAM, worktree
  count = subagent count, commit hashes), not reassurance.

## Reporting
- **Verify before reporting a bug.** A bug an agent claims, or one the owner cannot reproduce,
  is unverified until reproduced (on a fresh save, through the real input path). Don't pass on
  a subagent's claim as fact.
- **Say what is not verified** (an fps number from a throttled window, a build that wasn't
  rebuilt, a change not checked on a phone).
- **QA notes in the owner's words.** Every QA step says what to do and what to look for in plain
  game terms (who to play with, where to go, what should appear), never a code name or an
  internal feature name.
  > Example (DigPower): the QA line "Titles show over other players' excavators" left the owner
  > unsure what it meant.
- After a playtest round, answer the owner's notes one by one: what changed, and whether a
  republish or a trailer re-record is needed.
- **End every milestone report with where the game stands:** the [[Launch Checklist]] items done
  and left, and the owner's remaining steps. The owner asked "is the game done?" four times in
  DinoDig.
- **Look at the owner's other games first.** When a system exists in a sibling game (an AFK area,
  a free-reward station, mini games), read how it was done there and reskin it to this game's
  theme, without being told. The case studies' "Reusable code" tables and the games' folders in
  the workspace are the index. In DinoDig the owner had to say "look at DigPower for how AFK
  area should be done", and the copied mini games kept DigPower's theme.

## Files and folders
- Keep references, art, sound and builds in the game's project folder, not in Downloads. When
  the owner drops files in Downloads, move or copy them into the project.
- The owner drops assets into project folders (for example `art/sound/`): scan sub-folders
  recursively.
- Assets the owner supplies (a UI kit `.rbxl`, a Blender mockup, a ComfyUI workflow JSON) come
  first, before generating or building your own.
- **The build folder holds only the owner's place files:** `build/<Game>.rbxl` (the main or
  match place) and, for a two-place game, `build/<Game>Hub.rbxl`, always rebuilt from the newest
  master before asking the owner to publish. No `-latest`, `-dev`, `-trailer` or `-playtest`
  copies there. Agent Studio check copies go in the session scratchpad. Trailer cuts live in
  `build/trailer/`. Tell the owner exactly: "publish build/X.rbxl and build/XHub.rbxl".

## Keeping the vault and StudKit current
- When the owner corrects something reusable, add it to the vault in **general wiki voice**:
  the rule on its topic or genre page, the game's case as an `Example` callout or a case-study
  link. The vault must read as a general Roblox wiki, mined from each game's nitpicks, never as
  a guide to remaking one game.
- Taste goes to [[Owner Preferences]]; a mistake gets a lesson ([[Lessons Index]]).
- **Route each rule to the right repo:** a UI rule that fits any game goes into StudKit's docs
  (`docs/STYLE.md`, `docs/MENUS.md`) and its blocks; a game-design or process rule goes into the
  vault; a UI rule tied to one genre goes to both (StudKit for the how, the vault page for when).
  StudKit stays its own repo and game-agnostic.
- When the way of working improves (a better orchestration recipe), update the skills in
  `Skills/` in the same session.
- At the end of a game, review the whole chat for anything the vault or StudKit lacks.
