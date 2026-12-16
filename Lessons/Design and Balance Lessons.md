---
tags: [lessons, design, balance, ui]
---
# Design and Balance Lessons

Lessons about pacing, genre design, the world, the UI and the look. Each one is
Symptom / Cause / Rule / Example; the rule's full wording lives on the linked page. Index:
[[Lessons Index]].

## Pacing and balance

### The prototype's numbers ended the game in 30 minutes
- **Symptom:** played with the prototype's numbers, the whole game was done in ~30 min.
- **Rule:** build the pacing bot before tuning by hand ([[Economy and Balance]]).
- **Example:** DigPower, 2026-11-21.

### A prototype maxed every weapon by 10:00
- **Symptom:** the first roguelite numbers reached Lv 84 with every weapon maxed by 10:00.
- **Cause:** tuned by feel; the app's browser pane also kept the game loop running between test
  scripts.
- **Rule:** drive HTML prototypes headlessly (expose the state, call `update(dt)` in a loop with a
  kiting bot) and check runs at fresh, mid and high meta before tuning by hand
  ([[Economy and Balance]]).
- **Example:** HarvestHex prototype, 2026-11-25.

### One seed is not a result
- **Symptom:** prototype parity read 18:26 on 3 seeds and 21:16 on 9, with no code change.
- **Cause:** one seed ranges 10-31 min.
- **Rule:** parity verdicts need 5+ seeds and a band; report the spread ([[Economy and Balance]]).
- **Example:** HarvestHex, 2026-11-26.

### Harder curves made runs longer
- **Symptom:** four late-game difficulty levers each left the same lucky test-bot run alive to
  30:00; tougher foes made runs longer.
- **Cause:** the foe cap was already full for a strong build, so curves couldn't add pressure.
- **Rule:** check whether the cap is full before tuning curves; change the cap or the foe mix
  ([[Economy and Balance]], [[Combat and Enemies]]).
- **Example:** HarvestHex M3, 2026-11-26.

### The bot's power spike wasn't the one players kept
- **Symptom:** the bot logged the 2nd arm at 2 min; live data put it at 16-19 min, past most
  sessions.
- **Cause:** an averaged wheel payout gave the bot the arm, and the easy rebirth took it away.
- **Rule:** mark milestones after any reset, run the bot once without lucky rewards, compare with
  the live funnel; ease a curve without making any level dearer, so saves only go up
  ([[Economy and Balance]]).
- **Example:** DigPower, fixed 2026-11-28.

### The bots got the first bot in 3 minutes; a real player took 13
- **Symptom:** the prototype's scripted and naive bots printed the first worker at about 3 min,
  but the AI playtester in Studio (real keys and mouse, a fresh save) had none after 13.5 min,
  with 2-minute stretches of nothing new.
- **Cause:** the bots swung at the prototype's ideal cooldown, never walked or looked for
  things, and never paused when the bag filled. The real server tick made each swing about 20%
  slower, and a 15x rung (Bag 80 -> 1,200) plus an upgrade step before the first place stalled
  the real player.
- **Rule:** add a `real` pace profile to the pacing bots before tuning the first 15 minutes:
  real cooldowns on the server tick, walking at real speed over the real plot distances,
  reaction and search delays, about 70% verb uptime, pauses at full bags. Fit it to the first AI
  playtest (it should reproduce that run), then tune until the real profile meets the targets.
  When the real and scripted profiles disagree, the real one wins.
