---
tags: [owner, process, automation]
---
# Zero HITL Roadmap

The owner's long-term goal: one prompt, no human in the loop, a whole Roblox game. The gates
([[Milestones and Gates]]) stay until the owner says otherwise (DinoDig's no-gates experiment
ended on 2026-12-03); this page lists every step a human still does, and how an agent or a tool
removes it. Update it after every game.

| Human step today | Why a human | How to remove or shrink it | Status |
|---|---|---|---|
| Set or confirm prices | It never needed one | The agent sets every price ([[Monetization and Pricing]]) | Done (2026-12-03) |
| Record trailer shots, then retakes | The old recipe | The agent drives each shot and records the Studio window ([[Trailer#Who records, and keeping takes good]]); deterministic shots (pinned seeds, `steadyMax`, lead-in) so one take is enough | Recipe exists; make it the default |
| Studio MCP permission grants, reopening the place | Uploads went through Studio | The Open Cloud user key at the first gate ([[Open Cloud Recipes]]) | Do at every new game |
| "Yes, push" each time | A per-push ask | Standing policy: push freely to private repos once checks pass ([[Owner Preferences#Git]]) | Done (2026-12-03) |
| Create the game once (publish, add places) | No API makes a universe | Batch it with the key and the group setup into one sitting | Stays (one sitting) |
| Store on sale + make public | Public and money | One "go live" yes at Gate D | Stays (one yes) |
| Ad spend | Real money | The exact amount once; the agent runs and reads it ([[Ads]]) | Stays (one amount) |
| Content rating Send | Binding answers | The answer sheet makes it a review, not a task ([[Content Rating]]) | Stays (one yes) |
| Playtest for fun (gates A, B) | Taste | The AI playtester finds bugs first ([[AI Playtester]]), so the owner only judges fun | Stays |
| Phone and multiplayer tests | A real phone, two accounts | Device Simulator and multi-client Studio tests by the agent; the owner's phone run becomes a check | Partly |
| Write access to a shared repo (StudKit) | GitHub permissions | The owner's account is a collaborator; accept the invite before the first push (a push before that gets 403) | Done (2026-12-03) |

## Code that makes the next game cheaper
- The trailer director and assembler as a StudStart feature (today: port SpiritDrift's).
- ~~The `Loc` module, the loc check and the CSV export in StudStart~~: done 2026-12-03, in the
  template's core (every game), with the catalog's features keyed ([[Localization]]).
- `lune run doctor` checks for conflict markers, control characters, private IPs and places
  missing shared bootstraps ([[Multiplayer and Places#Every place runs the shared code]]).
