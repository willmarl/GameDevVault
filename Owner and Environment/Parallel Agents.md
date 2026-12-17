---
tags: [workflow, claude, agents]
---
# Parallel Agents: swarm builds

The canonical page for how agents build a game: the main chat plans and merges, and a swarm of
subagents builds the pieces at the same time, each in its own git worktree, each with its own
Studio on its own build. The `roblox-game` skill follows this page.

## The hard rule: swarm, no cap
The owner made this a hard rule. It overrides any default to avoid spawning agents.

**Swarm (owner, 2026-12-16):** "i dont want slow build, id rather have swarm to get build faster".
The same work costs about the same tokens split ten ways or done in one line, so there is no roster
cap, no "go easy on usage" and no waves held back to save the window. Speed is the goal.
- **Building:** split the milestone as finely as its files allow and start one subagent per
  independent piece, all together in one message, however many that is. Build alone only the
  shared base they all need, and the merge.
- **The only limits:** no two agents edit the same file at once (name the files each owns), and
  Studios open only under the RAM gate ([[#Opening and closing Studio]]). Agents that don't need
  Studio (code, Lune checks, docs, research) are not limited by it.
- **Checks and assets run in parallel too:** the drift check, the AI playtest, pacing runs,
  icon and sound generation, research and doc work each get their own agent, alongside the build
  wherever they don't depend on it.
- **Before every build step, ask "what here can run at the same time?"** A milestone with 2+
  independent features is always fanned out. A whole milestone built one feature after another
  in one session breaks this rule.
- **Small jobs too:** even a one-feature job starts the builder, the checks writer, a reviewer
  (StudKit and phone rules) and an audit agent together; the session that got the job
  orchestrates and merges.
- **Every handoff says so:** a brief sent to another session or machine says "be the
  orchestrator, not the builder; start the parallel subagents in ONE message". A receiving
  session runs on Opus at high effort.
- Delegate builds so the main chat stays free to talk with the owner.

> Example (HarvestHex): a milestone built one feature after another with only 3 helper agents
> made the owner set this rule; parallel builds later saved about 6 hours on another game.

> Example (2026-12-16): a milestone split into 5 builders and a checks writer, and the old cap
> (1-3 builders, "don't pad the roster") would have run it in two waves. The owner removed the
> cap: the swarm starts all of them together.

## HARD RULE: never fork, brief fresh agents
Owner rule, 2026-12-16. Never start a subagent with `subagent_type: "fork"`. A fork copies the
whole parent chat, so it starts at ~290k tokens and re-reads all of it on every step: in the
week of 2026-12-09 forks were 42% of all usage (84 forks, ~116 steps each). Usage is driven by
context size x number of steps, not by the code written.
- The orchestrator reads the shared context once, then writes a short **brief file** in the
  repo (goal, the files the part owns, the spec lines that matter, how to check it, done =).
- Builders are fresh `general-purpose` agents (`isolation: "worktree"`, Opus) whose prompt
  says "read <brief file> first, then only the files it names". Starting cold at ~60k beats
  starting at ~290k.
- Keep each agent's job small enough to finish well before its context gets big; split a big
  part into two agents rather than one long one (this is also what makes the swarm fast).
- The owner keeps the 1M context window for the main chat (quality drops at 400k).

> Example: 6 cold subagents plus a resumed big transcript once used 15% of a 5-hour window in
> 3 minutes ([[Agent and Workflow Lessons]]); the fix is a brief file, not a fork.

## The roster and models
The owner left model choice to the agents. Rule of thumb: an agent that writes or merges code
gets Opus; one that reads, measures or lists gets Sonnet (`model: "sonnet"`). A read-only task
that needs deep reasoning (a tricky bug hunt) can still get Opus.

| Role | Worktree | Model | Count |
|---|---|---|---|
| Orchestrator: plans, merges, fixes the merge, runs checks, pushes | main checkout | Opus, high effort | 1 |
| Builder: one per independent part, with named files it owns | yes | Opus | one per piece, no cap |
| Checks writer: Lune tests and source checks; thinks up edge cases and proves each check fails on the old code | yes | Opus | 1 or more (one per area when the checks split) |
| Reviewer (read-only): StudKit STYLE/MENUS rules, phone fit, sizes; reports numbers to the orchestrator | no | Sonnet | as many as there are areas to review |
| Balance reviewer (read-only): pacing runs at fresh, mid and high meta, checks targets | no | Sonnet | one per profile or meta level if it speeds the run |
| Audit (read-only): regressions in shared files, idea lists, log reading | no | Sonnet | as needed |

- **Split for speed:** the more independent pieces, the sooner the milestone lands. A wave holds
  everything that doesn't wait on something else; only real dependencies make a second wave.
- **Tiny fixes stay local:** a one-file fix that needs Studio to judge (a colour, an asset id)
  is faster done directly than sent as a job.

## The recipe
1. **Push master first.** `isolation: "worktree"` branches from the remote default branch, so an
   unpushed local merge is invisible to new agents. Check `git status -sb` is not ahead, and have
   each agent run `git merge-base --is-ancestor <local master> HEAD` before starting.
2. **Build and commit the shared base** (below).
3. **Write the branch-to-feature map** and an "in progress" note in `docs/handoff.md`, so a
   usage-limit stop can be resumed.
4. **Start one agent per independent feature,** all in one message. Two agents never edit the
   same files at the same time: name the files each builder owns.
5. Each agent builds its own check copy into the session scratchpad (never the game's `build/`
   folder, [[Working with the Owner#Files and folders]]), opens its **own** Studio on it with
   `studio-launch.ps1`, tests there, never touches the owner's Studio ([[Studio MCP]]).
6. The main chat merges, reruns all checks, rebuilds the owner's place files and pushes.

If `isolation: "worktree"` fails (the cwd isn't a git repo), make the worktree by hand:
`git worktree add -b <branch> .claude/worktrees/<name> master`. Copy `Packages/` (the
gitignored Wally output) into each worktree, or run `wally install` there. Never junction or symlink
it: `git worktree remove` follows the link and empties the main checkout's copy.

## What every agent brief says
- The task, the repo and files it owns, and what done looks like.
- The owner's decisions the job must honour, quoted, and the vault pages and StudKit docs to
  read first.
- Never `git commit -a`; add files by name. Never prune, clean or stash worktrees.
- Commit a WIP checkpoint early and after each finished file.
- Run `lune run tools/check` until it passes with 0 failures, and `rojo build` each project.
- Open Studio only with `Tools\studio-launch.ps1` and close it with `Tools\studio-close.ps1 -Owner
  <you>` ([[#Opening and closing Studio]]) the moment you aren't looking at it: while you edit code
  between rounds, before notes and commits, and when done; never leave it sitting in Play. The
  orchestrator runs `studio-close.ps1 -Place agent-<id>` on every builder that reports, and
  `-List` at each merge.
- Questions come back to the orchestrator, never to the owner ([[Working with the Owner]]).
- The report: the commit hash, the files changed, the check counts, what a Studio check should
  look at (with the dev commands that set up each state), **what is not verified**, and anything
  uncertain with a recommendation.

## The shared base that keeps branches merge-clean
- **Per-feature check files:** `tools/check.luau` runs every `tools/checks/*.luau` (each returns
  `function(ctx)`), so no agent edits the shared check file.
- **Asset-key tables in the base** (`Config/Images`, `Sounds`, `Meshes`, ids 0) plus a loader
  with a graybox fallback: art, sound and icon agents fill files and ledgers, never the same
  table.
- **Per-feature notes:** each agent writes `docs/<milestone>/<feature>.md` (decisions, upload
  list); the main chat assembles the handoff from them.
- **Reserve shared names in the base brief:** hotkeys (one table per screen) and player
  attributes. A dialog over a window takes its own key or mutes the window's.

> Example (HarvestHex): 8 branches built on this base merged with conflicts only in the two
> `Main.client` / `Main.server` files and one HUD block. Before hotkeys were reserved, two
> agents both picked M (Shop and music).

## Merging
- Conflicts cluster in shared lists: the check runner, `Remotes`, `Main.server` / `Main.client`,
  the HUD, `docs/plan.md`. Usually "keep both".
- Scripted conflict fixes must match `\r?\n` (CRLF).
- A scripted "keep both sides" fix can drop the line both sides shared (a block's `end`, a
  table's `}`) and interleave blocks: run the compile check right after an append-only merge.
  For a big conflicted test file, rebuild it as ours plus the branch's block taken whole.
- After a merge, rerun every check: checks from one branch often pin numbers the other changed.

## Regressions
When something that worked breaks, don't theorise: roll back to the last good build in a new
worktree and bisect the merges. Real-play builds bisect faster than reading code for bugs Studio
can't reproduce (input and cursor locks).

## Opening and closing Studio
The owner uses the PC while agents work, often playing games. A Studio an agent opens must never
take the foreground, freeze their game or stay open after use. Every Studio launch, yours or a
subagent's, goes through the vault's launcher (it includes the RAM gate):

```
powershell -NoProfile -ExecutionPolicy Bypass -File <vault>\Tools\studio-launch.ps1 -Place build\<you>.rbxl -Owner <you>
powershell -NoProfile -ExecutionPolicy Bypass -File <vault>\Tools\studio-close.ps1 -Owner <you>
```
- **Room:** no fixed count (the owner, 2026-12-08: "open as many as you can staying within ram limits"; `-Max N` still caps it when the owner is busy on other games): RAM in use + 4.5 GB per new Studio (plus what
  Studios opened in the last 3 minutes will still grow to) under total RAM - 1 GB. It waits up to
  15 minutes; exit 1 = no room: finish with Lune checks, or close yours and retry.
- **One per owner:** launching again closes that owner's previous Studio.
- **Quiet:** Studio starts minimized, not activated, at below-normal CPU priority. A minimized
  Studio draws no 3D: restore it behind the owner's windows before any 3D screenshot
  ([[Studio and Tooling Lessons#A white world in every screenshot]]).
- **The focus guard** (`studio-focus-guard.ps1`, started by the launcher, logs to
  `%LOCALAPPDATA%\StudioAgents\guard.log`): Studio takes the foreground on load and on Play even
  with Windows' focus lock at its maximum. The guard checks every 50 ms and hands focus straight
  back to the window the owner was using, putting Studio behind it where it keeps rendering
  (screen_capture and Play still work). Switching to an agent Studio with Alt+Tab or a click is
  left alone. It exits 10 minutes after the last agent Studio closes; a `guard.off` file stops it.
- **Closing:** `studio-close.ps1` only ever closes agent Studios (recorded by the launcher, or
  opened on a .rbxl inside `.claude\worktrees\`), never the owner's. `-List` shows every Studio;
  `-AllAgents` closes all of them; `-FromHook` reads a SubagentStop hook's JSON and closes that
  subagent's worktree Studios.
- Subagents that don't open Studio (code, Lune checks, docs) need none of this.

`Tools\studio-ram-gate.ps1` stays for a plain RAM check (now 4.5 GB per Studio).


## When the usage window runs out
- **No throttling to save usage:** the swarm rule above wins over any "fan out less" advice.
- **The 5-hour window can run out mid-task.** Keep `docs/handoff.md` and the worktree branches
  current so the next session resumes at once.
- **Near the limit (about 95%)**, do only cheap work: planning, theorycrafting, markdown. Build
  after the reset.
- **After a reset, continue where you left off** without re-asking. Resume each stopped agent
  with `SendMessage` (it continues from its transcript) instead of starting a new one.
- **Never resume a big transcript** (over about 1 MB, an orchestrator's `.jsonl`): its cache has
  expired, so every turn resends it at full price. Brief a fresh orchestrator instead: what's
  merged (commits), the dirty worktrees to salvage, what's left.
- **Headless orchestrators** (`claude -p`) must never end their turn while subagents run; start
  them with `CLAUDE_CODE_PRINT_BG_WAIT_CEILING_MS=0`.

## One writer per repo
Only one orchestrator writes to a repo at a time. Queue the next job to
start when the first ends cleanly. If the owner gives another chat the same job directly, cancel
your own run.

## Git rules
- Commit freely on the game's branches without asking; add files by name, **never
  `git commit -a`** (the owner keeps private uncommitted notes in repos).
- Push only to the owner's private repos. No secrets in repos.
- Commit as the owner's git identity, from their [[Environment]]; on a machine with two `gh`
  accounts, `gh auth switch` to theirs first.
- Commit the vault after editing it. Its GitHub repo is **public**: ask the owner before every
  vault push, and never push an unreleased game's plan, prices or ids there.

## What subagents are good at
Teardowns of reference screenshots (one agent per folder of images), visual polish passes with
screenshots, test-heavy services, the trailer director, the audio and icon pipelines, balance
runs, audits.
