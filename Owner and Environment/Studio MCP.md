---
tags: [workflow, claude, studio]
---
# Studio MCP

Roblox Studio's built-in MCP server (registered with `claude mcp add`, Windows command from
create.roblox.com/docs/studio/mcp). In Studio: Assistant > Manage MCP Servers; MCP Permissions
needs the place saved to Roblox first. This page is also the canonical home of the Studio
hygiene rules for agents.

## Tools used most
- `list_roblox_studios`: several Studios can be open; every call names its `studio_id`. Pick
  your instance by its file name.
- `list_roblox_skills` / `get_roblox_skill`: Roblox's own current guides. Load the fitting one
  before any Roblox work.
- `execute_luau` (Edit / Server / Client datamodel): inspect state, run test setups, read
  DataStores (e.g. the feedback store).
- `start_stop_play`, `screen_capture`, `video_capture`, `user_keyboard_input`,
  `character_navigation`.
- `open_cloud_invoke`: Open Cloud calls with the owner's grant ([[Open Cloud Recipes]]).
- `http_get`: Roblox docs.

Dashboard-only forms (the content-rating questionnaire, game details) are filled by the agent in
the app's built-in browser, logged in there by the owner; the owner only checks and submits
([[Content Rating]]).

## Studio hygiene
- Code you run through `execute_luau` has its own `require` cache: it can't patch the running
  game's modules. Edit the source, rebuild, restart Studio.
- A Studio subagent writes its Studio's pid to a file right after launch and results to disk as
  it goes; the orchestrator kills that pid when the agent ends, finished or not.
- An upload through the MCP reads only from folders the owner approved for uploads (MCP
  settings); the Open Cloud key route needs no Studio and no approval ([[Open Cloud Recipes]]).
- **Your own Studio on your own copy.** Build your check copy into the session scratchpad (never
  the game's `build/` folder, which holds only the owner's place files:
  [[Working with the Owner#Files and folders]]) and open your own Studio on it.
- **Never start Play in, or change, the owner's Studio.** Their open place (or the files in
  `build/`, once handed over at a gate) is theirs. If only theirs is open, ask through the main
  chat. Never kill a Studio you didn't open.
- **Open Studio only with `Tools\studio-launch.ps1` and close it with `studio-close.ps1`** ([[Parallel Agents#Opening and closing Studio]]).
- **End your own Studio with `Stop-Process -Id <pid>`** when done testing. Closing it gracefully
  leaves a "Save changes?" prompt holding about 2 GB ([[Studio Save Watchdog]]).
- **Capture only the game window,** never the desktop.
- **Never use the owner's browser cookies or saved Roblox credentials.** Roblox account actions
  go through Open Cloud with the owner's MCP grants, or the built-in browser where the owner
  logged in.
- **A stale Studio shows the old build.** After a rebuild, reopen the new file (or tell the owner
  to) before judging "nothing changed".
- **Reopening a rebuilt `.rbxl` takes 2-4 minutes** before Studio MCP lists it: batch fixes per
  Studio restart and check several screens per Play before rebuilding.

## Gotchas
- Open Cloud asset uploads need the asset scopes granted (Assistant > MCP Permissions) **and** the
  file inside an approved folder. Grants are per place: a local `.rbxl` Studio may lack them, the
  live place's Studio has them.
- `execute_luau` gets its own module cache: `require` of a game module there returns an empty
  copy. Expose Studio-only dev actions through a BindableFunction (e.g. `ServerStorage.DevHook`);
  workspace attributes are shared, so clock skips work directly.
- `Humanoid:Move` does nothing in an unfocused window: use `MoveTo` in tests. A server-side
  `Humanoid:MoveTo` doesn't move a client-owned character: drive it from the client
  (`character_navigation`).
- Studio's simulated mouse can't reproduce cursor-lock bugs (results depend on window focus):
  bisect those with real-play builds.
- The camera follows script overrides: restore it after tests.
- In Play, `screen_capture` ignores its camera arguments. To frame a shot, set
  `workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable` and a `CFrame.lookAt` from a
  Client `execute_luau`, capture, then set `Custom` back (and show any ScreenGuis you hid).
- A minimized Studio, or one whose screen is off (the owner away), draws no frames:
  - `screen_capture` times out;
  - render-step code (`RenderStepped`, `BindToRenderStep`) never runs.
  Drive client logic that tests must exercise from `RunService.PreSimulation` or `Heartbeat`, and check results
  in numbers from a Client `execute_luau`. Say in the report that nobody has looked at it yet.
  > Example (GemMine, 2026-12-08): the tank controls moved to PreSimulation so a minimized test Studio drives.
- Studio Play uses your account: Premium shows up as x1.1 on popups. Use Test > Clients and
  Servers for clean numbers ([[Testing]]).
- Performance numbers from a background (throttled) Studio window are not valid: measure in a
  focused window.
