---
tags: [design]
---
# Onboarding and First Minute

Players decide in the first minute. The job of onboarding: a reward within seconds, every core
mechanic shown once, then get out of the way.

## The first minute
1. Spawn into the action, not a menu. No start-up wait: a loading screen that waits for start-up
   can hold live players 10-15 s ([[Performance and Mobile]]).
2. **The first reward within about 15 s** (the genre page has its own window: first wins, first
   kill, first stage).
3. The first spend within about 2 minutes (the first upgrade, the first card).
4. The guide stops once the core loop has been done once. Don't keep guiding after that.

## Rules
- **Hand-hold from the very first second,** not only with hints once the player is already at
  the activity. A new player who doesn't know what to do leaves. From spawn: a path to the first
  action, one step at a time (each step names one thing to do), and an objective tracker that
  always shows the current step. Nothing is assumed known. The tracker is a small panel, not
  the banned top-centre "next goal" text below.
- **Guide each core mechanic once,** including the ones that come later (a prestige reset, a
  meta shop, a mode picker). A mechanic the guide skips is one most players never find.
- For a mechanic players miss, add a guide step plus a pulse (a glow ring on its button) until
  it has been used once.
- **Guide path:** one straight line of small chevrons on the ground from the player's feet to the
  objective, each chevron pointing at the goal (never a fixed world direction), hugging the
  ground (checked under 0.25 studs). Curve it only around a solid wall, and never through a
  sign, pad or prop. Copy a working arrow from a sibling game (DigPower's) rather than inventing
  one, and check it from behind the character before the owner sees it. Never a beacon pillar
  or one floating arrow.
  > Example (BuildMarbleRun, 2026-12-12): three owner notes on one arrow. The first pointed in a
  > fixed direction ("should point to goal"), the second "still look bad", the pathed one went
  > "jagged" and through the sign; a straight line of DigPower's chevrons was right.
- **Start with a little currency in front of the first shop, not a free strong item.** The
  tutorial's first step is the first purchase (the thing every later minute repeats); a free
  high-tier item skips that lesson and bends the early economy.
  > Example (BuildMarbleRun, 2026-12-12): the starter Xylophone was "too strong to give to every
  > new player"; now 100 Cash, spawn at the Toy Shop, buy, go to My Plot, place.
- **The first offer waits for the tutorial,** then opens a few seconds after it ends, and never
  over an open window or mode (build mode); if it must cover one, that window comes back when the
  offer closes ([[Monetization by Genre]]).
- A "Play" button can walk the player to the start point (re-aimed every 0.25 s, cancelled when
  they steer) instead of a world arrow, when the route is straight.
- **No top-centre "next goal" text** ("drive north"): it clutters and players ignore it.
- **An early free boost** (for example a free x2 of the main stat for 10 min after the first
  upgrade, shown in a modal) softens the early grind and teaches what the paid boost feels like.
- **Rewards never interrupt the tutorial.** Medals, achievements and gifts wait for a manual
  Claim ([[UI and HUD Rules]]).
- **Tooltips say what a thing does in game words** ("+10% Strength per friend in this server,
  up to 5"), not just "+10%".
- Returning players: open the daily reward window on join ([[Retention and Live-ops]]).
- **A guide step that can always happen must not block the steps after it.** If the next step
  is "recruit" and the player keeps failing it, the economy steps (bank, buy the first upgrade)
  never show. Let urgent steps cut in: bank when carried loot is worth losing, the first
  upgrade once it is affordable.
- **Give new players a window to finish the core action.** Rules that punish speed or mistakes
  (a fast touch that finishes the target, aggro from off-camera) cost a new player the very
  thing the guide is teaching. Switch them off until the first success or for the first minutes,
  then turn them back on.
- **Calm first screen:** show only what the first minute needs; reveal each side button when the
  player first needs it, with a short glow; hold pop-ups and invites (shop offers, events, races)
  until the first loop is done ([[UI and HUD Rules]]).
- **A loss must say why and what to do next:** a wreck screen that names the attacker and the
  lesson ("bank carried scrap at a gas station") on the first few losses.

- **Teach the title verb first, then the keys.** The guide's first steps are the thing the game
  is named for (SpiritDrift: drift) and the power keys, each completed only by really doing it (a
  burnout doesn't count as a drift). A naive playtest of SpiritDrift never learned to drift.

- **The guide ends, then comes back for automation.** The first guide teaches the hand loop once
  (gather, process, build, the first upgrade) and **stops after the first upgrade**, with a short
  "on your own now" line. It returns once, when the player can afford the first automation (the
  first bot), walks them through buying it and watching it work, then stops again. A guide that
  never ends reads as broken; one that never returns leaves automation undiscovered.
- **Every step points at a thing that exists and names the key.** "Gather at the printer" with an
  arrow to an empty spot (a station not built yet) and no prompt is a dead end. Each step says what
  to press (E, click, the phone button) and leads to a real, visible station.
  > Example (ScrapSpire, 2026-12-16): the owner's Gate A2 notes: "the onboarding is not going away.
  > should tell me to smash junk, make cube, place cube, and go to upgrade, and stop after upgrade";
  > "maybe onboard come back when have enough scrap to unlock 1st bot"; and a tip pointing "to some
  > random spot on floor" ([[ScrapSpire]]).

## How to find onboarding holes
- **A naive test bot** that follows only the on-screen guidance and the most visible button logs
  every place it stalls for over 60 s. A scripted bot that "knows" to use a mechanic hides the
  hole ([[Economy and Balance]]).
- Read the live funnel in the first days: each guided step is a funnel step
  ([[Analytics and Data]]).

> Example (SpiritDrift): a naive AI player on a fresh save recruited nothing in 15 min (its
> knockdowns were finished by its own car driving on), was wrecked 4 times by spirits it never
> saw, and the guide sat on "talk" so it never learned to bank or buy gear. Fixes: no ram finish
> and 12 s knockdowns until the first recruit, rookie grace from wild spirits, bank and gear
> steps that cut in, a HUD that reveals itself, pop-ups held until the first bank ([[SpiritDrift]]).

> Example (DigPower): the guide ended at the first vehicle upgrade. Live data showed 54% reached
> zone 3 but only 9% did the cheap first rebirth. The fix was a banner step ("Get 10 wins to
> Rebirth: x2 Strength! n/10", then "Rebirth now") and a pulsing Rebirth button until the first
> rebirth ([[DigPower]], [[Design and Balance Lessons]]).
>
> Example (DinoDig): at the first playtest the owner found the onboarding poor: no hand-holding at
> the very beginning of the game about what to do. The guide only hinted once the player was
> already digging; the fix starts it at spawn with a path to the first dig, one step at a time,
> and an objective tracker ([[DinoDig]]).
>
> Example (HarvestHex): ground arrows lead from the Hub spawn to the match pads on a first visit;
> a top-centre Play button walks you to the nearest free pad ([[HarvestHex]]).
