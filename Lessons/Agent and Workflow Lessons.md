---
tags: [lessons, agents, workflow]
---
# Agent and Workflow Lessons

Lessons about running AI agents, worktrees, machines and the owner's time. Each one is
Symptom / Cause / Rule / Example; the rule's full wording lives on the linked page. Index:
[[Lessons Index]].

## Parallel agents

### A milestone built one feature at a time
- **Symptom:** a whole milestone took one long session; the owner asked why there weren't more
  agents.
- **Cause:** features were built in sequence, with only 3 helper agents.
- **Rule:** fan every milestone with 2+ independent features out to parallel agents, each in its
  own worktree, on a shared base ([[Parallel Agents]]).
- **Example:** HarvestHex M3, 2026-11-26. Parallel builds then saved about 6 hours.

### Cold subagents re-read the repo
- **Symptom:** resuming a 2.4 MB orchestrator transcript plus 6 cold subagents used 15% of a
  5-hour usage window in 3 minutes.
- **Cause:** every cold agent re-read the same files, and the resume reloaded the huge transcript.
- **Rule:** read once, write a brief file, start fresh agents (never fork, 2026-12-16); never resume a big transcript, start a fresh orchestrator with a
  short brief ([[Parallel Agents]]).
- **Example:** HarvestHex M5, 2026-11-28.

### A shared base keeps 8 branches merge-clean
- **Symptom (good):** 8 worktree agents merged with conflicts only in the `Main.*` scripts and one
  HUD block.
- **Cause:** the shared base landed first: the config shapes, asset-key tables, remotes and
  per-feature check files every branch needed.
- **Rule:** build the shared base before fanning out; give each agent named files it owns
  ([[Parallel Agents]]).
- **Example:** HarvestHex M4, 2026-11-26.

### The whole fan-out hit the usage limit at once
- **Symptom:** 8 worktree agents and the main chat stopped together, all mid-task, with
  uncommitted work.
- **Cause:** one 5-hour window shared by everything; no record of which branch held what.
- **Rule:** write the branch-to-feature map and an "in progress" note in the handoff before
  fanning out; after the reset, resume each agent with SendMessage, never restart it
  ([[Parallel Agents]]).
- **Example:** HarvestHex M4, 2026-11-26.

### Two agents picked the same hotkey
- **Symptom:** M opened both the Shop and the music toggle; a dialog's Buy (E) sat over a
  darkened buy button also on E, and one press fired both.
- **Cause:** parallel agents chose keys alone, and StudKit Pressables bind keys globally.
- **Rule:** reserve hotkeys in the shared base before fanning out (one table per screen); a dialog
  over a window takes its own key or mutes the window's ([[Parallel Agents]], [[UI and HUD Rules]]).
- **Example:** HarvestHex M4, 2026-11-26.

### Worktree agents started from a stale branch
- **Symptom:** 5 of 6 worktree agents started 12 commits behind; the paperwork agent wrote
  content-rating answers for a game without the spin wheel.
- **Cause:** `isolation: worktree` branches from the remote default branch, and the last wave was
  merged locally but never pushed.
- **Rule:** push master (or check `git status -sb` says not ahead) before spawning worktree
  agents; each agent first runs `git merge-base --is-ancestor <local master> HEAD`
  ([[Parallel Agents]]).
- **Example:** HarvestHex wave B, 2026-11-28. Again 2026-11-29: the base was committed but not
  pushed, and 1 of 4 forks (`subagent_type: fork`) started from origin's master; it caught up
  with a fast-forward merge once told. Push the base too, not only the last wave.
  HaulBrawl, 2026-12-02: all 3 fix agents started at the pushed base, 6 merges behind local main;
  each fast-forwarded or reset before editing, because the brief named the commit to start from.

### A headless orchestrator quit with agents running
- **Symptom:** a headless `claude -p` run exited while 5 subagents were still working; they
  stopped mid-work, uncommitted.
- **Cause:** the orchestrator ended its turn before every subagent had reported.
- **Rule:** never end a headless turn with subagents running (start it with
  `CLAUDE_CODE_PRINT_BG_WAIT_CEILING_MS=0` and wait for every notification); every brief says
  to commit a WIP checkpoint early and after each finished file ([[Parallel Agents]]).
- **Example:** HarvestHex wave B, 2026-11-28.

### Worktree isolation failed outside a git repo
- **Symptom:** `isolation: worktree` failed, and one worktree's metadata vanished.
- **Cause:** the session's working directory wasn't a git repo; an agent pruned or stashed.
- **Rule:** create worktrees by hand when needed; tell agents never to prune or stash
  ([[Parallel Agents]]).
- **Example:** DigPower, 2026-11-22.

### Worktrees broke on files the scaffold left untracked
- **Symptom:** every builder's worktree checked out with CRLF line endings, `lune run check`
  failed 8 checks before any change, and `lune run` couldn't resolve its scripts.
