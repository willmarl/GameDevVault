---
tags: [design]
---
# Progression Systems

The systems that make a player stronger, richer or more decorated over time. Pick the ones the
genre needs ([[Genre Feature Checklist]]); every one feeds the same multiplier stack and is
paced by the test bots ([[Economy and Balance]]).

| System | What it is | Typical genres |
|---|---|---|
| Tier ladder | Buy the next tool, vehicle, weapon or machine | simulator, tycoon, TD |
| Prestige (rebirth) | Reset run progress for a permanent bonus | incremental simulator, idle |
| Levels | XP from the verb; milestones unlock things | most |
| Worlds / zones | A new area that continues the curve | simulator, obby, tycoon |
| Meta shop | Permanent upgrades bought between runs | roguelite, TD |
| Unlocks | Goals that open weapons, characters, modes | roguelite, shooter |
| Account level | A cosmetic level across all play | any game with runs or matches |
| Tech tree | Many small upgrades on a map | only when there are many small upgrades |
| Collectibles | Pets, hats, trails with multipliers or looks | simulator, roguelite |

## Tier ladders
- **Each tier changes how the game plays,** not only a multiplier: a new move, a shortcut or a
  place the last tier couldn't reach. A ladder of x2, x3, x5 is a price list.
- **Bought in order.** Each state is unmistakable: locked, next you can buy, owned, equipped
  (for example red, yellow, blue, green).
- **Buying is instant,** no dwell or debounce: a rich player rolls across the row and buys all.
- An **"Equip Best"** control so nobody equips a lower tier by accident.
- Physical pads or display stands in the hub can sell tiers: step on one to buy and equip, or
  equip if owned. Then no HUD button is needed for equipping.
- Display and shop models are built by the same builder as the equipped item, so a display
  never shows an older look ([[Juice and Feel]]).
- Exclusive items (a day-7 reward, a limited item, a Robux item) are re-equipped from an
  inventory tab, never from a new HUD button.
- A later world's ladder starts fresh: its first tier doesn't need the whole previous ladder.

## Prestige (rebirth and similar resets)
- **The first reset is cheap** and taught by the guide, so everyone learns it in minutes
  ([[Onboarding and First Minute]]).
- A button with a Before -> After window. Say exactly what resets and what stays.
- The step to each next reset is smooth (no 10x jump between rungs), then a rounded formula.
- A level cap per reset is a clean way to make the reset matter: resetting raises the cap.
- Genre details (what resets, what's kept, the first cost): [[Incremental Simulator]].

## Levels
- XP from the core verb.
- **Derive level milestones from the pacing targets**, not by feel: a list like 10, 20, 35,
  45, 55, 75 reads as arbitrary.
- Extra tools or slots at milestones are capped (for example up to 7).
- Show an **all-time stat** (the sum across every reset) in the HUD, so a reset never makes
  progress look lost.

## Worlds and zones
- A portal opens a world-select window with room for the next world.
- A later world continues the difficulty curve and pays more per minute.
- Going back to an earlier world as an overpowered "victory lap" is fine, but an earlier world
  must never out-earn a later one per minute.
- Hub copies and layout: [[World and Level Layout]].

## Meta shop (between runs)
- A list (or a building, like a barn) of permanent upgrades with rising costs, bought with the
  run currency.
- The run currency banks on every run end: a death, a win (often x2), time running out,
  leaving, a server shutdown ([[Data Saving]]).
- Price it so one good run buys a visible step, and so a fresh save can't reach the end
  ([[Economy and Balance]]).
- A darkened buy offers a top-up when the game sells that currency ([[Monetization and Pricing]]).

## Unlocks
- Goals unlock content: "reach Lv 7 with X", "survive 10:00", kill counts, "win a match".
- A Collection window shows every goal and its progress.
- A currency or Robux skip is fine, but never Robux-only.
- A few things unlocked at the start; the rest by goals.

## Characters and loadouts
Roblox can't swap a player's avatar, so a "character" is a hat or gear piece that others can
see. Each gives a starter weapon or perk and is unlocked by a goal or bought. Head gear replaces
avatar hats only ([[Owner Preferences#Taste: look and feel]]).

## Account level
For games with runs or matches, a level across all play:
- **Cosmetic plus rewards, no stat bonus.** It keeps PVP fair and keeps upgrades and the shop
  worth buying.
- XP from every run, mostly from time played (about 90% from time survived, small parts from kills and
  pickups), because time barely grows with power while kills do. Then "a level takes N runs"
  holds for everyone.
- A badge over the head, a bar near the main currency, rewards every few levels (currency,
  chests, eggs, unlocks).
- Old saves get back-pay, estimated low.
- A "Top Level" board can take one leaderboard slot ([[Leaderboards]]).

## Tech trees
- Only when the game has many small upgrades; otherwise ladders.
- Keep each node one plain effect, all buyable eventually, no respec.
- A hex map with one niche per direction worked well.
- Full screen, with a close X beside its header ([[UI and HUD Rules]]).
- **Select, then read, then buy.** Clicking or tapping a node selects it and fills a detail panel on
  the right: name, what it does in game words, current -> next, cost, and the BUY button (the
  top-up when short). Buying straight from a hover or a tiny tooltip is not enough.
- **The automation path leaves the root first.** In an automation game the first cheap node on the
  tree is the first helper ("Gatherer bot"), and the branch reads as "your hands, then bots take
  over". Players who can't find how to get bots stall on the hand loop.
  > Example (ScrapSpire, 2026-12-16): the owner: "when i click right menu appears showing more
  > detail about it"; "idk how to get [bots], upgrade menu does poor job of intuitively showing
  > automation path / like maybe first upgrade is get 1 bot" ([[ScrapSpire]]).

## Collectibles
Pets, hats, trails: an inventory grid, a combined-multiplier readout, odds shown on any roll,
pity on random rolls ([[UI and HUD Rules]], [[Retention and Live-ops]]).

> Example (DigPower): an Excavator Yard of pads, a rebirth from 10 wins at a Level 10 cap, up to
> 7 arms at levels, World 2 through a portal. See [[Incremental Simulator]] and [[DigPower]].
>
> Example (HarvestHex): the Barn meta shop, hats as characters, Grain eggs for pets, unlock goals
> and the Farmer Level account level. See [[Roguelite Survivors]] and [[HarvestHex]].