- **Example (ScrapSpire M1, 2026-12-15):** the real profile reproduced the playtest (first bot
  12:12) and the retune brought it to 3:59; ToyFactory hit the same gap
  ([[#Taking away auto-facing cost first-timers a star]], its `real` pace profile).

### A jarring step in a cost ladder
- **Symptom:** the 3rd rebirth jumped from 150 to 1,900 wins; the 2nd (300) felt slow live.
- **Rule:** keep ladder steps smooth (write out the first rungs, then the formula); cut slow early
  rungs after live play ([[Progression Systems]]).
- **Example:** DigPower, 2026-11-24.

### A higher tier paid less
- **Symptom:** the ruby zone paid wins faster than the golden one, a tier above it.
- **Rule:** gains per minute must rise with tier; have the bot print every tier's rate
  ([[Economy and Balance]]).
- **Example:** DigPower, 2026-11-22.

### A short mode with no evolutions
- **Symptom:** in a fresh 10-minute run no elite died, so no chest dropped and nothing evolved.
- **Rule:** shorter modes scale elite HP and XP, and the bot checks a key reward is reachable in
  every mode ([[Roguelite Survivors]]).
- **Example:** HarvestHex M5, 2026-11-28.

### A spike's tuning number replaced the prototype's
- **Symptom:** the Roblox grab gun threw props too softly to hurt anyone; the sim at its value
  gave 0.10 knockouts per player per minute (target 1-2) and failed three pillars.
- **Cause:** the physics spike only had to pick a physics model, but its test value (launch
  impulse 150) went into the shared config instead of the prototype's tuned 600.
- **Rule:** a spike settles how something works, not its numbers. After a spike, compare its
  config with the prototype's tuned values and re-run the sim on any number that differs
  ([[Economy and Balance]]).
- **Example (HaulBrawl):** 2026-12-02. The grab builder was told to use 600, and the parity
  checks writer caught the gap independently.

### A dug-out pit stranded the bot
- **Symptom:** the sim's bot emptied every era its shovel could dig, then stalled for hours
  before it could afford the next rebirth or shovel.
- **Cause:** a 14 x 14-block site holds only about 30M coins of fossils at x1, less than the
  next rebirth or shovel cost once the shallow eras were dug out.
- **Rule:** in a dig-and-sell sim a player must never run out of rock they can dig: backfill
  dug-out areas or keep the next rebirth reachable, and check it with a long bot run
  ([[Incremental Simulator#Dig-and-sell simulators]]).
- **Example:** DinoDig prototype, 2026-12-02. Lift stops with mostly dug rock now backfill.

## Genre design

### Bots passed, the loop wasn't fun
- **Symptom:** every bot pacing target passed, but the owner found the loop not fun.
- **Cause:** one steering axis plus a passive number check ("smash it if your stat is at least
  the number") gives no choices, and the bots can't measure fun. Every tier was only a bigger
  multiplier.
- **Rule:** a 5-minute feel prototype of the verb comes before the economy sim and its tuning,
  and each tier of an upgrade ladder should change how the game plays, not only a multiplier
  ([[Design Process]], [[Progression Systems]]). See also "An upgrade that wasn't fun" below.
- **Example (SailHome):** rejected at Gate A, 2026-12-02. Two feel prototypes followed, then a
  new direction (a driven obstacle course).

### Six weapons made every run the same
- **Symptom:** in the first owner playtest every run had the same loadout; Scythe, Sickle and
  Thresher all read as white glow rectangles; 30-min runs felt long for kids; no quick way to test
  the boss.
- **Rule:** roguelites ship a big roster with evolutions and unlock goals, distinct weapon looks,
  run-length modes and an owner dev skip ([[Roguelite Survivors]], [[Genre Feature Checklist]]).
- **Example:** HarvestHex, 2026-11-28.

### The boss nobody saw
- **Symptom:** "sitting 15 s after the portal, not seeing the Reaper".
- **Cause:** it rose in the off-map arena and waited for players to come in.
- **Rule:** a final boss arrives visibly, is fast, hits hard and hunts one player at a time
  ([[Roguelite Survivors]], [[Combat and Enemies]]).
- **Example:** HarvestHex, 2026-11-29.

### Nine in ten players skipped the first rebirth
- **Symptom:** 54% reached zone 3 but only 9% did the cheap 10-win first rebirth.
- **Cause:** the guide stopped at the first upgrade, and the pacing bot (scripted to rebirth)
  hid it.
- **Rule:** guide every core mechanic once, and read the real funnel in the first days
  ([[Onboarding and First Minute]]).
- **Example:** DigPower, 2026-11-24 (the banner step and pulsing button lifted it to 10-19%).

### An upgrade that wasn't fun
- **Symptom:** the Arm Length upgrade filled the screen and wasn't satisfying.
- **Rule:** remove a system that doesn't feel good; one main upgrade reads better
  ([[Core Loop and Session Design]]).
- **Example:** DigPower, 2026-11-22.

### The nearest prop scored nothing
- **Symptom:** the AI playtester hauled 0 kg in a whole match and never learned why.
- **Cause:** the grab gun snaps to the nearest prop, and the nearest props to spawn were the
  free ammo (ornaments), which score 0 by design. Nothing on screen said so.
- **Rule:** a thing that looks like it should count but doesn't must say so where it is used
  (the held-prop readout: "scores 0, throw it"), and the first things a new player can reach
  should be ones that count ([[UI and HUD Rules]]).
- **Example (HaulBrawl):** milestone 1 playtest, 2026-12-02.

### A locked base could be robbed from inside
- **Symptom:** a security review found that a thief already inside a locked hideout could steal
  from it, and that an owner leaving and rejoining mid-carry duplicated an item.
- **Cause:** "you can always get out" was reused as the steal test; give-back fell back to a free
  slot; the carry ended on the next tick, not when the owner left.
- **Rule:** the lock covers slots, not just the door; give-back never creates; end carries
  synchronously; check thief speed and a minimum carry; document the two-save crash risk
  ([[Stealth and Hide]], [[Security and Exploits]]).
- **Example (RetailHideout):** M2, 2026-12-02.

### Two friends farmed the bounty
- **Symptom:** a snitch and a friend could split a tip-off bounty every night.
- **Cause:** the bounty paid at the catch, before the victim's free revive, and included the
  victim's streak multiplier.
- **Rule:** pay only when the loss really happens (after the revive window), once per pair per
  round, without the victim's multipliers ([[Stealth and Hide]]).
- **Example (RetailHideout):** M2, 2026-12-02.

### The guaranteed first egg was off the path
- **Symptom:** the AI playtester dug straight down from where they landed and passed the
  guaranteed first egg, so the first dino came late.
- **Cause:** the egg kept the 2D prototype's spot, one column over from the start column. In
  the side view it was in plain sight; in 3D it was one block off the way down.
- **Rule:** a guaranteed onboarding reward sits on the path a new player takes without
  thinking (straight down from the drop point, the first corridor), and a check ties its
  position to the spawn point. When a 2D prototype's spot moves for 3D, keep the old one in
  the sim for parity and log the change.
- **Example:** DinoDig M2, 2026-12-02 (`DigConfig.FIRST_EGG` moved onto the drop column).

### Taking away auto-facing cost first-timers a star
- **Symptom:** after the owner's Gate B rule (the player's rotation always wins, no auto-turn),
  simulated first-timers earning a star on ToyFactory's Yo-Yo Rush fell from 16 to 13 of 20.
- **Cause:** more lines faced the wrong way, and a first-timer only found the fault by tracing the
  whole line back from an empty Score Bin.
- **Rule:** keep the owner's facing rule and add a stuck-line hint that points at the broken piece
  ([[Factory and Automation#Camera and controls]]); lower a star bar only after the hint is measured.
  It reached 15 of 20 with the bar unchanged; the rest were slow finishers, not stuck.
- **Example:** ToyFactory Gate B, 2026-12-12.

### A genre label built the wrong game
- **Symptom:** the owner picked a pitch that "reminds me of an inverse tower defense", approved the plan, and then rejected the HTML prototype: "it quite literally inverse tower defense". They had pictured a 3D voxel action game with long-distance mining and tunnels.
- **Cause:** a genre label in a pitch carries the owner's picture, not ours. The plan took the label at face value, and the 2D prototype made the gap obvious only after a build.
- **Rule:** when the owner picks a pitch by a genre label or an association, ask before building what they **see and do on screen** (2D or 3D, top-down or on foot, what the player's character does). A 3D spatial game gets a Studio grey-box, never an HTML page ([[Design Process#Prototype cheaply]]).
- **Example (RailRaid, 2026-12-15):** v1 (a top-down inverse TD) was re-planned as v2, a 3D voxel PvPvE rail game, at Gate A ([[RailRaid]]).

## World and look

### Rocks that seemed not to respawn
- **Symptom:** players reported rocks not respawning.
- **Cause:** dead bays at the corners of wide zone strips looked like missing rocks.
- **Rule:** reproduce on a fresh save; question the geometry before the code
  ([[World and Level Layout]]).
- **Example:** DigPower, 2026-11-23.

### A field that read empty
- **Symptom:** thin wheat sticks over bare soil hid the cut path; tall clumps hid the player and
  the rats; later the owner wanted "no ground until you cut it".
- **Rule:** a field reads full with wide tiles (one block per grid square) at knee height on dark
  soil; a cut must show contrasting ground ([[World and Level Layout]], [[Juice and Feel]]).
- **Example:** HarvestHex, 2026-11-25 and Gate B 2026-11-26.

### Flicker on flat ground, twice
- **Symptom:** the spawn square fought the path, worse while walking; it came back on the home
  hexagon.
- **Cause:** coplanar faces.
- **Rule:** never overlap flat faces; lift or merge them, and run a coplanar-face check
  ([[Juice and Feel]], [[Testing]]).
- **Example:** HarvestHex, 2026-11-27 and 2026-11-29.

### World labels on top of each other
- **Symptom:** FREE REWARDS and FEEDBACK overlapped at every height; a 3D Play sign stacked
  under the HUD Play button on a phone.
- **Rule:** project world labels from the spawn and every pad at phone and PC sizes and fail on
  overlaps; one prompt per action ([[World and Level Layout]]).
- **Example:** HarvestHex Hub, 2026-11-27 and 11-28.

### The machine sound slowed as power grew
- **Symptom:** past 4 arms the hit sound's rate dropped; it stopped sounding like a machine gun.
- **Rule:** attack and sound rate never drop as power grows ([[Juice and Feel]]).
- **Example:** DigPower, 2026-11-28.

### The camera collapsed in a narrow room
- **Symptom:** in a hideout the camera sat 2-8 studs from the player, almost first person.
- **Cause:** Roblox's default camera pulls in to the first `CanCollide` part under 0.25
  transparency, and tall solid walls stood just behind the spawn and the back row.
- **Rule:** tall walls around player rooms are a `CanCollide`-off visual plus an invisible collider,
  with a thin solid strip on the far side; never lock the camera ([[Camera and Controls]]).
- **Example (RetailHideout):** M2 playtest round, 2026-12-02 (8.6 -> 12.5 studs at the spawn).

### Plot rims flickered on the ground
- **Symptom:** in the first owner playtest the rim around each dig site flickered against the
  world ground, worse while the camera moved.
- **Cause:** the rim's faces lay in the same plane as the ground (coplanar).
- **Rule:** never overlap flat faces: lift the rim or cut the ground to its edge, and run the
  coplanar check on the ground and the plot builders, not only on props
  ([[Juice and Feel#No z-fighting]]).
- **Example (DinoDig):** place version 7, 2026-12-03.

### Two stands built as one model
- **Symptom:** the shovel stand and the bag stand looked the same; the owner couldn't tell which
  sold what.
- **Cause:** one stand model was reused for both kinds of station.
- **Rule:** stations of different kinds never share one model; each gets its own silhouette,
  colour and sign ([[World and Level Layout#The hub]]).
- **Example (DinoDig):** place version 7, 2026-12-03.

### Old primitives on display models
- **Symptom:** the Yard's display excavators still had the old blocky bucket.
- **Rule:** display and shop models use the same builder as the equipped one
  ([[3D Models and Meshes]]).
- **Example:** DigPower, 2026-11-22.

### Three egg tiers in one menu
- **Symptom:** HarvestHex shipped Bronze, Silver and Gold eggs as three cards side by side in one
  window with a full-screen reveal. The owner: "not a fan ... just be simple in same menu".
- **Rule:** each tier gets its own world station (a themed vehicle or machine) and pad. Hatching
  closes the menu, the station opens the egg in the world, then the result pops up and the menu
  comes back. Port the closest case study's version rather than inventing a flatter one
  ([[Retention and Live-ops]], [[Juice and Feel]]).
- **Example:** HarvestHex, 2026-11-29 (DigPower's crate stations were the reference).
- **Then the window:** the first port kept HarvestHex's plain odds list. The owner: "should of just
  copy the code from DigPower". When a case study already has the screen, **copy its component
  tree** (here: OddsRow rarity cards with "OP!" on the rarest, the pity bar, the huge price, the
  storage chip, E x1 / R x10 / T Auto key tiles under the panel, a ClaimPopup for x10), changing
  only the names and the currency.

## UI

### Icons in three styles, then emoji
- **Symptom:** DigPower's icons mixed glyphs, 3D renders and emoji; later HarvestHex's Roblox
  build used emoji for weapon and HUD icons.
- **Cause:** icons were left to a late art pass, and the start prompt never said "no emoji".
- **Rule:** one generated icon set in one style, each icon made when its item is added; no emoji
  in a Roblox build ([[Icons and Images]]).
- **Example:** DigPower, 2026-11-22; HarvestHex, 2026-11-25.

### Eight of the owner's screenshots studied
- **Symptom:** the agent studied ~8 reference screenshots and only listed the rest.
- **Rule:** look at every reference image ([[Design Process]]).
- **Example:** DigPower, 2026-11-22.

### Panels missing their stroke
- **Symptom:** panels lacked their stroke and padding.
- **Cause:** truncated fractional offsets.
- **Rule:** measure against a reference screenshot (StudKit `docs/parity.md`) ([[UI and HUD Rules]]).
- **Example:** DigPower, 2026-11-22.

### Pop-ups that overlapped, then sat too far apart
- **Symptom:** Grain and XP "+N" overlapped; the first fix put them in far-apart columns.
- **Rule:** stack pop-ups in one column, currency on top, XP below, close together
  ([[UI and HUD Rules]]).
- **Example:** HarvestHex, 2026-11-28 and 11-29.

### Nobody knew what the gems were
- **Symptom:** "no idea what gems are" for the XP pop.
- **Rule:** a currency or pickup uses a cartoony icon players already know ([[UI and HUD Rules]]).
- **Example:** HarvestHex, 2026-11-29.

### A naive player recruited nothing in 15 minutes
- **Symptom:** a fresh-save AI player knocked 3 spirits down and lost each before Talk, was
  wrecked 4 times by spirits it never saw, and the guide never taught banking or the first buy.
- **Cause:** a rule built for veterans (driving into a downed target finishes it) fired on every
  new player who kept driving; off-camera aggro hit them before they knew the controls; the guide
  sat on a step the player kept failing, which blocked every step after it.
- **Rule:** until the first success, switch off rules that punish speed or mistakes; let urgent
  economy steps cut in front of a stuck step; run the naive playtest after every onboarding change
  ([[Onboarding and First Minute]], [[AI Playtester]]).
- **Example:** SpiritDrift, 2026-12-03.

### A button that seemed dead
- **Symptom:** To Hub seemed to do nothing; a second press said "moving you".
- **Cause:** the busy state cleared when the teleport started, not when it finished.
- **Rule:** a slow action shows a spinner at once and ignores repeat presses until it ends
  ([[UI and HUD Rules]], [[Multiplayer and Places]]).
- **Example:** HarvestHex, 2026-11-29.

### Lost on a big map
- **Symptom:** "I'm getting lost, I don't know where my home is."
- **Rule:** a large roaming map gets a minimap in the match ([[UI and HUD Rules]]).
- **Example:** HarvestHex, 2026-11-28.

### A naked hub and an unclear toggle
- **Symptom:** the Hub HUD looked bare; on the pad panel it was hard to tell PVP on from off, with
  a "+" button beside it.
- **Rule:** show the selected character in the hub HUD; a toggle shows its state unmistakably,
  with nothing unrelated beside it ([[UI and HUD Rules]]).
- **Example:** HarvestHex, 2026-11-27.

### Hotkeys on the side menu
- **Symptom:** the left menu showed key chips.
- **Rule:** no hotkeys on HUD side menus; hotkeys belong to the open window ([[UI and HUD Rules]]).
- **Example:** HarvestHex, 2026-11-27.

### A progress bar that never moved
- **Symptom:** the XP bar read `17/80` and players saw nothing happen.
- **Rule:** progress bars show decimals when gains are small ([[Economy and Balance]]).
- **Example:** DigPower, 2026-11-22.

### Hunting for the close button
- **Symptom:** the owner hunted for the Tech Tree's close X, which was only in the corner.
- **Rule:** full-screen windows get a second close X beside the header ([[UI and HUD Rules]]).
- **Example:** DigPower, 2026-11-28.

### Clicks landed on the wrong upgrade
- **Symptom:** in a scaled, scrolling window the cursor had a vertical offset, so hovering one
  upgrade bought another.
- **Rule:** hit-testing must match what is drawn; test with a real mouse ([[UI and HUD Rules]]).
- **Example:** DigPower, 2026-11-22.

### Rewards that hid themselves
- **Symptom:** opening a crate reopened the shop over the reveal; a second spin behind the prize
  pop-up hid the first prize; a crate won on the wheel went into the inventory unseen.
- **Rule:** a reward pop-up locks whatever made it and plays in full; won crates are stored and
  shown where to open them ([[UI and HUD Rules]], [[Retention and Live-ops]]).
- **Example:** DigPower, 2026-11-22 and 11-28.

### A locked thing that looked usable
- **Symptom:** an AFK arm dug at a rock that needed 6 rebirths.
- **Rule:** a locked or unowned thing never looks usable ([[UI and HUD Rules]]).
- **Example:** DigPower, 2026-11-22.

### Names players didn't get
- **Symptom:** "drone" wasn't as clear as "pets"; "titles" sounded like name tags; "power"
  sounded like a resource that drains.
- **Rule:** use the words players already know for menus and stats ([[UI and HUD Rules]]).
- **Example:** DigPower, 2026-11-20 to 11-22.

### A timer over the tooltips
- **Symptom:** the event timer covered tooltips.
- **Rule:** park persistent HUD widgets where tooltips don't open; test with a tooltip up
  ([[UI and HUD Rules]]).
- **Example:** DigPower, 2026-11-22.

### Holding on nothing did nothing
- **Symptom:** holding the mouse on an already-dug cell did nothing and showed nothing; the
  playtester thought digging had broken.
- **Cause:** the hold dug only the block under the cursor, and a dug cell or a block out of
  reach is no target.
- **Rule:** a held action aimed at no valid target falls back to a sensible default (the block
  you face) and the target highlight moves there, so the player sees what will happen
  ([[Camera and Controls]]).
- **Example:** DinoDig M2, 2026-12-02.

### Labels sized from afar were giant up close
- **Symptom:** at a nest its title was bigger than the screen and ran under the HUD; a site's name
  filled 80% of the width at its edge; one area's label sat on its neighbours' labels; in a pit's
  bottom room the player landed inside the sign.
- **Cause:** the labels were placed and checked from the spawn and the pads at a distance, never
  from where you stand next to them, and a sign stood in the column players drop into.
- **Rule:** project every world label from its close-up spots too (on each pad and walking up to
  it): no overlaps, at most half the screen wide and a quarter high, wholly on screen and under the
  top HUD from its own spot. Keep signs out of the columns players fall, lift or teleport into
  ([[World and Level Layout]]; extends [[#World labels on top of each other]]).
- **Example:** DinoDig M3, 2026-12-02 (a close-up check from 368 views).

### A timer row showed only as many as fit
- **Symptom:** with four boosts running, the HUD's timer row showed two; the others were invisible.
- **Rule:** a row of running timers shows every one: shrink each to icon and clock, wrap to a
  second line where the HUD has room, and test with all of them running at phone size
  ([[UI and HUD Rules]]).
- **Example:** DinoDig M3, 2026-12-02.

### A reset wiped a big balance without a word
- **Symptom:** a playtester rebirthed with 65,000 Coins against a 500 cost and lost them all.
- **Rule:** when a reset will wipe spare currency, its window names the best buy that survives
  the reset (gear that's kept, pets) and points the way there, with the reset still one tap away
  ([[Incremental Simulator]]).
- **Example:** DinoDig M3, 2026-12-02.

### A hiding game abstracted its hiding
- **Symptom:** RetailHideout passed Gate A and two milestones (solo loop, PvP stealing) were built;
  at Gate B the owner said the map was small, the guards too lenient, and "the fun part of hiding
  in a store is thinking where is a good hiding space, needing to boxes around and hide behind it
  ... im starting to have doubts of the game loop now". The game was scrapped.
- **Cause:** the plan turned the fantasy's verbs (pick a spot, move boxes, climb shelves) into
  auto-assigned hideouts and saved loot; the 2D prototype couldn't show the spatial verb anyway.
- **Rule:** list the fantasy's hands-on verbs before planning and keep them as verbs; prototype a
  spatial verb in a Studio gray-box ([[Design Process#Before the plan: the cheap checks]]).
- **Example:** RetailHideout, 2026-12-02 to 12-03.

### A working prototype with no hook
- **Symptom:** SailHome went through three Gate A rounds in about 5.5 hours; the third prototype
  worked and the owner said "the demo works but this is generic game", and parked it.
- **Cause:** the pitch had a theme and an upgrade ladder but no twist; the hook was asked for only
  after the owner's doubt.
- **Rule:** the hook test comes before any prototype; no hook, no prototype
  ([[Design Process#Before the plan: the cheap checks]]).
- **Example:** SailHome, 2026-12-02.
