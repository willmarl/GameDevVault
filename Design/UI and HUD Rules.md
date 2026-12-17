---
tags: [design, ui]
---
# UI and HUD Rules

Every UI rule in one place. The kit that implements most of them is StudKit; this page says what
to build, StudKit's docs say how it looks. Feel (motion, pops, confetti, sound) is on
[[Juice and Feel]]; camera toggles on [[Camera and Controls]].

## Build UI from the kit
- **All UI comes from StudKit** (`Documents\roblox\StudKit`, its own repo, game-agnostic). Start
  from its blocks so a new game gets correct UI without prompts to "make it pretty".
- It works like shadcn: one command copies a block (menu, settings, HUD) into a game, running
  on dummy data (foo / bar / baz) until wired:
  `lune run add Button Window ItemCard --into ../MyGame` (`lune run add --list` lists them).
- StudKit docs: `SKILL.md` (how an agent builds UI with it), `docs/STYLE.md` (the stud look:
  thick navy outlines, a lip under every face, Montserrat Heavy, safety yellow; world text,
  leaderboards, signs; sizes and edges), `docs/MENUS.md` (menu patterns from teardowns of the
  best games), `docs/parity.md` (measuring the kit against reference screenshots).
- Use an owner-supplied UI pack or reference first when there is one; the owner's reference
  folder is `Downloads\screenshot-UI` (`menus/game3` and `game4` are the best; `misc` and
  `fullscreen UI` show placement).
- **The look follows the game's mood.** The bright Toy look (colourful, cute, bubbly) is the
  default for cheerful games. A game with a serious or eerie mood keeps StudKit's blocks, layout,
  phone sizes and behaviour, but gets its own theme: muted, desaturated hue families, worn
  materials, and its own type. Set it through `GameTheme.luau` overrides, or through a new
  game-agnostic preset added to StudKit when overrides can't do it. Mock 3-4 directions first
  ([[Design Process]]). The rules (hue per nav button, no emoji, no flat images, hit areas) still
  hold in the muted palette.
  > Example (ScrapSpire, 2026-12-15): the owner on a grim, eerie wasteland game: "no colorful cute
  > stuff"; keep the kit, make an original UI that matches the theme ([[ScrapSpire]]).
  > At Gate A2 (2026-12-16) the Worn theme still read as the kit: "i dont want stud look, i want
  > something more gritty". A muted palette alone is not enough for a gritty game: frames, buttons
  > and type need texture (scratched plates, rust, stencil type) and the world needs gritty
  > materials, not plastic.
- **Route each new rule:** how a component looks or behaves goes into StudKit's docs (and the
  kit, if it's code); what a game should have goes here; often both. Fix a kit bug in StudKit,
  then copy it in, and push a fix made in a game's copy upstream.

## HUD layout
| Region | Holds |
|---|---|
| Top left | The main currency chips (icon + number + a small "+") above the nav |
| Left | The nav: core menus only (shop, upgrades, inventory/pets, characters, unlocks). Keep it short: about 4, at most 6 per column |
| Top right | **Live-ops**: Daily, Spin, events as labelled icons (free rewards are a hub station with a pressure plate, no button: [[Retention and Live-ops]]) with a red "!", then the small toggles (music note) and the settings gear |
| Right centre | In a hub: the selected character, hat or loadout, so the hub doesn't look naked |
| Bottom | In a run: the loadout (every weapon and passive slot, with levels) and the main bars |
| Corners | Phone bottom corners stay empty (thumbstick, jump) |

Rules:
- **Every left-nav button gets its own hue family,** not only "neighbours differ". Two oranges
  and a gold read as one colour at a glance, so check the whole column: no two buttons in the
  same family (red / orange / gold / green / aqua / blue / purple / magenta). Pick the hue from
  the button's meaning, and keep that meaning's hue the same in its window header
  (StudKit `docs/STYLE.md` 4.1).
  > Example (DinoDig): the Fossil Book, Menu and Shop buttons shared similar backgrounds; the
  > owner asked for more diverse colours ([[DinoDig]]).
- **Live-ops never go in the left nav.**
- **The Shop button opens the Robux shop,** as in reference games.
- **Every currency chip has a small "+"** that opens the shop on that currency. The whole chip
  (icon, number, plus) is the hover and click target.
- **Stub a slot rather than skip it:** a button or HUD region for a feature that isn't built yet
  shows (stubbed, or "Coming soon"), so the layout matches the reference from the start.
- **Don't add a HUD button for something the world already shows** (leaderboard posts, a
  mailbox) or does (equipping by stepping on a pad).
- **No top-centre "next goal" text.** A top-centre Play call-to-action in a hub is fine.
- Persistent widgets (event timers, banners) never cover tooltips: park them top left or at the
  side and test with tooltips open.
- Large roaming maps get a **minimap** in the match (not the hub): the player as an arrow, home
  marked, tap to enlarge. It shows nothing the camera wouldn't (fair under a fixed camera), and
  has no hotkey.
