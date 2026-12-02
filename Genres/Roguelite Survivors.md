---
tags: [genre, roguelite]
---
# Roguelite Survivors

A Vampire-Survivors-style roguelite: the player only moves, the weapons fire on their own, and a
horde grows over a timed run. Each level-up offers 1 of 3 cards (a new weapon, a passive or a
level). The run ends in death or a boss; between runs a meta shop sells permanent upgrades.

Pick this genre when the fun is building a loadout under pressure and surviving a little longer
each run. Compare with the others in [[Genre Index]]; the per-genre feature defaults are in
[[Genre Feature Checklist]].

## The loop
1. **Move.** Weapons swing, orbit or fire by themselves. No aiming.
2. **Kill and collect.** Foes and the field drop XP and the run currency.
3. **Level up:** pick 1 of 3 cards. Rerolls and banish on the card screen.
4. **Build:** a run holds a fixed number of weapon and passive slots (6 + 6 is the genre norm).
   A maxed weapon plus its partner passive evolves.
5. **Survive the clock.** Foes, elites and events toughen on a script. At the end a boss comes.
6. **Bank** the run currency on death, a win, time's up, leaving or a shutdown.
7. **Spend it in the meta shop** on permanent upgrades, characters and pets. Run again.

## The roster
- **Big enough that runs differ:** 15+ weapons and 12+ passives, so a run's 6 + 6 varies.
  Only a few are unlocked at the start.
  > Example (HarvestHex): it launched with 6 weapons, so every run had the same 6 and felt the
  > same. M5 grew it to 16 weapons, 14 passives and 16 evolutions ([[HarvestHex]]).
- **Evolutions:** a weapon at max level, plus its partner passive at any level, plus a chest
  opened after about a third of the run, becomes an evolved weapon in the same slot (the passive
  stays). An evolution is clearly stronger (about 2x its base at max) and changes the look:
  bigger, a new accent colour, an extra effect, not a recolour. Show the recipe on the level-up
  card, an "EVOLVE READY" tag on the card and the chest, and every recipe in a Collection window.
- **Unlock goals** in the Vampire Survivors style: "reach Lv 7 with X", "survive 10:00",
  "defeat 2,000 crows", "evolve any weapon". A goal is met on the server and saved; the toast
  says "UNLOCKED: X!". Only unlocked items enter the card pool.
- **Robux can skip a goal, never replace it:** every unlock can still be earned in play.
  Tier the skip by goal difficulty (e.g. R$ 29 / 49 / 99). The server saves which item the
  player chose, then prompts the product, and the receipt unlocks it.
- **A Collection window:** tabs for weapons, passives, evolutions and characters. Locked = a dark
  silhouette and a lock; unlocked = full colour. Tapping shows the effect, the goal with a
  progress bar and the skip buttons. A nav badge counts unseen unlocks.
- **Every weapon looks distinct:** its own silhouette and primary colour (no two within ~25 deg
  of hue), a trail and a hit effect. Never a white glow rectangle ([[Juice and Feel]]).
- **Balance targets for new weapons:** base weapons at max within ~25% of each other for clear
  speed; evolutions about 2x their base. Measure with a bench script, not by feel.

## Run length and modes
- A run past ~10 min gets **length modes** picked on the start pad (e.g. 5 / 10 / 20 / 30 min).
  Kids may not sit through 30 minutes.
- **Longer pays more,** and a **reward table beside the picker** shows what each mode pays.
  > Example (HarvestHex): survival pays x1 / x1.25 / x1.5 / x2; beating the boss adds 500 /
  > 2,000 / 8,000 / 25,000 currency, spins, an egg, and an exclusive hat in the longest mode.
- Compress one script rather than writing four: run the director on scaled minutes
  (`m_eff = m * 30 / len`) and scale XP per pickup by `(30/len)^0.5`. Check that an evolution is
  reachable in every mode but the shortest.
- Best times and boards are per mode, so a short win can't beat a long best time.

