---
tags: [moc, glossary]
---
# Glossary

Roblox, business and tooling terms used across this wiki, plus a table that maps Roblox pieces to
the web stack they resemble.

## Roblox for web developers
| Roblox | Web equivalent |
|---|---|
| Luau (`--!strict`) | TypeScript: gradual types, same language on client and server |
| Rojo (`rojo serve` + Studio plugin) | a Vite dev server: files on disk sync into Studio |
| `rojo build` | a production build: writes a `.rbxl` place file |
| Rokit (`rokit.toml`) | volta / `.tool-versions`: pins rojo, lune, wally |
| Wally (`wally.toml`) | pnpm (we use it only for React-lua) |
| Lune | Node: runs Luau outside Roblox, for checks and scripts |
| `lune run tools/check` | `pnpm test` |
| `ServerScriptService` / `StarterPlayerScripts` / `ReplicatedStorage` | backend / frontend / a shared package |
| `ServerStorage` | server-only files the browser never sees |
| RemoteFunction / RemoteEvent / UnreliableRemoteEvent | RPC / a websocket message / UDP |
| Attributes on instances | a server-pushed reactive store |
| ProfileStore | an ORM with a session lock (a lease) and autosave |
| DataStore / OrderedDataStore | a key-value DB / a sorted index |
| MemoryStore / MessagingService | Redis with a TTL / Redis pub-sub |
| ProcessReceipt | a Stripe webhook: idempotent per PurchaseId |
| Game pass / developer product | a one-time lifetime purchase / a consumable |
| ReserveServer + TeleportAsync | create a private room and redirect users to it |
| Universe with several places | one product with several apps on one database |
| Studio Access to API Services | pointing your local dev server at the production database |
| Secrets Store | environment secrets on the server |
| AnalyticsService | PostHog / Segment `track()` |
| A dev hook (BindableFunction in ServerStorage) | an admin route mounted only on localhost |
| StudKit blocks (`lune run add <block>`) | shadcn components added by one command |

## Roblox platform
- **Experience / game / universe:** one store page with its places, passes, products, DataStores and
  analytics.
- **Place:** one map plus scripts inside a universe. **Start place:** where players land.
- **Server:** one running copy of a place. **Reserved server:** a private copy made from code for a
  match. **Private server:** one a player pays for (VIP server).
- **Server size:** the most players per server, set per place.
- **Creator Dashboard:** the web console for a game (settings, analytics, monetization, ads).
- **Open Cloud:** Roblox's web API (assets, places, passes, products, analytics) used with an API key
  or OAuth scopes ([[Open Cloud Recipes]]).
- **Studio:** the editor. **Studio MCP:** its MCP server for agents ([[Studio MCP]]).
- **Device Simulator:** Studio's phone and tablet emulator. **MicroProfiler:** the frame profiler.
- **Robux (R$):** the currency players buy. **DevEx:** cashing Robux out to real money.
- **Premium:** Roblox's subscription; **Premium Payouts** pay creators for Premium members' play time.
- **PolicyService:** per-player rules by region and age (e.g. `ArePaidRandomItemsRestricted`).
- **Paid random items:** anything bought with Robux whose contents are chance-based (loot boxes,
  paid spins): restricted in some regions and affects the content rating.
- **Content rating / maturity label:** Minimal, Mild, Moderate, Restricted, set by the maturity
  questionnaire ([[Content Rating]]).
- **Experience Guidelines / Community Standards:** Roblox's content rules ([[Policy and Safety]]).
- **Group / community:** a Roblox group that can own games and receive payouts.
- **Ads Manager:** Roblox's ad platform; sponsored experiences, cost per play ([[Ads]]).

## Engine pieces
- **Part / MeshPart / Model:** a primitive / an uploaded mesh / a group of parts with a PrimaryPart.
- **EditableMesh:** a mesh built at runtime; budget-limited on phones ([[Performance and Mobile]]).
- **Humanoid, R15, Motor6D:** the character controller, the 15-part rig, an animated joint.
- **Network ownership:** which machine simulates a part's physics; players own their characters.
- **SurfaceGui / BillboardGui / PlayerGui:** UI on a part / UI floating over the world / the per-player
  UI container.
- **StreamingEnabled:** the engine streams parts in by distance instead of sending the whole map.
- **BindToClose:** code that runs when a server shuts down.

## Business and analytics (KPIs)
- **CCU:** concurrent users. **DAU / MAU:** daily / monthly active users.
- **D1 / D7 / D30 retention:** the share of a day's new players who come back 1 / 7 / 30 days later.
- **Session length; playtime per DAU:** minutes per visit; minutes per active user per day.
- **Payer conversion:** the share of players who buy anything. **ARPDAU / ARPPU:** average revenue per
  daily active user / per paying user.
- **Funnel:** ordered first-session steps; the drop between steps shows where players quit.
- **Source / sink:** where a currency enters / leaves the economy.
- **Cost per play:** ad spend divided by plays it bought. Dated numbers: [[Benchmarks]].

## Game design terms used here
- **Core loop:** the 30-second action players repeat ([[Core Loop and Session Design]]).
- **Prestige / rebirth:** reset progress for a permanent bonus ([[Progression Systems]]).
- **Meta progression:** permanent upgrades between runs (a meta shop, an account level).
- **Multiplier stack:** one function where every bonus to a stat meets ([[Architecture]]).
- **Top-up:** a darkened buy button that offers the cheapest pack covering the shortfall
  ([[Monetization and Pricing]]).
- **Pity:** a guaranteed rare drop after N tries.
- **Telegraph:** a visible warning before an attack lands ([[Combat and Enemies]]).
- **Graybox:** a playable build with placeholder shapes.

## Our process terms
- **Gate:** one of the few stops where the owner is needed (prototype, core loop, publish, launch)
  ([[Milestones and Gates]]).
- **Drift check:** a fresh agent compares the build with the plan and the standing rules.
- **Handoff note:** `docs/handoff.md`, what the next session starts from.
- **Test bots / pacing bots:** scripts that play the formulas to measure balance; never players in the
  game ([[Economy and Balance]]).
- **AI playtester:** an agent that plays the build in Studio without reading the code ([[AI Playtester]]).
- **Check harness:** the Lune test suite ([[Testing]]).
- **Dev panel / dev skip:** in-game test tools; the owner-only skip to the late game ([[Testing]]).
- **StudKit:** the owner's game-agnostic UI kit (its own repo) ([[UI and HUD Rules]]).
- **Personal layer:** the owner's own `Personal/` folder (git-ignored): machine, generation
  services, identity ([[Environment]]).
- **Ledger:** a file that maps each uploaded asset or product to its Roblox id.
