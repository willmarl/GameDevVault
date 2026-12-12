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

## The baseline (owner messages per game)
| Game | Owner messages | Of which: setup / yes / taste / status questions | Notes |
|---|---|---|---|
| DinoDig (2026-12-02/03) | 26 | 5 / 7 / 4 / 6 | The lowest. One pitch, then M1-M5 built alone overnight (no gates); the owner's one playtest (9 look notes) drove 4 more milestones |
| BuildMarbleRun (2026-12-02..12) | about 55 (20 on one PC, 35 on the next) | about 19 process friction / 10 yes / 26 game notes | 21 of the game notes were already vault rules by launch. The friction: a slow prototype, idle waits on playtests, unexplained names, leftover tasks, owner steps the agent could do. Rules: [[Milestones and Gates#The 4-prompt game (the target)]] |
| SpiritDrift (2026-12-02/03 launch) | 46 | about 18 "yes" (push, send, fix), about 10 taste or bug lists | Trailer retakes and per-push asks were the big costs; both now have rules |

What made DinoDig cheap: a one-line pitch into the skill pipeline; the agent decided alone and
logged it; self-testing every milestone (checks, bots, AI playtests, the Studio smoke runner);
parallel builders on StudStart's preset; the Open Cloud key early; every human step batched into
one list; dashboard work done by the agent in the browser; pricing and the name delegated.
What still cost prompts: the setup (5 messages), status questions (6: now answered in every
report), look and layout taste (now a look review), and per-step yeses (now standing policies).

## The forecast (2026-12-03)
- **Next game, with today's rules:** about 8-12 owner messages (the pitch, one setup message, the
  hook check, a playtest list or two, go live, the ad amount).
- **Once preflight, agent-recorded trailers and the look review are proven:** about 4-5 touches:
  the pitch, a 2-minute "does this hook grab you?", one setup sitting, one playtest list, go live
  with the ad amount.
- **Not zero, on purpose:** Roblox has no API to create a game; going public and spending money
  stay the owner's; and fun is the owner's call (two of four recent games were scrapped for
  reasons only the owner caught). Cutting the hook check or the playtest saves one message and
  can cost hours on a game that gets scrapped.

## Code that makes the next game cheaper
- `lune run preflight`: one check of the one-time setup (the Open Cloud key and its scopes, the
  Studio MCP reachable, the repo remote, the browser signed in to Creator Hub, the group role),
  so the owner's setup is one sitting with a list, not five messages.
- The trailer director and assembler as a StudStart feature (today: port SpiritDrift's).
- ~~The `Loc` module, the loc check and the CSV export in StudStart~~: done 2026-12-03, in the
  template's core (every game), with the catalog's features keyed ([[Localization]]).
- `lune run doctor` checks for conflict markers, control characters, private IPs and places
  missing shared bootstraps ([[Multiplayer and Places#Every place runs the shared code]]).
