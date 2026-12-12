---
tags: [design, workflow]
---
# Design Process

How to make design choices fast without building things twice: show options, work from
references, prototype cheaply, scope MVP vs post-launch, then verify the real thing.
How to talk to the owner (one main chat, closed questions) is on [[Working with the Owner]].

## Show options, recommend one
| Kind | How to show it |
|---|---|
| Generated art | 4 images per prompt, several prompts, one contact sheet per kind (rows = prompts, columns = takes), named A1-A4 / T1-T4 so the answer can be "A1 T2" ([[Icons and Images]]) |
| UI concepts | Before building a screen in Roblox, mock 3-4 directions on one animated HTML/CSS page. Each sits in a 16:9 frame sized with container units (`cqw`) so it scales like a real screen, in the game's font and colours. Embed images as data URIs: the app's preview pane can't load relative paths. Build the pick once, in Luau |
| Sounds and music | Rank candidates with earshot, then offer 2-3 finalists; generate several themes and let the owner pick ([[Sound and Music]]) |
| Animation | An HTML motion-path page (smooth curves, timing) when a motion looks jagged |
| Maps | A Blender mockup; the agent reads the `.blend` export and builds to it ([[World and Level Layout]]) |

Rule: recommend one option and say why. Mixes are normal ("B's motion with A's tips").
Label options with letters and numbers so a short reply is unambiguous.

> Example (DigPower): the loading-screen concepts page was `art/loading/concepts.html`.

