---
tags: [genre, stealth]
---
# Stealth and Hide

Games where the player's job is to stay unseen: hide from a seeker (a player or an NPC), slip
past patrols, and last as long as possible. The number that goes up is **time survived**: rounds
won, nights lasted, a streak kept alive.

We haven't shipped one yet. Claims marked (research) come from game pages, trackers, guide
sites and press (2026-12-02); treat them as starting values to test.

Compare with the others in [[Genre Index]]; per-genre feature defaults are in
[[Genre Feature Checklist]].

## Subgenres
| Kind | What it is |
|---|---|
| **Classic hide and seek** | Rounds: hiders scatter, one or more seekers hunt, the last one found wins |
| **Asymmetric seeker vs survivors** | One player is the hunter; survivors do objectives (hack, escape) and rescue caught teammates |
| **Co-op monster-avoid run** | A team moves room to room; NPC monsters punish noise, light or line of sight |
| **Store or building survival** | A huge building; grab shelf items, wall off a base, survive the hostile staff at night; usually endless |
| **Stealth with a steal layer** | A persistent hideout per player and a shared day/night clock; a streak is the "how long" number; players can steal from or tip off rivals |

Store genre: usually Survival or Party & Casual -> Hide and Seek; horror variants go to Horror
([[Game Details Form]]).

## Reference games (mechanics only)
| Game | CCU now / peak, visits (2026-12-02) | Mechanic worth noting |
|---|---|---|
| 3008 (infinite furniture store) | ~7.6K / 68K-104K (trackers disagree), 3.4B | Grab items, wall off a base, survive shifts of hostile staff; 16 a server; sells almost nothing (passes 8-12 R$) |
| Survive Overnight in a Mega Store | ~4K / 29K-32K (conflicting dates), 679M | Day: collect, build a fort, find weapons; night: staff hunt; no ending; down ~15% in 30 days |
| Forsaken | 37K / 1.2M, 6B | Asymmetric killer vs survivors; shop between rounds; sells XP boosts, currency, "Killer Chance" |
| Flee the Facility | not retrieved | Survivors hack computers then open an exit; caught players wait in pods for a rescue |
| Doors | peak 270K, 7.6B | Co-op room run with monsters; soft currency plus Robux packs and revives |
| Mega Hide and Seek | 1.8K / 20K, 555M | Classic rounds; far smaller than the asymmetric games |
| Steal a Brainrot (steal layer) | peak ~25M (Oct 2025), est. $64M spent | 8 bases a server; units earn in your base; others carry them off |

Numbers are (research) and conflict between trackers; recheck before quoting them anywhere.

**The gap (research):** the niche store games are endless survival-crafting with weapons and
mobs. None has a closing time, a pure don't-get-caught night, a morning reveal, or steal and
snitch PvP. Clones of 3008 that added no new hook have no players.

