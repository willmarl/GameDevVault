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
- **Guide each core mechanic once,** including the ones that come later (a prestige reset, a
  meta shop, a mode picker). A mechanic the guide skips is one most players never find.
- For a mechanic players miss, add a guide step plus a pulse (a glow ring on its button) until
  it has been used once.
- **Guide path:** small arrows on the ground following a bezier curve to the objective, hugging
  the ground (checked under 0.25 studs). Never a beacon pillar or one floating arrow.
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

## How to find onboarding holes
- **A naive test bot** that follows only the on-screen guidance and the most visible button logs
  every place it stalls for over 60 s. A scripted bot that "knows" to use a mechanic hides the
  hole ([[Economy and Balance]]).
- Read the live funnel in the first days: each guided step is a funnel step
  ([[Analytics and Data]]).

> Example (DigPower): the guide ended at the first vehicle upgrade. Live data showed 54% reached
> zone 3 but only 9% did the cheap first rebirth. The fix was a banner step ("Get 10 wins to
> Rebirth: x2 Strength! n/10", then "Rebirth now") and a pulsing Rebirth button until the first
> rebirth ([[DigPower]], [[Design and Balance Lessons]]).
>
> Example (HarvestHex): ground arrows lead from the Hub spawn to the match pads on a first visit;
> a top-centre Play button walks you to the nearest free pad ([[HarvestHex]]).