- HUD extras (chips, live-ops, bars) hide under an open window, on a match pad, and in trailer
  shots.
- A friends indicator (bottom right) shows an active friend boost ([[Retention and Live-ops]]).
- **Keep the top row uncluttered.** Social boosts (the friend boost) sit on the right side, not
  among the left-hand chips and buttons. A free-rewards chest is a **world object**, not a top
  button: a chest with a floating "Free Rewards" label in the hub or plaza whose window opens by
  itself when the player walks up ([[Retention and Live-ops#The community group]]).
  > Example (BuildMarbleRun, 2026-12-08): the owner moved the friends boost to the right and
  > asked for Free Rewards as a chest in the plaza, not a top-right button ([[BuildMarbleRun]]).
- HP bars are pill-shaped.
- Show an all-time stat (the sum across resets) where resets exist ([[Progression Systems]]).

## Nav badges
- A red "!" on a nav button when there is something to do behind it (an affordable upgrade, a
  claimable reward, a free slot). Web analogy: an unread dot.
- **The Shop never gets a badge** (Robux only).
- The badge sound plays only when a badge newly appears, never when the nav redraws.
- The "!" itself must clear the text floor (below).

## Hotkeys
- **In action games, hotkeys are for actions only** (driving, abilities, items, form swaps); menus,
  talk/finish prompts and every other piece of UI are clicked or tapped. Don't add a key to open a
  menu (Tab collides with Roblox's player list anyway).
  > Example (SpiritDrift): the owner at Gate B (2026-11-30): "remove tab to open party menu. i dont
  > want to add too many hotkeys. ideally hotkeys for abilities only, menu and other trivial stuff
  > via clicking on UI." Keys: WASD, Space, Q/E spirit powers, F personal ability, R item, 1-4 forms.
- **No hotkeys on side menus:** the left nav and any column of HUD buttons have no key chips and
  no bindings. Hotkeys belong to the open window's own actions.
- Every card or window action gets a hotkey, and every hotkey shown must work (if R opens 3,
  E opens 1).
- **Reserve hotkeys per screen** in one table before parallel work. A dialog over a window takes
  its own key or mutes the window's (kit buttons bind keys globally, so one press can fire two).

## Windows and menus
- **Settings:** one coloured row per setting, a big icon, a bold title and a one-line subtitle,
  an ON/OFF slide switch (StudKit `SettingsMenu` block). **Music and Sound effects toggles in
  every place**, saved. The music-note button top right stays as a shortcut; no SFX button on the
  HUD. Toggles that change controls live here, with plain names ([[Camera and Controls]]).
- **Full-screen windows** (a tech tree, a map) get a close X next to their header too, the
  header's size (48 pt+ on touch), not only the far corner.
- **Cards behind any list** shown over the 3D world (odds, rewards): text on raw gameplay is
  unreadable. Panels over the world use the kit's card style.
- **Shop menus for tiered upgrades are roomy,** not a tight list. Show the next tier as a hero
  with a compare against the current one (before -> after), keep the whole ladder visible
  (owned, next, locked), and give the buy button its own space with the reason under it when
  disabled (StudKit `docs/MENUS.md` 1.24).
  > Example (DinoDig): the owner: the menu for buying a bag and a shovel is tight.
- **Inventories** are a scrollable cell grid with a header (3/3 equipped, storage left), buyable
  slots, and the combined multiplier of what's equipped.
- **Crate and roll windows:** crates themed by tier (for example wooden, steel, golden), an Auto button that opens one at a time until the currency runs
  out; working hotkeys; odds shown. Don't add an odds card the wheel already shows; the buy-spin
  button sits inside the spin window.
- **A shop shortcut inside a menu closes the menu and walks the player to the shop.** When a
  menu runs out of something (a build menu out of pieces) and offers a button to the place that
  sells it, the button closes the menu and teleports the player to stand in front of that
  stall; it never opens a shop window on top of the activity.
  > Example (BuildMarbleRun, 2026-12-08): the build menu's "Toy Shop" button closes the menu and
  > puts the player in front of the Toy stall ([[BuildMarbleRun]], [[Tycoon and Idle]]).
- **Shop product renders use the real model** with an outline, never a primitive stand-in.
- **Leaderboards** look like a podium (1st/2nd/3rd colours, icons, coloured numbers) and
  scroll to a top 50 with "Your rank" fixed below; the how-to is on [[Leaderboards]].
- **A death or result screen** offers Spectate, Back to Hub and (paid) Revive or Respawn
  ([[Monetization and Pricing]]).
- Panels have a visible stroke, enough padding, and icons clipped to their frame. Outlines are
  complete on every element in every state. Use whole-pixel offsets and stroke widths:
  fractional offsets get truncated and the stroke can vanish. Measure against a reference
  screenshot (`docs/parity.md`).
- Menus feel alive: an animated bevel shine, a slow animated background, hover sound and motion,
  a gentle pulse on the key target panel of an upgrade window ([[Juice and Feel]]).

## Rewards and claims
- **Claims are instant,** no confirm modal. Claimed rows stay with a disabled "Claimed" button.
- **Rewards are claimed by hand.** Nothing auto-grants mid-flow, least of all in the tutorial.
- **A reward popup locks its source:** no new spin, open or claim until Collect is pressed.
- A reveal plays in full: opening a reward never reopens the menu on top of it.
- **Anything granted is visible where it's used:** a free crate goes into storage with a count
  on its shop button, never a silent add or an auto-open.
- **A fresh save shows nothing as owned.** Check every pass and product's default state on a new
  save ([[Testing]]).

## Buttons and toggles
- **A disabled buy button answers a click:** say why, or offer the way out (the cheapest
  covering pack, [[Monetization and Pricing]]). StudKit `onDisabledActivated`.
- **A button that starts a slow action** (a teleport, back to hub, start match, a purchase) shows a spinner
  and a "Going to ..." label at once, ignores repeat presses, and stays busy until the action
  really finishes or fails (then one error toast; the re-enabled button is the retry).
- **Teleport and navigation buttons never have a cooldown or debounce:** every click works at
  once (a "go to my plot / shop / hub" button that ignores clicks for a few seconds reads as
  broken). Guard against double teleports on the server or by the player's current state, not
  by a lockout timer. Slow actions that really take time follow the busy-button rule above.
  > Example (BuildMarbleRun, 2026-12-08): for about 3 s after joining the top teleport buttons
  > did nothing; the owner: every click must work at once ([[BuildMarbleRun]]).
- **Toggles show their state unmistakably:** a segmented Off | On with the chosen side coloured
  and a tick, plus a status chip others can see. No unrelated button sits beside a toggle.
- Hover grows the text as well as the button, never shifts header icons, and never squashes a
  neighbour's border.
- **Hit-testing lines up with what is drawn,** also in scaled and scrolling windows. Test with a
  real mouse.

## Tooltips and toasts
- Tooltips draw above everything (highest z-index). When fixing a header or tooltip, fix every
  window that shares it, and push the fix into the kit.
- **A tooltip or guide banner keeps one size and one place while its text is the same:** size it
  from the text once per change, never from the last input type or a fit loop, so it never jumps
  between frames.
  > Example (ToyFactory, 2026-12-12): the owner saw the same guide line drawn at two widths and
  > places and called it "super flakey".
- Toasts slide in from the top right like Kindle bookmarks, below the top-right row.
- **Pop-ups of different kinds never overlap.** Stack them in one column, close together (4-8 px
  gaps): the main currency on top, XP below. One row per kind; a gain within ~1.5 s adds to its
  row. Rows slide to close gaps and never cross. AFK pops stay in a small area mid-screen.

## Words and icons
- **Use words players already know.** Rename a generic feature to fit the theme only if it is
  still instantly understood ("pets" beats "drones").
- **Label things with the player's word for them:** "My Plot", not "My Run"; "Clear plot", not
  "Clear run". Internal or design-doc names never reach a button.
  > Example (BuildMarbleRun, 2026-12-08): "My Run" became "My Plot" and "Clear run" became
  > "Clear plot" ([[BuildMarbleRun]]).
- **A name says what it is:** "Titles" implies a name tag, so a progress list is "Medals" or
  "Achievements". Short labels look polished ("Medals").
- Don't name a stat after a resource that drains ("Power"); use a word for something that grows.
- Tooltips say what a thing does in game words ([[Onboarding and First Minute]]).
- **Icons:** one generated set in one cartoon style with a thick navy outline. Never emoji, glyphs
  or 3D renders mixed in. The icon rules (no emoji, one icon per meaning, a currency or pickup
  that explains itself, such as a cartoony XP badge instead of an abstract gem) and the pipeline
  live on [[Icons and Images#Icon set rules]].
- OP and paid item labels use slow rainbow-gradient text ([[Juice and Feel]]).

## Phones
- Test every window at phone size (the owner's phone: S21 Ultra) and in Studio's Device
  Simulator; the owner plays on the phone at the publish gate ([[Testing]]).
- **Floors: text at least 11 screen px, taps at least 36 screen px.** Nav buttons never under
  52 pt, close buttons 48 pt. Nothing closer than 8 px to a screen edge; use the device safe
  insets.
- Windows sit clear of the thumbstick and jump zones; the bottom corners stay empty.
- **Expanding menus grow left,** never over other buttons. Nothing overlaps.
- Every long string fits its container (a fit check after any rename).
- One-hand play is a nice extra: a toggle that points the action at the goal
  ([[Camera and Controls]]).

> Example (DigPower): the left HUD was a 2x6 grid of identical squares ([[Incremental Simulator]]);
> Face Forward lived in Settings; medal toasts came from the top right.
>
> Example (HarvestHex): Daily and Spin moved from the nav to the top-right row; Settings became
> three coloured rows; Grain and XP pops stack in one column with the new XP badge; To Hub and
> Start now got spinners; a match minimap. See [[HarvestHex]].