## Art direction first
- Give the look as named game aesthetics ("mechanical and cool, like Warcraft 3 humans and
  StarCraft 2 terrans") and make AI concept art before any model.
- Special events get their own strong themed brief (for example a space event in a
  StarCraft 2 / Warhammer 40k style), written down before the event's art.
- The house style (stud look, cartoon, bright lighting) is on [[Juice and Feel]].

## References
- **Look at every reference image, not a sample,** and read the folder structure: the folder
  names (menus, misc, full-screen UI) say where things sit on screen. Large teardowns can go
  to subagents, one per folder.
- Keep the owner's image numbers ("image 4, 5 and 6") when you talk about them.
- A screen recording of someone playing a reference game shows mechanics and timing better than
  screenshots plus notes. Ask for one when a mechanic is unclear, and study it frame by frame.
- **A reference video becomes a teardown, and the teardown becomes plan rows.** At plan time,
  pull frames (ffmpeg, one every 1-2 s) and write the teardown: the map and how players get
  around, every HUD button and where it sits, every shop or NPC and what it sells, world pads and
  their prices, the build controls, the camera, progression (rebirth), the first minute, and the
  Robux items. Then **every row becomes a plan row: MVP, later, or not copied (with why).** A
  teardown that only sits in a doc changes nothing.
  > Example (BuildMarbleRun): the teardown listed world pads, top teleport buttons, rebirth,
  > mutation odds and crate odds, but the plan didn't carry them; the owner later spent about 8
  > messages describing them again from the video ("idk if this is something you were going to
  > do in later milestones but...").
- Look for an owner-supplied kit, model or `.rbxl` first (a downloaded UI pack, a mockup)
  before making one from scratch.

## Before the plan: the cheap checks
Two games were scrapped after hours of agent work for reasons a one-paragraph pitch would have
shown ([[RetailHideout]], [[SailHome]]). Run these, in order, before the plan file:
1. **The hook test.** Write the pitch as one paragraph and answer: what would a kid retell in one
   sentence (the twist on a familiar loop)? What is the thumbnail moment? Which familiar loop
   carries it? Is the genre free in the workspace (one game per genre: don't steer into a genre
   another game owns)? Can the content be built? **No hook, no prototype:** offer 2-3 twists or
   park the idea. SailHome's water obby worked and was parked as "generic game".
2. **The fantasy's verbs.** List what the source fantasy shows a player doing with their hands
   (the YouTube video, the toy, the movie scene). Those actions are the core verbs. Flag any plan
   row that turns one into a menu, an auto-assigned slot, a timer or a number: RetailHideout's
   "hide in a store overnight" became auto-assigned hideouts with saved loot, and the owner said
   the fun part was choosing a spot, moving boxes, climbing shelves and bringing pillows.
3. **Reference games by what you do every second**, two of them, so the owner can say "not that".
4. **The owner's picture of the tension** in a challenge game, in one question ("point blank
   means caught at once?"); default to harsh. RetailHideout's guards were made stricter three
   times.
5. Then the feel prototype (below), then the plan.

## Prototype cheaply
1. **HTML prototype** for the core idea: one file, a proof of concept. Drive it headlessly (a
   `window.<Game>` state object and an `update(dt)` loop) so a bot can check its balance
   ([[Economy and Balance]]). **Time-box it to about one hour of agent work** (one build round
   and one fix round, then Gate A). Content design (a roster of gadgets, art) runs in parallel
   with the Roblox scaffold, not before it, and the StudStart scaffold starts as soon as the plan
   is approved: it doesn't depend on Gate A.
   > Example (BuildMarbleRun, 2026-12-02): the prototype ran about 5 hours with layout and gadget
   > rounds; the owner: "whats taking prototype so long... suppose to be quick to test proof of
   > concept then quickly get to work on roblox code".
2. **The prototype is not the spec.** Its numbers and camera are guesses: a top-down prototype
   does not mean a top-down game ([[Camera and Controls]]), and prototype pacing has finished
   a whole game in 30 minutes.
3. **A copy of the game** for a risky mechanic: prove it there, then merge.
4. **Feel before the economy.** Build a 5-minute feel prototype of the verb (what the player
   does every second) and have the owner play it before writing the economy sim or tuning
   numbers. Bots check pacing; they can't tell whether the verb is fun. If the verb is one
   steering axis plus a passive number check, there are no choices to feel.
5. **A spatial verb gets a Studio gray-box, not a 2D HTML page.** Climbing, stacking, hiding
   behind things, building a spot: a top-down HTML prototype can't show whether they're fun.
   Gray parts in Studio with the real character controller are the 10-minute prototype there.

> Example (SailHome): the first prototype passed all 19 pacing targets and was rejected at Gate A
> as "restricted" and "repetitive". Two quick feel prototypes of the verb came next. See
> [[SailHome]].

### Browser check before Gate A
Before the owner plays a prototype, run it in a headless browser:
`node Tools/proto-check/proto-check.mjs <Game>/prototype/index.html <steps>.json`
(`Tools/proto-check/README.md`). The steps file plays the loop like a player: dev keys and the
panel's buttons for the setup, real keys and mouse for the verb, asserts on `window.<Game>`,
screenshots at desktop, phone and landscape sizes. The run fails on any page error, console error
or failed assert. Look at the screenshots. The app's browser pane is for looking only: hidden, it
drops to about 1 fps.

## Scope: MVP vs post-launch
- The MVP is the gameplay loop with no Robux, but shape the code for the store from day one
  ([[Core Loop and Session Design]], [[Monetization and Pricing]]).
- Walk the [[Genre Feature Checklist]] and mark every row MVP / post-launch / N/A with a reason.
- Pick one environment for the MVP (for example a small cave-mouth hub or the whole open
  quarry), not both; the other can come later.
- State the milestone count in the plan and keep milestones small ([[Milestones and Gates]]).
- Keep a standing "MVP vs post-launch" list in the game's handoff doc, so "what is left?" has
  a one-look answer.
- Leave room for post-launch features: a stubbed HUD slot ([[UI and HUD Rules]]), an empty plot
  in the hub ([[World and Level Layout]]).

## Beat game-dev blindness
After weeks on a game you can't see it fresh. Playtest on an alt account like a brand-new
player: no dev panel, no knowledge of where things are. Question the loop against the real
audience's patience ([[Core Loop and Session Design]], [[Testing]]).

## Ship a Dev Gallery for art QA
Any game with many buildable or collectable models (pieces, toys, pets, gadgets) ships a
**dev-only gallery**: an area under the map (stripped or hidden from live players) that shows
every such model in labelled rows, one row per category. The owner walks it once to spot
z-fighting, half-finished or mis-scaled models without hunting through shops and inventories.
Generate it from the same data the game uses, so new items appear on their own
([[Juice and Feel]], [[Testing]]). StudStart's `devgallery` feature is this, generic: each item's
model beside its icon, Dev buttons go / back / give one of every item, and a filmed tour cut
into contact sheets for a reviewer subagent ([[Testing#Before every owner playtest]]).
> Example (BuildMarbleRun, 2026-12-08): the owner asked for a gallery under the map with every
> piece, toy and pet in labelled rows ([[BuildMarbleRun]]).

## Then verify the real thing
Live servers behave differently from Studio: load times, phones, real accounts, other players.
A feature that depends on timing gets a live check before it is called done
([[Testing]], [[Performance and Mobile]]).
