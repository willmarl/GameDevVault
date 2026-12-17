---
tags: [engineering, gotchas]
---
# Roblox gotchas

Traps in the engine, Studio, Lune and the file tools that cost us hours. Each row: what you see,
why, what to do. The stories behind them: [[Lessons Index]]. Studio and Studio MCP traps
(module cache, unfocused windows, reopen delays, Premium in Play, a stale Studio window, throttled
fps, simulated mouse) are canonical in [[Studio MCP]] "Gotchas" and "Studio hygiene".

## Engine: characters, models, physics
| You see | Why | Do |
|---|---|---|
| Writing an R15 root joint's `C0` errors or does nothing | the R15 root is an AnimationConstraint; its `C0` is read-only | rotate through its `Attachment0`; Motor6D as a fallback |
| A pose written in code (hands on a steering wheel, holding a tool) never shows on a live avatar, while Lune tests pass | live R15 avatars can have **no Motor6D at all**: every joint (shoulders, elbows, waist, neck, root) is a kinematic AnimationConstraint (Roblox's upgraded avatar joints); code that looks for `Motor6D` finds no rig and quietly skips | find each joint by name and accept a Motor6D **or** an AnimationConstraint; for the constraint C0 / C1 are `Attachment0.CFrame` / `Attachment1.CFrame` (Part0 = Attachment0's parent); writing `.Transform` in `RunService.PreSimulation` overrides the animation for both kinds. Build test rigs of both kinds. Seen in SpiritDrift's driver pose, 2026-12-02 |
| A model jumps to a tilted pose on `PivotTo` | `Model:PivotTo` moves the PrimaryPart's own (rotated) CFrame to the target | give a model with a rotated PrimaryPart an upright pivot first: `PrimaryPart.PivotOffset = rotation:Inverse()` |
| Floating per-character visuals after a reset from Roblox's menu | cleanup ran only on `Destroying`; the client often just removes the old character | each frame, drop visuals of any character that isn't a player's current one |
| A server `Humanoid:MoveTo` test walk goes nowhere | the client owns its character's physics | drive it from the client ([[Studio MCP]]) |
| A blank `HumanoidDescription` turns every body colour black | no body colours set | for a "default avatar" use the classic look (Pal Hair 63690008, Smile face, real body colours) |
| A moving platform slides out from under a standing player | tweening an anchored part's CFrame doesn't carry characters standing on it (research, not yet tested by us) | move platforms with constraints (PrismaticConstraint, AlignPosition) or velocity |
| `task.cancel(thread)` errors "cannot cancel thread" | the thread being cancelled is the one running: a `task.delay` callback that calls a function that cancels "the timer" cancels itself | compare with `coroutine.running()` first and skip the cancel when they match |
| Standing on a pad isn't detected | `Touched` misses players who stand still | poll character positions a few times a second |
| Roblox's turn-around makes front-facing weapons useless for kiting | Humanoid `AutoRotate` turns slowly | turn instantly: `AutoRotate` off, snap to the move direction ([[Camera and Controls]]) |
| An avatar in a ViewportFrame stands frozen in its A pose; its tracks report `Length 0` | `Players:CreateHumanoidModelFromDescription` (client or server) gives a rig with **no Motor6Ds or accessory welds** outside the Workspace, and a track loaded while the ViewportFrame is unparented never advances | build the 15 R15 Motor6Ds from the matching `*RigAttachment` pairs (C0/C1 = the two attachments' CFrames) and weld accessory handles to the body attachment of the same name; parent the ViewportFrame (with its WorldModel) **before** `Animator:LoadAnimation`. Seen in DigPower's minigames, 2026-11-30 |

## Engine: UI and input
| You see | Why | Do |
|---|---|---|
| A world board shows a scroll bar but never scrolls | wheel and touch input reach SurfaceGuis only in PlayerGui | build the face per client in PlayerGui with `Adornee` = the part ([[Leaderboards]]) |
| The first-person cursor is free though no menu is open | a `Modal = true` GuiButton inside a ScrollingFrame frees the cursor even while hidden; `MouseBehavior` still reads LockCenter | keep Modal buttons outside ScrollingFrames (a Close button in a non-scrolling header); bisect cursor bugs with real-play builds ([[Studio MCP]]) |
| The first-person cursor stays free after switching windows | a "free the cursor" key bound as a toggle on Left Alt: Alt+Tab presses it | free the cursor only while the key is held, and re-lock on `WindowFocused` / `WindowFocusReleased` |
| A UI value stays empty after a slow load | a hook read an attribute, and the first value landed between the first render and the listener | a React hook that reads an attribute and then listens reads it again right after connecting |
| Code that checks "is a window open?" never sees one; a hold or pause that depends on it lets go | react-roblox names a host instance after its React `key`, so a window rendered with `key = id` is named "garage", not "Window"; `FindFirstChild("Window")` is always nil | look for any visible child of the App frame other than its fixed ones (Hud, Toasts, Pops), or expose an `isOpen()` from the UI state; never find a React-rendered instance by a guessed name (SpiritDrift Garage pit stop, 2026-12-03) |
| A window's close X in the top-right does nothing; a button lower down works | Roblox's own PlayerList (the leaderboard) has an invisible frame under the topbar on the right that eats clicks, about GUI y 30-70 | keep click targets out of that band, or hide the PlayerList (`StarterGui:SetCoreGuiEnabled(PlayerList, false)`) while the window is open and restore it on close; Esc also opens Roblox's menu, so close on `GuiService.MenuOpened` too (ScrapSpire Terminal, 2026-12-16) |
| E does nothing at a machine and no prompt shows | a ProximityPrompt only shows when its point is inside the viewport; the free camera often sits behind or inside a big machine | put the prompt's point where the camera sees it (or move it between the player and the camera each frame), and turn off `RequiresLineOfSight` where the machine's own parts block it; `InputHoldBegin()` is ignored on a prompt that isn't shown (ScrapSpire, 2026-12-16) |
| Every Plastic part shows studs, though no script sets a texture | the StudStart base mapped Plastic to a "Studs" MaterialVariant in MaterialService (`project.base.json`) | for a gritty or serious game remove that override and map Plastic / SmoothPlastic to the game's own variants ([[UI and HUD Rules]]; ScrapSpire, 2026-12-16) |
| One key press fires two actions | the UI kit's pressables bind keys globally; two features picked the same key, or a dialog's key matched the button under it | reserve hotkeys per screen in the shared base before parallel work; a dialog over a window takes its own key or mutes the window's ([[UI and HUD Rules]]) |
| A panel's stroke looks missing | fractional offsets get truncated | measure against a reference screenshot ([[UI and HUD Rules]]) |
| A BillboardGui prompt never shows | a StudKit Provider inside it sizes its root to the viewport, so the board is cropped | draw world prompts in a ScreenGui, projected with `WorldToViewportPoint` each frame |
| A screen-space world prompt draws over an open window | it sits on its own ScreenGui above the core App | hide it while a core window is open |

## Engine: networking and data
| You see | Why | Do |
|---|---|---|
| Big UnreliableRemoteEvent messages vanish | about 900 bytes per message | chunk under the limit ([[Architecture]]) |
| Under Server Authority a client keeps a weld the server refused | a joint (`Enabled`, `Part1`) written in `BindToSimulation` on the client isn't rolled back when the server's value never changed; attributes are | every step, set the joint from a replicated attribute (`Enabled = attr ~= nil`); server-only refusals write an attribute the client reads, or it re-predicts every resim |
| No way to get a player's rank | OrderedDataStore has no "rank of key" call; pages hold 100 | read pages within the request budget and count ([[Leaderboards]]) |
| Teleport error **773** "restricted place" | the destination place isn't published (or not in this universe) | publish every place first ([[Multiplayer and Places]]) |
| Teleports "fail" in Studio | teleports, reserved servers and MemoryStore work only in a published game | test at the publish gate; return a reason in Studio |
| Match settings can be forged | TeleportData passes through the client | MemoryStore keyed by PrivateServerId; TeleportData as a checked fallback |
| Studio tests change live saves and boards | Studio Access to API Services writes to live DataStores; Studio test purchases are free but recorded | keep it off unless needed; a separate Studio store name ([[Data Saving]]) |
| A run isn't banked on shutdown | ProfileStore's own BindToClose ends sessions first | bind yours before requiring ProfileStore ([[Data Saving]]) |
| Funnel conversions look too good | Roblox auto-completes skipped funnel steps | log a step only right after the one before it ([[Analytics and Data]]) |
| AnalyticsService calls fail on the client | it is server-only | log from the server |
| Uploaded music doesn't play | the audio asset isn't granted to the experience | grant it to the universe ([[Sound and Music]]) |
| A table passed through a BindableEvent changes identity (a marker never moves, `==` fails) | BindableEvents deep-copy tables | pass shared state through a plain Lua signal (callbacks), not a BindableEvent (SpiritDrift `sdcore/server/SD`) |
| The game freezes 1-7 frames whenever HP, scrap or a cooldown changes | a React HUD hook re-renders on ANY player attribute change (`AttributeChanged` with no name check) or on every save push; ~20 ms of reconciling a whole HUD per change, and React's 15 ms time slice spreads it over frames | listen per attribute (`GetAttributeChangedSignal`), select save slices, `React.memo` the kit primitives, give 1 Hz countdowns their own component (SpiritDrift perf pass, 2026-12-01) |

## Phones
| You see | Why | Do |
|---|---|---|
| Meshes become balls or blocks on phones only | EditableMesh's per-client memory budget runs out | upload meshes as Model assets ([[Performance and Mobile]]) |
| A 1 s freeze on the first hit or pickup, never in Studio | the phone's driver loads a new texture, material or sound | warm up at spawn ([[Performance and Mobile]]) |
| A loading screen fast in Studio holds live players 10-15 s | live servers load slower | warm up behind play instead |

## Assets and Open Cloud
| You see | Why | Do |
|---|---|---|
| A glTF upload comes in rotated and dark | axis and colour-space differences | pre-rotate x,z -> -x,-z and write sRGB colours ([[3D Models and Meshes]]) |
| Universe PATCH ignores the name; an icon PATCH with JSON gives 404 | the name lives on the start place; icon updates need multipart | name via the start place; multipart with a dummy `unused` file part ([[Open Cloud Recipes]]) |
| Open Cloud answers 401 "Missing API Key" from a tool that worked before | the tool copied a helper module's `KEY` at import; the helper started reading its key lazily, so the copy was `""` | call the helper's key loader (`load_key()`); never copy a module's secret at import (DinoDig, 2026-12-03) |
| An uploaded image stays blank in an ImageLabel | you have a decal id, not its image id | resolve the image id ([[Open Cloud Recipes]]) |
| Publishing made a second game | "Publish" from a fresh file can create a new universe | Publish As -> the existing game ([[Publishing]]) |

## Lune, files and scripts
| You see | Why | Do |
|---|---|---|
| Lune fails on a file that looks fine | PowerShell 5.1 `Set-Content -Encoding utf8` writes a BOM | write files with the editor tools or Python, never `Set-Content` |
| Merge-resolving regexes match nothing | the files have CRLF line ends | match `\r?\n` ([[Parallel Agents]] "Merging") |
| A Python script wrote a real newline into a Luau string | `\n` in a Python string becomes a newline | raw strings, or write the script to a file first |
| An edit script lost its backslashes (`\n` matched nothing, `\r` broke a path) | sent through a Git Bash heredoc | write edit scripts with the Write tool, or anchor on text without backslashes; grep the result after any path edit |
| A Lune check on colours errors | Lune has no `Color3` | compare components (r, g, b) |
| A check passes alone but fails in the suite | the Loader's module cache is shared by every check | unload modules a check loaded under a stub ([[Testing]]) |
| Worktree agents start from old code | `isolation: worktree` branches from the remote default branch | push first ([[Parallel Agents]]) |

## HTML prototypes in the app's browser pane
| You see | Why | Do |
|---|---|---|
| No localStorage; the game keeps running between test scripts | the pane serves local files as `data:` URLs and keeps the `requestAnimationFrame` loop going | drive prototypes headlessly: expose `window.<Game>`, call `update(dt)` in a loop with a bot ([[Economy and Balance]]) |
| The prototype runs at about 1 fps | the pane throttles the page while it is hidden | check prototypes with `Tools/proto-check` in headless Chromium ([[Design Process#Browser check before Gate A]]) |