## The loop
1. **Scout** while it's safe (the day, the pre-round): learn routes, grab loot.
2. **Hide** before the threat arrives (closing time, the seeker's release).
3. **Survive the sweep:** stay out of sight, read the patrol, move when it turns away.
4. **Risk a run** out of cover for something valuable, and get back.
5. **Bank** at the end (morning, the round's end): survived = reward and streak +1; caught =
   out until the next round.
6. **Spend** on the hideout, gear and cosmetics; go again with more at stake.

## Design rules
- **Catches are never instant.** A seeker NPC has a visible vision cone and a suspicion meter:
  "?" while it's filling (the player can still break line of sight), "!" when it's full and the
  chase starts. Instant catches read as bugs.
- **...but the meter scales steeply with distance.** At the cone's far edge it creeps (a few
  seconds to fill); point blank in front of the seeker it fills almost at once, and a "!" at arm's
  length is a catch on the spot, with no chase to outrun. A gentle, near-linear curve lets
  players walk right past a seeker's face, which kills the tension. Use a power curve on
  distance (power 4-6), not a straight line, and keep the leniency for the edge of the cone.

> Example (RetailHideout): the first prototype filled 1.6x faster point blank than at the edge,
> and the owner slipped past guards' faces at Gate A. The fix: x12.5 point blank falling with
> power 6 to x0.2 at 28 studs (about 0.2 s to fill at 3 studs, 6 s at the edge), and an
> instant catch within 4 studs. See [[RetailHideout]].
- **A chase is escaped by breaking line of sight, not by out-running.** Make the seeker only a
  little slower than the player's sprint (about 90%) and chase for several seconds, so walking
  away gets you caught and a straight sprint barely works; corners, hide spots it didn't see you
  enter and home are the way out. A seeker much slower than the sprint makes "!" harmless.
  Harsher chases raise the caught rate: buy it back at the cone's far edge, never point blank.

> Example (RetailHideout): guards chased at 18 against a 22 sprint for 6 s and the owner just
> ran off. Now 20 for 8 s; the far-edge fill was slowed (x0.5 -> x0.2) to keep a new player's
> caught rate at about 28% of nights.
- **Noise is a mechanic:** running makes noise rings that NPCs hear; sneaking is slow and quiet.
- **Patrols are readable:** fixed routes with small variations, a flashlight or cone, footsteps.
  Learning a route is the skill.
- **The threat shows up within seconds** of a phase starting, and the player can see it
  ([[Core Loop and Session Design]]: nothing happening for 15 s = broken).
- **Caught = escorted out,** no violence: the seeker walks the player to the exit or a "caught"
  room. That keeps the rating Minimal or Mild; creepy or horror seekers push it up
  ([[Content Rating]]).
- **Give the session an end:** a morning, a round end, a reveal with stats and close calls.
  Endless survival has no moment to feel progress and no natural session end.
- **Risk scales reward:** loot far from cover pays more; a longer streak multiplies earnings, so
  there is always something to lose.

## The steal layer (a module to mix in)
How stealing between players works in the steal reference (research), plus the anti-grief
patterns that keep it fun:

| Pattern | How it works |
|---|---|
| Timed base lock | A lock on join (30 s in the reference) and a re-lock (60 s, longer at higher prestige or VIP) |
| The carrier is hunted | Carrying slows the thief, disables their items, and alerts the owner |
| One tag returns it | A single hit (or tag) on the carrier sends the item back home |
| Value-scaled targets | Rewards scale with the victim's value, so leaders are targets and new players aren't worth it |
| New-player protection | A shield for a first window (time or nights) before anyone can steal from you |
| No offline theft | The base leaves the server with its owner; nothing is stolen while away |

Tip-off ("snitch") variants follow the same rules: the snitch has to be in the open to do it,
pays off only on a valuable target, and can be caught doing it.

**Steal rules that a security review found holes in** (the server checks are in
[[Security and Exploits]]):
- **"You can always get out" is for walking, not stealing.** A door rule that lets anyone leave a
  locked base must not make the locked slots stealable from inside: a locked or shielded owner's
  slots are unstealable, inside or out. Re-run the whole steal test when the hold starts, on every
  tick of it and when it completes.
- **Give-back never creates an item.** Returning a stolen item only clears its "away" mark, and
  only if the owner's save still holds it; if not, do nothing (and log it).
- **End every carry of a leaving owner synchronously,** in the owner-removed hook, not on the next
  tick, or a rejoining owner plus the thief's copy is a duplicate.
- **Cap how fast a thief can travel:** a server movement check with a displacement budget per
  sample (the fastest legit speed x 1.25, plus a burst allowance for lag), a whitelist for the
  server's own teleports, and on a violation pull back and return the item.
- **A stolen item counts only after a minimum carry time and distance,** so teleports and
  adjacent-base tricks pay nothing.
- **Two separate saves for one transfer can still duplicate on a crash** between the two writes.
  Without a transactional save, document the risk instead of hiding it.
- **Tip-off bounties pay only on a real loss:** hold the payout through any revive window (a free
  "slip away" streak save), pay once per (snitch, victim) pair per round, take the victim's
  multipliers out of the figure, and pay nothing for a chase already under way. Otherwise two
  friends farm it: one tips, the other is "caught" and revives for free.
> Example (RetailHideout): M2's two security reviews, 2026-12-02 ([[RetailHideout]]).

Why it works (research): loss aversion with a rescue chance; the thief becomes the hunted;
escalating stakes as items get rarer; timer tension around locks; social stories that become
clips.

## Systems checklist (MVP defaults)
| System | MVP default |
|---|---|
| Seeker NPCs with cones, suspicion meter and patrols | MVP |
| Sneak / run with noise | MVP |
| Phase clock (day/night or pre-round/round) shown on the HUD | MVP |
| Hiding spots and a buildable hideout | MVP for building and steal variants; hiding spots only for classic |
| Caught flow (escorted out, spectate or wait, return next phase) | MVP |
| Streak or rounds-survived counter | MVP: the "how long" number, on the HUD and a leaderboard |
| Hideout save (placed items, rebuilt on join) | MVP for persistent variants ([[Data Saving]]) |
| Steal / snitch layer | Optional; MVP only when PvP is the hook, with every anti-grief pattern above |
| Morning or round reveal (stats, close calls) | MVP |
| Leaderboards | MVP: best streak, total time survived, Top Spenders ([[Leaderboards]]) |
| Daily reward, spin, events | Post-launch ([[Retention and Live-ops]]) |

## Pacing targets
Starting values to test, not research:

| Target | Window |
|---|---|
| First loot | within 15 s |
| First close call | in the first night or round |
| Day (scout) phase | 60-90 s |
| Night (threat) phase | 4-6 min |
| First upgrade | within 2 min |

## Monetization
What sells in the reference games (research): XP and currency boosts, role-chance boosts
("Killer Chance"), skins and emotes, paid tools and server luck boosts (steal games), cash packs,
VIP. The niche store games sell almost nothing, which leaves room.

The vault's rules on top ([[Monetization and Pricing]], [[Monetization by Genre]],
[[Policy and Safety]]):
- **A streak save** on the caught screen, priced like a revive ladder (rising per use, a short
  real countdown, a free first one if the design allows).
