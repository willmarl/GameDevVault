---
tags: [preferences, owner]
---
# Owner Preferences

The owner's taste and standing rules, collected from corrections given while making games. Read
this before starting any game, so the owner never has to repeat a correction. Each rule is a
default, not a law: if a game needs otherwise, raise it in the main chat
([[Working with the Owner]]).

This page holds the owner's **taste** and the rules about **money and spending**. Process rules
live on their own pages (linked below). Game-design rules the owner gave live on the topic or
genre page an agent reads when building that system; the index at the bottom links them.

Not for EngineerLab: that lab ignores this vault's rules (see the `engineer-lab` memory).

## Who the owner is
- "The owner" is whoever runs this vault. Their background, machine, services and git identity
  are in their own [[Environment]] page (`Personal/`, git-ignored; template in
  `Personal.example/`). Read it first: how to explain things depends on it.
- Wants to few-shot prompt an entire Roblox game: plays, publishes and records; agents do the
  rest ([[Milestones and Gates]]).

## Process rules (each has its own page)
| Rule | Canonical page |
|---|---|
| One main chat: side sessions and subagents never ask the owner; they report back to it | [[Working with the Owner]] |
| Plan first, then build; give options with a recommendation; look at every reference screenshot | [[Working with the Owner]], [[Design Process]] |
| Do proofs of concept in a copy of the game before big gameplay changes | [[Design Process]] |
| Subagents in parallel where it genuinely speeds the work (never fork: brief fresh agents); not to spend usage (2026-11-30: the rush to use up weekly limits is over) | [[Parallel Agents]] |
| Keep going without asking; stop only at the four gates | [[Milestones and Gates]] |
| Studio: your own copy, never the owner's; open it with `studio-launch.ps1` (never in front of the owner's game), close it with `studio-close.ps1` when done; the build folder holds only the owner's place files | [[Studio MCP]], [[Parallel Agents]] |
| StudKit stays its own repo and game-agnostic; update its STYLE/MENUS docs when the owner teaches a UI rule | [[Working with the Owner#Keeping the vault and StudKit current]] |

## Git
- **Push freely** to the owner's private repos (games, the vault) once the checks pass; never ask
  "push?" (2026-12-03: "Yes, push freely", after eleven per-push asks in one game). Mention in the
  report what was pushed, including other chats' commits that went with it.

## Money and spending
- **Prices: decide them yourself, with reasons, and never ask.** Use mobile-game
  microtransaction psychology; the owner does not set, pick or confirm prices, at any gate
  (2026-12-02: "idk anything about pricing i'll leave it up to you, can do all the mobile game
  microtransaction psychology strats"; 2026-12-03: "each game im making AI ask me to set pricing but i dont know anything about pricing"). Show the table as information;
  the only money questions are the yes to go live and the exact amount of any spend
  ([[Monetization and Pricing]]).
- **Anything that spends the owner's money gets the exact amount confirmed first:** ads, Robux,
  and paid generation credits (a paid image or 3D service like [[ForgeGUI]]). The owner answers
  with the number ("i confirm $25").
- Uploads and anything public or irreversible get the owner's yes first, asked once per batch at
  a gate ([[Working with the Owner#What needs a yes]]).
- Every darkened buy button offers the cheapest pack that covers the shortfall when clicked
  (the top-up). Build it in from the start in any game with a currency economy
  ([[Monetization and Pricing]]).

## Taste: look and feel
- **Stylized stud look everywhere** (UI panels, shaders, materials, props). Realistic materials
  next to cartoon ones look wrong: no realistic rocks in a cartoon world.
- **Animation is the fun part:** smooth, realistic motion paths (never triangle-shaped paths) and
  real geometry that reads as the real object.
  > Example (DigPower): a bucket with a real cavity whose opening faces the cab, and hydraulics
  > that read as pistons ([[3D Models and Meshes]]).
- **Generous, consistent spacing.** The owner counts the floor's visible squares, so check what
  "a stud" means on screen, and keep the same spacing at every tier.
- **Game hats or gear on the head replace avatar hats only** and keep the avatar's hair. Hair
  clipping through the hat is fine. ([[HarvestHex]] uses hats as characters.)

## Taste: what makes a game worth making
- **The fantasy is the hands-on verb.** If the pitch is "hide in a store", the game is choosing a
  spot and building it, not an assigned base ([[Design Process#Before the plan: the cheap checks]]).
- **A hook a kid would retell,** not a competent copy of a common Roblox loop: the owner parks a
  game that "works but is generic".
- **One game per genre across the workspace:** don't steer a new game into a genre another game
  owns (SpiritDrift is the open-world RPG). **The same goes for themes:** check the other games'
  themes too.
  > Example (ToyFactory, 2026-12-12): re-themed from a toy playroom to a California gold rush at
  > Gate B because BuildMarbleRun is already the toy game.
- **Challenge means harsh:** guards, hazards and timers start strict.
- **Big maps:** a real-place theme at real scale or bigger.
- **Paid things must be felt:** the premium anchor is clearly the best of its category, and a
  timed booster is a visible edge, not a barely noticeable bump (rules and the Cash-only random
  capsule: [[Monetization and Pricing#Boosters and random rewards]]).

## Standing rules that live on other pages
Each rule below is stated once, on its canonical page. Read that page when building the system.

**UI and HUD** ([[UI and HUD Rules]]):
- UI is StudKit only, started from its blocks.
- Live-ops (Daily, Spin, events) go top right, never in the left nav.
- Free rewards are a physical place in the hub, a chest with a pressure plate you step on, not a HUD
  button (2026-12-03; ToyFactory, scaffolded the day before, still had the button at Gate B: re-check
  older games against rules added since they started).
- Settings is one coloured row per setting (big icon, bold title, one-line subtitle, ON/OFF
  switch), with Music and Sound effects toggles in every place.
- No hotkeys on side menus; short labels players already know.
- Pop-ups of different kinds never overlap; claims are instant; toasts slide in from the top right.
- The full list: hit areas, phone menus growing left, no top-centre clutter, pets and crate
  windows.

**Icons:** no emoji as icons in a Roblox build, not even as placeholders ([[Icons and Images]]).
**No flat images either (hard rule, 2026-11-30):** every picture is a detailed, shaded icon like
DigPower's, never a flat placeholder graphic. The owner: "why does the gift logo look primitive
like something you made. should use icon just like excavator game has".

**Camera and controls** ([[Camera and Controls]]): a free 3D camera by default, a fixed view
only when the game is built for one, stated in the plan. **Building too:** no fixed top-down
build view; keep the free camera, snap to the grid, and show the ghost translucent blue where it
can go and red where it can't. The owner (ToyFactory, 2026-12-02): "i dont like how when building
it fixed top down view, i want it be free form camera".
**Facing is the player's:** never force a piece's direction. Show clearly which way a ghost and a
placed piece face, and let rotate always win; auto-facing may only suggest. The owner
(ToyFactory Gate B, 2026-12-03): "it kept forcing my belt to point to shop, i should be able to
point belt any direction". **Tool modes must look different:** remove mode gets hazard tape and a
red pulsing vignette (like Cities: Skylines' bulldozer), upgrade mode its own look.

**Feel** ([[Juice and Feel]]): floating world text with gradients, fancier VFX on paid items,
distinct weapon looks, animate only with a target in front.

**Onboarding** ([[Onboarding and First Minute]]): little ground arrows along a bezier curve,
never a beacon; medals claimed by hand.

**Numbers** ([[Economy and Balance]]): round numbers (1,900 not 1.92K; K only from 10,000).

**Progression** ([[Progression Systems]]): an account level is cosmetic plus rewards, with no
stat bonus.

**Leaderboards** ([[Leaderboards]]): the owner kept off; podium colours; a scrollable top 50
with "Your rank".

**Content rating** ([[Content Rating]]): stays Minimal or Mild; no casino words or art.

**Store page** ([[Store Page and Art]]): the description uses emoji; the in-game UI never does.

**Performance** ([[Performance and Mobile]]): no start-up wait that holds live players.

**Testing** ([[Testing]]): a game with a long run or a boss gets a hidden owner-only dev skip.

**Genre rules the owner gave:**
- Incremental simulators (rebirth, ordered pad upgrades, 0.5 multiplier steps, the HUD grid):
  [[Incremental Simulator]].
- Roguelite survivors (big roster, run-length modes, the near-impossible boss, packed fields,
  the run loadout on the HUD): [[Roguelite Survivors]].
