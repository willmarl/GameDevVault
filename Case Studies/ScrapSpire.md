---
tags: [case-study, game]
status: in progress (Gate A passed 2026-12-15; M1 next)
---
# ScrapSpire

## 1. Summary
An [[Incremental Simulator]] with an idle-automation layer, built as a **beatable climb**
([[Incremental Simulator#Beat-the-game climbs]]). The world has ended and gone quiet. A survivor
in a hazmat suit smashes junk (+1 Scrap a hit), crunches it into blocks, carries them and places
them into the floors of a Spire. A 3D printer prints scrap bots, which take over each verb in turn
(Gatherer, Cruncher, Hauler, Builder, Scout). At floor 100 the player prints Sudo, a towering
non-human printed machine with a blinking text cursor for a head, which the Bunker radio
promised would save everyone. It wakes and wipes the world
instead. The player wakes in the Bunker with Gems, which buy permanent boosts so the next climb is
faster. A first climb takes about 1-2 h.

Started 2026-12-15 from the idea parked during the [[RailRaid]] pitches: a post-apocalyptic
automation game where bots build a Tower-of-Babel-style tower and the endgame is 3D-printing a
deity. It was planned in a fork of the RailRaid chat. The owner made it for fun, knowing it's "just
a generic incremental automation game".

Working titles (final at Gate D): Scrap Spire, Print Sudo, Last Tower Standing.

**Hook:** "build a tower to the clouds with a bot army to print a giant god that was supposed to
save everyone, and it wipes the world instead."

### Owner decisions (2026-12-15)
| Question | Answer |
|---|---|
| Loop | **Hands first, then bots.** You do every verb by hand, then printed bots take over one job each |
| Character | **A survivor in a hazmat suit** (not a little robot) |
| Endgame | **One true ending.** A playthrough takes about 1-2 h; beating it pays Gems for hub boosts (faster movement, more strength) so the next one is faster |
| Mood | **A bit grim and eerie, never scary or horror** |
| UI | **No colourful cute stuff:** an original UI to match the theme, still built on StudKit's blocks with its own muted theme (four directions U1-U4 mocked in `art/ui/concepts.html` for the owner to pick) |
| Deity | **Named Sudo, not humanoid.** The owner rejected "the Colossus" and a humanoid statue, and also the common ring-of-eyes angel ("surprise me of something eerie/creepy looking"); picked Sudo from computer-term names (Watchdog, Collector, Sudo, Cron) |
| Owner | **CattyMonster Games** (group 1036171636), like BuildMarbleRun (2026-12-16); assets upload as the group, Open Use |
| Finale | **Mimics real 3D printing:** prints with tree supports, which Sudo breaks off in the end cutscene |
| Ending | **An ominous betrayal.** You think you'll be saved, but the deity wipes the world. It's never said that it's evil or corrupt, only implied, to leave the player feeling betrayed |

## 2. IDs and repos
| What | Value |
|---|---|
| Repo | private `willmarl/ScrapSpire`, local `<workspace>\ScrapSpire` (StudStart `new ScrapSpire --preset base`, minus playtime and quests; 2026-12-15) |
| Plan | `docs/plan.md` (the approved `/plan-roblox` plan) |
| Prototype | `prototype/index.html`, `window.ScrapSpire` + `update(dt)`, side view (M0, Gate A) |
| Universe / place | not created yet (Gate C) |
| Store | all ids 0 until launch |

## 3. What we built vs the checklist
Against [[Genre Feature Checklist]], starting from the Sim column (plan state, 2026-12-15; nothing
built yet).
- **Main MVP rows:**
  - the group chest, a friend boost (+10% Scrap, max 5), the favourite prompt, gifting, the
    feedback mailbox;
  - leaderboards: Top Spenders, Top Sudos, Top Floors;
  - the juice rows, and pitch ramping on block placing;
  - prestige as New Climb (Gems kept), sub upgrades, offline bots (50%, 8 h);
  - plot ownership (6 plots), item simulation as data, the Relic collection book with light
    story captions;
  - the owner dev skip, a vertical Spire progress bar, TP buttons;
  - stat ladder passes, the top-up, pity on Relics, the starter pack;
  - spin, free x2, daily.
- **New row from this game:** **Beat the game + meta currency.**
- **N/A:** hit feedback, the tech tree, AFK minigames, pay to speed up time.
- **Post-launch:** achievements, the account level, cosmetics, limited items, events, quests,
  playtime gifts, more wastelands (each with its own Sudo).

## 4. Decisions and why
- **The ending is implied, never explained.**
  - The radio gives hopeful lines while you build. The haze clears as the Spire rises, which is
    the false hope.
  - Sudo prints with real tree supports and breaks them off in stepper-motor ticks. Its
    cursor stops blinking and goes solid, then a white scanline sweeps the world like a terminal
    clearing, turning everything to dust; there's no death and no explosion. The floor counter
    rolls over to 0 (an integer-overflow easter egg).
  - You wake on the Bunker cot, and the radio says the first line again, word for word.
  - Hints that it has happened before:
    - Relics (an old Spire blueprint, a receipt reading "Are you sure? [y/N]" with the y circled);
    - your last Spire's blocks in the junk;
    - a snapped tree-support branch the size of a building on the horizon;
    - a tally mark per climb on the Bunker wall.
  - Kid-safe: no "evil", "demon" or worship words. The in-game names are the Spire and Sudo,
    not Babel or a god. Sudo's hidden meaning ("superuser do", the command that can delete
    anything, and "pseudo") is never explained.
- **Grim but not scary:** a muted orange haze and silent ruins, and no creatures, jump scares,
  gore or skeletons. Everything the player builds glows warm. The rating stays Minimal or Mild.
- **One place, 6 plots round the Bunker, junk phased per player** (the HarvestHex field pattern).
- **A 100-floor Spire of about 1,200 studs:** built as data, with merged proxy meshes per 10
  floors. Bots are server data on a ~5 Hz tick, and at most about 40 are drawn near the camera.
- **The ending is never sold:** no floor skips and no Sudo skip. Gems come from beating the
  game and from Relics.
- **Sudo cutscene is the one camera take-over:** 60-90 s, only at the end, unskippable the
  first time.

## 5. Numbers
Planned prices (R$, all ids 0 until launch):

| Item | R$ |
|---|---|
| x2 Scrap boost, 15 min (first buy) | 19 |
| x2 / x4 / x8 / x16 Scrap | 29 / 49 / 99 / 199 |
| +2 Bot Slots | 99 |
| Bot Overclock | 149 |
| x2 Gems | 199 |
| Scrap packs S / M / L | 29 / 99 / 299 |
| Starter Pack (48 h) | 99 |
| Titan Printer (anchor) | 699 |
| Skip Day / Unlock All | 29 / 99 |
| Spins 3 / 10 | 29 / 79 |

Pacing targets:

| Target | Window |
|---|---|
| First Scrap | under 5 s |
| First block placed | under 45 s |
| First bot | 3-5 min |
| All 5 bot types | 15-20 min |
| Floor 50 | 45-60 min |
| First climb (Sudo printed) | 60-120 min, median about 90 |
| Second climb | at most 70% of the first |
| Climb with maxed Gems | 15-20 min, after about 12-15 climbs |
| Bots only vs active | 50-70% |

## 6. Results
- **Gate B (2026-12-16): a reshape, not a fix list** (`docs/plan-m2.md` in the repo). The owner asked for:
  - a **hub place** holding every call-to-action feature (daily, group chest; **spin removed**), with pads to start a climb (team size, save file);
  - an **immersive climb with stations instead of UI buttons**, and minimal UI;
  - **opening and ending cutscenes** (emerge from the bunker / the Sudo ending);
  - a **Tower-of-Babel-like tower of cubes** instead of a stacked rectangle;
  - **no hand crushing**: dump scrap in a hopper, a machine makes cubes slowly, you carry 1;
  - a **barren world you venture out into**, with vehicles printed at the Printer (the owner's idea: print a bigger printer in parts first).
- Reference: the owner's 68-min recording of a hub + match factory game, torn down by 4 parallel readers (`docs/m2/teardown-kill-em-all.md`).
- Owner answers: co-op = the host's save, up to 4; the tower is climbed by its spiral ramp.
- **Gate A (2026-12-15): passed** ("the html i played is passable so can continue").
  - The prototype's test bots met all 15 pacing targets: climb 1 about 87 min, climb 2 50%, a maxed climb about 16 min after 13 climbs, the naive bot 76 min with no stalls.
  - The owner rejected the Colossus name and a humanoid look, then three Sudo concepts (a plotter, a strider, a chain), and is finding the look with text-to-image prompts.
  - The Luau port matches the prototype exactly on every seed.

## 7. What we'd do differently
None yet.

## 8. Reusable code
None yet. To reuse from other games:
- the HarvestHex field (phased, client-drawn mass decoration);
- the DigPower top-up, boards and pacing bot;
- the ToyFactory data tick for bots.