- **Cause:** the orchestrator committed the StudStart scaffold by naming paths, which left
  `.gitattributes` (LF everywhere) and `.lune/` untracked; a worktree only gets tracked files,
  and with `core.autocrlf=true` it checks out CRLF.
- **Rule:** after `lune run new`, commit the whole scaffold (`git add .` once, the scaffold has
  no secrets) and check that `.gitattributes` and `.lune/` are tracked before any worktree.
- **Example:** ScrapSpire M1, 2026-12-15.

### Scripted edits wrote CRLF files on Windows
- **Symptom:** after a merge fix, four checks failed that read source text with patterns; the
  files were right on GitHub.
- **Cause:** Python's text mode on Windows writes `\r\n`; git normalised the commit to LF, but
  the working copy kept CRLF, and checks that read the files saw it.
- **Rule:** in edit scripts, read and write bytes (`open(p, 'rb')` / `'wb'`) or pass
  `newline=''`; after a scripted edit, `git ls-files --eol | grep w/crlf` should list nothing.
- **Example:** ScrapSpire M1 merge, 2026-12-15.

### Two parallel builders wrote the same shared helper
- **Symptom:** two bot-brain builders each created `Bots/Guns/Util.luau` (add/add merge conflict)
  and each wrote the gun registry their own way; a third stored skip-list entries as `true` where
  the others stored times, and the merged bots threw "compare number < boolean" hundreds of
  times a match.
- **Cause:** the shared base named the registry line but not the helper module or the shape of
  shared state (the skip list).
- **Rule:** when several builders extend one system, the shared base also creates the helper
  module and states the shape of every shared table (types plus one check); builders only add to
  them. After merging, run the merged system in Studio, not only the checks.
- **Example:** HaulBrawl wave 1b, 2026-12-14 (fixed in 9570d1f).

### A merged builder's raycast found the other builder's roof
- **Symptom:** after the hub and cosmetics branches merged, both shop counters stood on the shop
  buildings' roofs, about 10 studs up, unreachable on foot; every check passed.
- **Cause:** the cosmetics builder placed its counters by a downward raycast at server start;
  the hub builder's buildings (merged later) put a roof over the spot.
- **Rule:** place things from layout data (a shared spot and floor height), never by raycasting
  into a world other builders are still changing; a check compares the placed height with the
  floor.
- **Example:** HaulBrawl, 2026-12-14 (found by the phones pass).

### A worktree agent landed in the wrong repo
- **Symptom:** a builder started with `isolation: worktree` got a worktree of the vault, not of
  the game; it cloned the game into its scratchpad and built there.
- **Cause:** the worktree is made from the repo of the session's working directory at spawn
  time, and a shell `cd` into the vault had moved it there.
- **Rule:** before spawning worktree agents, make the game folder the working directory (a
  plain `cd <game>` as its own step, then check it); name the repo path in the brief so an agent
  that lands elsewhere notices. If it happens, fetch the agent's branch from its clone at once:
  scratchpads are temporary.
- **Example:** HaulBrawl, 2026-12-14 (the Tether pass; merged from the scratchpad clone).

### A scripted merge fix dropped shared lines
- **Symptom:** after a "keep both sides" conflict fix, a block's `end` and a table's `}` were
  gone and two blocks were interleaved.
- **Cause:** an append-only resolution dropped the line both sides shared.
- **Rule:** run the compile check right after any append-only merge; rebuild a big conflicted test
  file as ours plus the branch's block taken whole ([[Parallel Agents]]).
- **Example:** HarvestHex M2, 2026-11-26.

### Near the usage limit
- **Symptom:** the owner was at 95% of the window with build work queued.
- **Cause:** building near the limit leaves agents cut off mid-change.
- **Rule:** near the limit, do only cheap planning and Markdown work (theorycrafting, specs);
  build after the reset ([[Parallel Agents]]).
- **Example:** HarvestHex planning, 2026-11-25.

## Git and files

### Committing with -a published a private file
- **Symptom:** the owner's private `docs/qa.md` was committed.
- **Cause:** `git commit -qam` stages every tracked change.
- **Rule:** never `git commit -a`; add files by name ([[Parallel Agents]]).
- **Example:** DigPower, 2026-11-23.

### Removing a worktree emptied the main Packages folder
- **Symptom:** after a round's merge, the rebuilt place had no UI at all (PlayerGui empty,
  `Infinite yield ... WaitForChild("React")`); the main checkout's `Packages/` was empty.
- **Cause:** builders linked `Packages/` into their worktrees as a directory junction instead of
  copying it. `git worktree remove` deletes a worktree's untracked files and followed the
  junction into the main checkout's folder.
- **Rule:** copy `Packages/` into a worktree or run `wally install` there; never junction or
  symlink it. Before `git worktree remove`, delete any link inside first (`cmd /c rmdir <link>`
  removes only the link). After removing worktrees, check `Packages/` before building
  ([[Parallel Agents]]).
- **Example:** BuildMarbleRun round 6, 2026-12-03.

## Studio and machines