## The boss
- **Near impossible on purpose** (the genre's Reaper). If it ever falls, more spawn, one more
  each wave. A timer ends the match (e.g. the mode length + a sixth).
- **It must arrive visibly, be fast, hit hard and hunt one player at a time.** Fifteen seconds of
  nothing after the portal opens feels broken. A pattern that works: it appears just off-screen
  beside its target, stands 1 s (a banner, a sting, a red edge arrow pointing at it, no contact
  damage that second), then runs at ~1.3x the fastest player's speed. Two hits kill. When the
  target dies or leaves, it hunts the next nearest player.
- **One shared boss** in multiplayer, its HP scaled by the players it can hunt.
- **About 15 s of grace** after the portal opens before it rises.
- Tune with the bots: seconds from the rise to the first death, per meta level. Every group
  should die within ~30 s; only the highest meta fells one, rarely.
- The boss needs the owner-only dev skip to the end game so it can be tested on a phone: see
  [[Testing]].

## Meta progression
General rules in [[Progression Systems]]. For this genre:
- **A meta shop** (permanent upgrades bought with banked currency) is the long-term ladder.
- **Characters as hats:** Roblox can't swap avatars cheaply, so a hat is the character: a starter
  weapon, a perk, an unlock goal or a currency price, visible to other players. Game hats replace
  avatar hats only and keep the hair.
- **Pets** from eggs bought with the run currency (odds shown). Selling eggs for Robux makes them
  paid random items ([[Policy and Safety]]).
- **An account level** from every run: cosmetic plus rewards, no stat bonus, so PVP stays fair
  and the meta shop keeps its value. Base its XP mostly on time survived, so "a level takes N
  runs" holds as the meta grows.
- **An always-up number** gives the "+1" hook: a lifetime count (stalks cut, foes felled) that
  only grows. A tiny log-scaled bonus from it is optional.

## Pacing targets
The method is in [[Economy and Balance]]. Targets for this genre (from the case study):

| Target | Window |
|---|---|
| Naive bot (follows only the on-screen guidance), fresh save | median death 2:00 - 4:00 |
| Kiting bot, fresh save, full run | 0-1 of 10 seeds reach the boss |
| Kiting bot, mid meta | roughly half reach the boss |
| Kiting bot, high meta | all reach it; the boss still wins |
| Run level at the portal | ~22 (5 min), ~30 (10 min), ~40 (20-30 min) |
| Account level | level 2 after any first run, level 5 by run 3, then ~1 level per run |
| Meta shop maxed | 30-60 matches with no passes |

- **5+ seeds per verdict;** report the spread, not one run (one seed can swing 10-31 min).
- **Check the foe cap before tuning curves.** If the cap is already full for a strong build,
  tougher foes can't add pressure; change the cap or the foe mix (and count Parts per foe for
  phones, [[Performance and Mobile]]).
- **No paid item may let a fresh save win.** A x2 XP pass took a fresh save to the boss in 2 of 3
  runs; x1.5 matched a mid meta build.

## Multiplayer shape
Technique in [[Multiplayer and Places]]. The shape that worked:
- **A hub place and a match place** in one game. The hub holds the meta shop, characters, pets
  and the start pads.
- **Start pads:** the first player on a pad (the host) picks the lobby size (1-6), the mode and
  PVP (off by default), then presses Start now or waits out a countdown. Everyone on the pad goes
  to a reserved match server together.
- **Solo means playing alone, like the genre.** No AI bot players in the MVP. (Test bots that
  measure balance are a different thing: call them "test bots, never in the game" to the owner.)
- **Loot** to whoever grabs it first; **kill credit** to the killer.
- **PVP is secondary and opt-in.** A safe zone per player (safe from players only), a flag that
  lingers a few seconds after leaving it, a PVP death that costs part of the run currency rather
  than the run. Soften meta and Robux power in PVP (e.g. to its square root).
- **Reserve the centre** of an arena map for the PVP and boss moment: nothing else spawns there.
- **Level-up cards pause a solo run.** In multiplayer, try a stasis bubble instead (the player and
  foes within a radius freeze for ~3 s while the cards are up).
- **A dead player may spectate** the rest of the match.

