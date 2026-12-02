---
tags: [workflow, setup, claude]
---
# Studio Save Watchdog

**Problem:** subagents open Roblox Studio to test a build and then close it. Studio asks
"Save changes to X.rbxl?", nobody answers, and the instance sits there using about 2 GB of RAM.
After a few test runs that's 10 GB of stuck Studios.

**Fix:** [[#Install on a new PC|install]] `Tools/studio-save-watchdog.ps1` on every Windows PC
where agents run Studio. Every 2 seconds it looks for a Studio stuck on that prompt. If the prompt
has been open more than 10 seconds, it ends that one Studio process, which does the same as
clicking **Don't Save**. Studios not showing the prompt are left alone.

## Install on a new PC
After cloning the vault, run this once:
```powershell
powershell -ExecutionPolicy Bypass -File "<vault>\Tools\install-studio-save-watchdog.ps1"
```
It adds `Roblox Studio Save Watchdog.lnk` to the Startup folder, which runs the script hidden at
every login and points at the script inside the vault. It also starts the watchdog right away.
If the vault moves, run it again.

- Uninstall: the same command with `-Uninstall`.
- Log: `%LOCALAPPDATA%\RobloxStudioSaveWatchdog\watchdog.log` has one line per Studio it closed,
  with the place name and its RAM.
- Options (edit the shortcut's arguments): `-GraceSeconds 30` gives you longer to answer the
  prompt yourself, `-ExcludePattern 'MyGame'` never closes places whose name matches, and `-Once`
  does one check and exits.
- Only one copy runs at a time (named mutex), so launching it twice is harmless.

## Caveat
It applies to **your** Studio too. If you close Studio with unsaved work and leave the prompt for
10 seconds, it closes without saving. Answer within 10 seconds, raise `-GraceSeconds`, or add
your place to `-ExcludePattern`.

## How it works (if Studio changes)
- The prompt is a visible window titled `RobloxStudio`, owned by the main Studio window
  (`<file> - Roblox Studio`). Its one UI Automation child has an AutomationId containing
  `SavePlaceDialog`. Matching that ID is what stops the watchdog closing other Studio dialogs.
- Studio draws the Save / Don't Save / Cancel buttons in its engine (`QEngineWidget`), so UI
  Automation can't see or click them. That's why the watchdog kills the process, and why
  AutoHotkey button clicks wouldn't work reliably either.

## For agents
The watchdog is the safety net, not the plan: end your own Studio with `Stop-Process -Id <pid>`
when a test is done ([[Studio MCP#Studio hygiene]]).
