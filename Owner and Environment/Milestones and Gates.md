---
tags: [workflow, claude]
---
# Milestones and Gates

How a whole game gets built from a few prompts without errors compounding: the agent keeps going
through the milestones **without asking**, and stops only at four gates where the owner is truly
needed. The `roblox-game` skill runs this ([[Start a New Game]]).

The goal is a few-shot game: the owner playtests, publishes, records and approves; agents do
everything else, as if the owner's QA at each gate were the only QA needed.

## Why errors compound, and what stops it
A wrong guess early (a projectile system that feels bad, a camera that's wrong for phones) gets
built on, and costs more each milestone it survives. Four things catch it without the owner:
1. **The HTML prototype proves the loop.** The fun is proven there first. The Roblox build ports
   its formulas into shared pure modules, and the Lune bot must reproduce the prototype's sim
   results (a parity check). If they match, the port didn't drift. The prototype is the spec for
   the loop and its formulas only: its camera, look and placeholder numbers are not binding
   (take them with a grain of salt).
2. **Unsure decisions go in config, not structure.** A wrong guess then costs a number change.
3. **Riskiest first.** The full core loop (the run, the match, the main verb) before the hub,
   meta and store.
4. **Automated play at every milestone:** the test bots ([[Economy and Balance]]) and the
   [[AI Playtester]], then a drift check (below).

## The plan sets the shape
- State the **milestone count up front** and keep milestones small.
- Mark every feature **MVP or post-MVP** (the [[Genre Feature Checklist]]), and keep that list in
  the handoff so the owner can re-read "what's left for MVP" at any time.

> Example (HarvestHex): the owner asked "how many milestones?" and "what is left for MVP vs
> post-MVP" mid-build, because neither was written down.

## The gates (the only stops)
| Gate | When | What the owner does |
|---|---|---|
| A: Prototype | After the HTML prototype and its headless sim | Plays 2-3 runs: is the loop fun? Feel notes |
| B: Core loop | The core loop is complete in Roblox and the AI playtest is clean | Plays ~15 min: taste only, the bugs are already found |
| C: Publish | When something only works published (teleports to reserved servers, phone checks, real purchases on the alt) | Publishes; grants MCP permissions; plays on the phone |
| D: Launch | Before naming, the game page, money or ads | Picks the name (or leaves it to the agent), says yes to going live (store on sale, game public), confirms the exact amount of any spend. Never asked about prices: the agent sets them ([[Monetization and Pricing]]) |

**Gates don't stop the build.** A gate is the owner's turn to play, not a pause: while the owner
plays a gate build, agents keep building the next milestones (and the scaffold starts right
after the plan, before Gate A). The owner's notes arrive as one batch and are folded into the
running work. Every report says either "nothing needed from you, next I'm doing X" or the exact
owner list; never end a turn waiting on a playtest while buildable work is left.
> Example (BuildMarbleRun, 2026-12-03): "cant you build more of game like build the other
> milestones while i nit pick", then "so are you just waiting on me to play that? cant continue
> otherwise?"

Between gates the agent doesn't ask "should I continue?". It decides with the vault's rules and
writes the decision in the handoff note. Questions that can wait are collected for the next gate,
and asked together, with exact steps, in the main chat ([[Working with the Owner]]).

## The 4-prompt game (the target)
The owner's goal is a whole game in about 4 prompts. Each prompt below is one owner message; the
agent's answers to it end with the next one's list.
1. **The pitch.** One message: the idea, a reference video or screenshots, and the standing
   permissions ([[Working with the Owner#Standing permissions]]). The agent plans (the reference
   teardown is part of the plan, [[Design Process#References]]), time-boxes the prototype, starts
   the scaffold, and builds through the core loop. Gate A is the owner opening the prototype
   if they want to; the build doesn't wait for it.
2. **The playtest batch.** The owner plays the Gate B build from a short plain-words list and
   sends every note at once. Before that build reaches the owner, the agent has run every check
   in [[Testing#Before every owner playtest]], so the notes are taste, not bugs.
3. **The phone and alt check.** The agent publishes to the private game (with the owner's yes,
   or a standing one), the owner plays on a phone and buys the cheapest item on the alt, and
   answers "ok" or a list.
4. **Go live.** One yes covers the store going on sale, the game going public (the owner flips
   Privacy, or the agent does it with the yes) and the exact ad amount. The agent then launches
   the ad and reports back when the results are in.

Everything the agent can do in the built-in browser or over Open Cloud (content rating,
localization, genre, page art, store items, ads) is the agent's, never on the owner's list.
Each extra owner message costs time: count them per game in the case study
([[Zero HITL Roadmap#The baseline (owner messages per game)]]).

## The owner's steps
List these up front in the plan and keep the remaining ones visible while agents build.
- Judge fun at Gates A and B; playtest on a phone and with an alt account.
- Create the game once (no API creates a universe or adds a place) and publish each place from
  Studio; turn on Studio API access when needed ([[Publishing]]).
- Grant the Studio MCP permissions ([[Studio MCP]]).
- Record the trailer shots (one Dev panel button each, with OBS) ([[Trailer]]).
- Make real purchases on the alt.
- Pick the final name, approve spending, make the game public.

Everything else is agents: store items, uploads and the game page go through Open Cloud
([[Open Cloud Recipes]]). Batch every code change before asking the owner to publish, so they
publish once per round. Before going public, answer "what's left?" from the
[[Launch Checklist]].

## The loop for each milestone
1. Build: the shared base, then subagents in worktrees for independent features
   ([[Parallel Agents]]).
2. `lune run tools/check`, the scripted pacing bot, the naive bot and the prototype parity check.
3. [[AI Playtester]]: a fresh subagent plays it and reports.
4. Fix what they found; repeat 2-3 until clean.
5. **Drift check** (below).
6. **Look review** (from the core-loop milestone on): a fresh subagent reviews screenshots of the
   whole map and every window against the rubric below, and the build chat fixes what it finds.
7. Write `docs/handoff.md`, ending with the **unverified assumptions** list (below), commit,
   start the next milestone.

## Look review (before Gate B and before "done")
The AI playtester finds bugs, not ugliness: in DinoDig five AI playtests found only bugs, and the
owner's first playtest was nine look and layout notes that took four milestones (two stands with
one model, z-fighting, an empty world, an AFK area off theme, a poor layout, primitive models,
look-alike menu colours, no first-minute help, a cramped shop). Review captures (top-down map,
the spawn view, each area, each window) against:
- every stand, station and NPC has its own model; no two read the same;
- no empty horizon or bare ground in any camera view from where players stand;
- travel time from spawn to the farthest plot or area, and nothing far that is visited often;
- no z-fighting or overlapping parts; props fit the theme (and copied code is reskinned to it);
- the first minute tells a new player what to do, by doing ([[Onboarding and First Minute]]);
- menus and nav buttons have distinct colours; windows have room ([[UI and HUD Rules]]).

## The unverified list
Every handoff and every "done" report ends with what no one has checked, in plain words: fun, a
real phone, real purchases, the sound mix, the art in game, multiplayer. Rating answers that rest
on an unchecked thing (sounds nobody heard: "scary: No") are listed too. DinoDig's
`docs/experiment.md` is the template.

## Drift check
A fresh-context reviewer subagent (it hasn't seen the build chat) compares the build against:
- the plan and the HTML prototype (numbers, mechanics that went missing);
- [[Owner Preferences]] and every standing rule it links (UI, icons, camera, numbers,
  leaderboards, content rating), the game's genre page, [[UI and HUD Rules]], the
  [[Lessons Index]], StudKit `SKILL.md`.

It returns a list (file, rule, fix). The build chat fixes it before the handoff.

## The handoff note (`docs/handoff.md`)
Long runs get summarised and early details blur, so each milestone ends with a short note that
the next milestone (or a fresh session) starts from:
- what's done and how to test it;
- decisions made without the owner, and why;
- the MVP / post-MVP list and what's left;
- questions for the next gate;
- the next milestone's first steps;
- while agents run: the branch-to-feature map and what's in progress.

A fresh session per milestone, started from the handoff note, holds up better than one marathon
chat.