- **No paid random items without odds.** A luck boost changes odds, so the shown odds must update
  while it's active.
- **No purchase directly decides a PvP contest** (who wins a tag or a chase). Income, slots,
  cosmetics and convenience are fine.
- **Don't sell an escape from a lock or a catch that another player caused** as the main
  pressure point: press called paying to escape a lock a cruel way to squeeze kids (research).
- Prices end in 9, a cheap first buy, the top-up on every darkened buy.

## Retention
- The hideout and the streak are the reasons to come back; a broken streak is a reason to try
  again at once.
- Events change the building (a holiday sale, a new department) and the seekers.
- Friends: co-op hiding and shared bases fit; a stat friend boost doesn't fit PvP variants.

## Camera and controls
Free 3D third person by default ([[Camera and Controls]]). A big sneak (crouch) toggle on touch,
clear of the thumbstick and jump zones; Shift or C on keyboard. Peeking around cover works
better than a first-person lock.

## Engineering notes
- **Seekers are server-authoritative NPCs:** PathfindingService on waypoint patrols; line-of-sight
  raycasts on the server at a few Hz; the detection maths (cone, distance, light, noise,
  suspicion fill) in a **shared pure module**, so the Lune bot and the HTML prototype run the
  same rules ([[Architecture]], [[Testing]]).
- The client only draws the cones, meters and footsteps.
- Carried items, steals, tags and catches are validated on the server ([[Security and Exploits]]).
- Persistent hideouts save as a list of placed item ids and positions and rebuild on join;
  hideout plots = server size.
- **Darkness costs on phones:** many dynamic lights and shadows are expensive. Fake the night with
  lighting settings and a few lights near the player ([[Performance and Mobile]]).

## Server size
About 8 hideouts a server for persistent and steal variants (the steal reference uses 8 bases,
research). Round hide and seek: 8-16 (3008 runs 16, research). Round games need full servers to
be fun, which is hard for a new game with few players.

## Build order
1. One seeker with a cone, a suspicion meter and a patrol; sneak and run with noise; a caught flow.
2. The phase clock and the end-of-phase reveal.
3. Loot and the hideout (or hiding spots), saved and rebuilt.
4. The streak, the multiplier stack, the pacing bot ([[Economy and Balance]]).
5. The steal or snitch layer with every anti-grief pattern, if the design has it.
6. Store (passes, the streak save, the top-up), leaderboards, retention.

## Risks
- Darkness and phones: unreadable screens and lighting cost.
- Griefing in PvP variants: test every anti-grief pattern with two accounts.
- An endless loop with no ending: no moment of progress, players drift off.
- Round games that need full servers.
- Horror creep raising the rating ([[Content Rating]]).
- A clone with no new hook: the niche's clones are empty.
