---
tags: [personal, environment, owner]
---
# Environment (personal)

Copy this folder to `Personal/` (in the vault root), rename this file to `Environment.md` and
fill it in. `Personal/` is git-ignored by the vault, so your setup stays yours; keep it in its
own private repo if you want a backup. The shared pages say "see [[Environment]]" wherever a
machine, service or identity matters, and what you write here wins over the shared defaults.
Agents: if `Personal/` is missing, copy this template there and ask the owner to fill in the
blanks at the next gate.

## Who I am
- <Your background, e.g. "a backend dev, new to Roblox: explain with web analogies" or
  "experienced Luau dev: skip the basics".>

## Workspace
- Everything lives in `<path>`: `GameDevVault`, `StudKit`, `StudStart` and one folder per game,
  side by side. Work anywhere under it.
- Link the skills: `mklink /J %USERPROFILE%\.claude\skills\roblox-game <path>\GameDevVault\Skills\roblox-game`
  (same for `plan-roblox`).

## Machine
- <OS, cores, RAM.> The RAM gate (`Tools/studio-ram-gate.ps1`) reads total RAM itself.
- <Anything that doesn't work here, e.g. a tool that crashes.>

## Image and sound generation
- Icons: <your generator, or leave the default: StudKit `tools/thumbgen` icon prompts on an
  image API (a paid key), see [[Icons and Images]]>.
- Sound and music: <your generator, or leave the default: earshot's `make` catalogue>.
- Paid services and their credits are your money: list them here, agents confirm before
  spending.

## Git
- GitHub account `<name>`. Commit as `<name> <email or noreply>`.
- Push only to `<your account>`'s private repos.

## Claude usage
- <Your plan and how freely agents may fan out.>
