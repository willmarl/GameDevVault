---
tags: [engineering, testing, claude]
---
# AI playtester

An agent plays the build in Studio and reports what a player would see, instead of imagining play
from the code. Run it at every milestone ([[Milestones and Gates]]); the rest of the test stack is
in [[Testing]].

## Setup
- A **fresh subagent** that is told **not to read the source code**: it knows only the game's
  one-line pitch and what's on screen. Knowing the code makes it play like the developer.
- **Its own Studio on its own copy** of the build (built into the session scratchpad, never the
  owner's files in `build/`), after the RAM gate ([[Studio MCP]], [[Parallel Agents#Opening and closing Studio]]).
- Tools: `start_stop_play`, `character_navigation`, `user_keyboard_input`, `user_mouse_input`,
  `screen_capture` (about every 5-10 s, plus at every event), `video_capture` for anything that moves
  oddly. `execute_luau` only to read the clock and stats for timestamps, never to cheat.
- **Clicking UI:** `user_mouse_input` coordinates must come from the button's `AbsolutePosition` +
  half its `AbsoluteSize` (read with `execute_luau` on the Client). Screenshot pixels are off by the
  top-bar inset (about 58 px), so small buttons seem to "do nothing"; in the Device Simulator x is
  skewed as well. Report "did nothing" only after an `instance_path` click also fails. Give every card and menu action
  a hotkey as well, so the agent (and a keyboard player) can reach it another way.
- **Phone pass:** the Device Simulator (Roblox skill `rbx-device-simulator-lua`) at phone sizes.
- In test scripts, pick pending choices (level-up cards) first; a paused run moves nothing.

## Two passes
1. **New player:** a fresh save. It does only what the screen invites (guides, the brightest button,
   prompts). It notes every moment it doesn't know what to do.
2. **Returning player:** a mid-game save (set up with dev actions before Play). It checks the later
   systems: upgrades, prestige, the store, the meta.

## The report (what to ask for)
- A timeline: `m:ss what I did / saw / felt`.
- **Measures:** time to first reward, first upgrade, first choice (card, pet), the longest gap with no
  reward or new thing, deaths and their causes.
- **Confusion points:** "didn't know X existed", "button did nothing", "couldn't read Y".
- **Bugs:** stuck enemies, clipping, overlaps, errors in the output (`get_console_output`).
- **Top 5 issues**, ranked, each with a screenshot.
- **What it could not verify** (published-only features, real touch, frame rate in a throttled window).

Treat "button did nothing" as unverified until reproduced through the instance path or a hotkey
([[Testing]] "Standing test rules"; the click-offset case is in [[Lessons Index]]).

## What it's good and bad at
Good: dead time, confusing steps, UI overlaps and unreadable text, stuck AI, errors, phone layout.
Bad: whether it looks right (a separate look review against a rubric catches that:
[[Milestones and Gates#Look review (before Gate B and before "done")]]), and whether it's *boring* or *fun*. That stays the owner's call at the core-loop gate: with the
playtester run first, the owner's play is about taste, not bug-hunting.