### Using the owner's Studio
- **Symptom:** an agent started Play in the owner's open Studio and screenshotted their desktop.
- **Cause:** it drove whichever Studio was open and captured the whole screen.
- **Rule:** use your own Studio on your own build; capture only the game window ([[Studio MCP]]).
- **Example:** DigPower, 2026-11-23.

### Taking the owner's gate build for your own
- **Symptom:** a session worked in the owner's Gate B build, still open in Studio.
- **Cause:** its own Studio had been closed, so the one open instance looked like its own.
- **Rule:** open a separate copy for your Studio work and pick the instance by that file name;
  the owner's place files are theirs once a gate hands them over ([[Studio MCP]]).
- **Example:** HarvestHex, 2026-11-26.

### Too many Studios ran out of RAM
- **Symptom:** subagents each opened a Studio and the PC hit its RAM limit.
- **Cause:** each Studio takes about 2 GB, and nothing capped them.
- **Rule:** gate every Studio start on free RAM ([[Parallel Agents]], [[Studio MCP]]).
- **Example:** HarvestHex, 2026-11-27.

### Proving the agents run
- **Symptom:** the owner saw no activity and asked whether 3 worktrees meant 3 subagents.
- **Rule:** when asked, prove it with evidence: the process list, CPU and RAM, one worktree per
  subagent ([[Working with the Owner#Status and long runs]]).
- **Example:** HarvestHex, 2026-11-27.

## Working with the owner

### The owner read test bots as bot players
- **Symptom:** asked about "the kite bot survives", the owner thought of in-game bot players and
  answered a difficulty question about a test tool.
- **Rule:** call them "test bots (they only measure balance, never in the game)" and ask about
  the player's experience ("a no-upgrade run reaches 30:00 2 times in 7")
  ([[Working with the Owner]]).
- **Example:** HarvestHex Gate B, 2026-11-26.

### A reported bug the owner couldn't find
- **Symptom:** an agent reported a WASD bug the owner couldn't reproduce.
- **Rule:** verify an agent's bug claim before passing it on, and say what isn't verified
  ([[Working with the Owner]], [[AI Playtester]]).
- **Example:** DigPower, 2026-11-22.

### QA notes the owner couldn't read
- **Symptom:** "Titles show over other players' excavators" in the QA list meant nothing to the
  owner.
- **Rule:** write QA steps in plain words: what to do and what to see ([[Working with the Owner]]).
- **Example:** DigPower, 2026-11-23.

### Long runs and queued work with no status
- **Symptom:** the owner asked "are there subagents working on the other items?" and "running for
  1h 11m, is that normal?"
- **Rule:** keep a status board of queued and running agents, and say what a long run is doing
  and why (a build, a 30-min match sim) ([[Working with the Owner]]).
- **Example:** DigPower, 2026-11-22; HarvestHex, 2026-11-29.

### Answering from memory
- **Symptom:** a generic answer to a current-facts question.
- **Rule:** research current facts with tools before answering from training
  ([[Working with the Owner]]).
- **Example:** DigPower, 2026-11-26.

### Asking for paths already approved
- **Symptom:** the agent asked per sub-folder for access the owner had already granted.
- **Rule:** `Documents\roblox` and its sub-folders, and Studio MCP access, are pre-approved
  ([[Working with the Owner]]).
- **Example:** HarvestHex, 2026-11-27.

### A regression theorised instead of bisected
- **Symptom:** "rocks not respawning" after a change.
- **Rule:** roll back to the last good build in a worktree and bisect; reproduce on a fresh save
  before theorising ([[Testing]]).
- **Example:** DigPower, 2026-11-23.

### A brief stated a game rule from memory
- **Symptom:** the orchestrator's brief said a rebirth resets the shovel and bag; the game keeps
  them. The builder checked the code, built to it and flagged the error.
- **Rule:** take the game rules a brief states from the config or code (name the function), not
  from memory; builders treat a brief's game facts as claims to check ([[Parallel Agents]]).
- **Example:** DinoDig M3, 2026-12-02.

### A game took 55 owner prompts
- **Symptom:** BuildMarbleRun needed about 55 owner messages from pitch to ads; about 19 were
  process friction, not game taste: "whats taking prototype so long", "are you just waiting on
  me", "what is open cloud", "background task lasting 6 hours", "do the translations upload too".
- **Cause:** gates were treated as stops, the prototype had no time limit, the reference teardown
  never became plan rows, checks the agent could run (ground contact, icon vs model, arrows from
  the player's view) were left to the owner's eyes, and dashboard steps were handed to the owner.
- **Rule:** the 4-prompt game ([[Milestones and Gates#The 4-prompt game (the target)]]): keep
  building through gates, time-box the prototype ([[Design Process#Prototype cheaply]]), run
  [[Testing#Before every owner playtest]], ask for standing permissions at the pitch
  ([[Working with the Owner#Standing permissions]]).
- **Example:** BuildMarbleRun, 2026-12-02..12 ([[BuildMarbleRun]]).