## Field and world
- **The field is packed to the brim** (the general rule is in [[World and Level Layout]]).
  > Example (HarvestHex): wheat as one full block per 2.2-stud grid square, no ground showing
  > until a weapon carves it ("pixel art you cut"), a cut path on contrasting soil, the "tractor
  > plowing through wheat" feel. Sparse sticks over bare soil hid the cut path.
- **Only weapons break the field;** foes don't mow it.
- **Mass decoration renders on the client only,** only what the camera sees, from a shared seed.
  The server holds bits and does the cut maths ([[Performance and Mobile]]).
- The field toughens with the clock (new crop tiers at set minutes); special cells pay more.

## HUD and UI
General rules: [[UI and HUD Rules]]. For this genre:
- **Show the run loadout:** every weapon and passive slot with its level.
- **A minimap** (in the match, not the hub) on a large roaming map: the player's facing, the home
  cell labelled HOME, other players; no foes. A HOME edge arrow when far from home. Tap to
  enlarge; no hotkey.
- **The death screen:** a stats panel with Spectate, Back to Hub and a paid Revive.
- **Stack "+N" pop-ups in one column** (currency on top, XP below, a small gap), never side by
  side. The XP icon is a cartoony "XP" badge, not an abstract gem.
- **The hub shows the selected character** (right-centre), so the hub doesn't look naked.
- Slow buttons (To Hub, Start now) show a spinner at once and ignore repeat presses until the
  teleport finishes or fails.

## Camera and controls
- **A fixed RTS-style tilt** (like StarCraft 2 or Warcraft 3), stated in the plan: this genre is
  built for a fixed view ([[Camera and Controls]]). The fixed view is also a fairness rule: the
  minimap shows nothing the camera wouldn't.
- **Instant turning:** a character whose weapons hit in front snaps to the move direction
  (Humanoid AutoRotate off). Roblox's default turn breaks kiting.

## Monetization
Rules: [[Monetization and Pricing]], [[Monetization by Genre]].

| Kind | Pattern |
|---|---|
| Passes | x2 / x4 run currency (cheaper per unit as it grows), XP +50% (not x2), Extra Card, pet slots and storage, an anchor (R$ 799) |
| Products | Revive 19 -> 39 -> 79 per run on the death screen with an ~8 s countdown ring; Head Start; XP Boost; 5 Rerolls as the cheap first buy (R$ 9); currency packs scaled |
| Unlock skips | Tiered by goal difficulty (29 / 49 / 99) |
| Offers | A one-time starter pack whose stated value is the true sum of its parts, for 48 h after the first run banks |
| Other | Premium x1.1 currency; a gift per pass |

A free Second Wind comes before the paid revive. No Robux button in trailer shots.

## Server, store page and trailer
- **Match server size = the lobby size** (up to 6). The hub can be bigger.
- **Store genre:** Survival -> None ("survive, escape or defeat something threatening them");
  RPG -> Action RPG is the alternative ([[Game Details Form]]).
- **Sub-places are named** "<Game>: Hub" and "<Game>: Match" so later games with a lobby don't
  clash.
- **Trailer:** turn off orbiting weapons and the HUD for cinematic shots (a boss entrance); show
  the far field as a flat slab or LOD so wide shots never look barren ([[Trailer]]).

## Build order
1. An HTML prototype with a headless bot; tune runs at fresh, mid and high meta.
2. Graybox match place: movement, the field, 3 weapons, data-only foes, cards, death screen.
3. The shared deterministic sim (server and bots run the same code), the boss, the portal, PVP.
4. The hub place, saves and banking, the trip by reserved server, characters, pets.
5. Store, art, sound, store page, analytics, phone.
6. Roster, evolutions, unlocks, modes and the dev skip (before launch if possible).

## Risks
- A thin roster: runs feel the same (fix before launch).
- Identical-looking weapons; overlapping pop-ups; a boss nobody sees.
- Long runs and kids' patience: ship the modes.
- Crowd cost on phones: Parts per foe, not triangles, drive the frame time.

Case study: [[HarvestHex]].
