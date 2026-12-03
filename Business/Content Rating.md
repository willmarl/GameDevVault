---
tags: [business, launch, policy]
---
# Content Rating

Roblox's **Content rating** form (Creator Hub > the game > Audience > Maturity & Compliance) sets
the game's maturity label and the IARC ratings (ESRB, PEGI and the rest). It is required before a
game goes public. There is **no API** for it. The agent drafts the answers from what is actually
in the game, fills the form in the built-in browser, and the owner says yes before Send: the
answers are the owner's declaration.

Every question, option, follow-up and help text, with ids `Q1`-`Q98` and `R1`-`R10`:
[[Content Rating Questionnaire]]. The same tree as data: `Reference/Content Rating/questionnaire.json`;
`build.py` regenerates both from `raw/`. If the form changes, re-scrape `raw/` and rerun it.

## The rule: Minimal or Mild
Rule: **content rating must stay Minimal or Mild: no casino words or art anywhere (JACKPOT, BET,
SLOTS, 777, chips, reels); a prize wheel says MEGA PRIZE.** One "JACKPOT" slice pushed a game to
Moderate.
- Roblox's own label (the first table on the preview: Minimal / Mild / Moderate / Restricted)
  decides who on Roblox can find the game. Kids are the audience, so **Moderate is a launch
  blocker**.
- A reward wheel, egg or crate is fine. Its words and art must not be casino: no "JACKPOT", "BET",
  "CASINO", "SLOTS", "777", "ALL IN", poker chips, cards, dice tables or slot reels. Use "MEGA
  PRIZE", "GRAND PRIZE" or "LEGENDARY".
- Never let players stake a currency to win more of the same currency (the "playable gambling"
  box: a worse rating).
- Paid random items go under `Q81` (random items), with odds shown and `PolicyService` respected
  ([[Policy and Safety]]). They raise a few IARC ages (e.g. Brazil 18) but don't move Roblox's
  label; the game stays playable there because PolicyService turns the paid spins off.
- Read the preview's **Roblox label first**. If it isn't Minimal or Mild, find the descriptor that
  caused it, **change the game (not just the answer)**, and answer again honestly.
- Build these in from day one: rename a casino word the day it appears, not at launch.

## The answer sheet
1. Write `docs/content-rating.json` in the game repo from what is actually in the game (start
   from a previous game's file): answers by id, plus a `why` for every Yes and every judgement
   call. Update it whenever a feature changes an answer (a weapon, a wheel, chat, trading).
2. Run `python "<vault>/Reference/Content Rating/answer_sheet.py" docs/content-rating.json --out docs/content-rating.md`.
   Change answers only in the `.json`, then regenerate: a hand edit to the `.md` is lost (or
   reverted to the old answer) the next time the script runs.
   It walks the form in order, opens only the follow-ups the answers lead to, and exits 1 if any
   question the form will show is unanswered (or an answer isn't one of the options).
3. Fill the form: the agent, in the built-in browser with the owner signed in, top to bottom from
   `docs/content-rating.md`. Everything before Send only autosaves a draft.
4. Read the preview (the Roblox label first), tell the owner the result, and **Send** on the
   owner's yes.

## How the form works
- **Step 1:** app type. Pick **Game**.
- **Step 2:** nine IARC sections (violence, fear, sexuality, gambling, language, drugs, crude
  humour, digital purchases, miscellaneous). A Yes opens follow-ups.
- **Step 3:** Roblox's own questions `R1`-`R10` (social hangout, free-form drawing, sensitive
  issues, content from other experiences, generative AI, media sharing, autoplay feeds).
- **Step 4:** a preview of the ratings. **Only the Send button submits.** Between step 3 and the
  preview, a "Questionnaire versions" table shows that Roblox sends two versions (Paid Random Items
  Off / On), so a region that restricts paid random items rates the Off version.
- **Where:** the game > Content rating (`create.roblox.com/dashboard/creations/experiences/<universeId>/content-rating`)
  > Start questionnaire.
- **For an agent filling it:** each section is an accordion. Answering its last question closes it and
  opens the next one, and a page reader lists only the open section, so a step can look missing.
  Check every answer with a script that lists each `[role=radiogroup]`'s question and its
  `aria-checked` option before Continue.
  > Example (DinoDig, 2026-12-03): the Mini Games' dodged hazards were the only Yes on violence.
  > The result was Roblox **Minimal** ("Violence (Occasional/Mild)", "Paid Random Items (Policy API
  > Followed)"), ESRB Everyone and PEGI 3. Brazil's ClassInd rated the paid-random version 18 and the other 14.
- With every answer No, the result is Roblox **Minimal**, ESRB Everyone, PEGI 3.
- After submitting, a new game still shows "Ages 16+" until it passes the under-16 gate
  ([[Launch Checklist]]). That isn't the rating.

## Roblox's own guidance worth knowing
- **Digital purchases (`Q79`):** any Robux purchase is Yes. Paid random items (eggs, mystery boxes,
  gacha, spins) are Yes on the random follow-up (`Q81`). Trading bought items between players is
  Yes on trading (`Q82`). Buying a pass as a gift isn't trading.
- **Chat (`Q87`):** Roblox's built-in chat counts. Roblox marks the safety follow-ups (block,
  report, moderation, friends-only) **Yes** because the platform provides them.
- **Violence (`Q1`):** includes even mild combat and dodging deliberate hazards. Standard avatars
  count as human-like (so PVP ticks "humans"); animals and robots are non-human. With a normal
  camera, pick "often from a distance" and "rarely close up". Sparks and hit flashes aren't blood;
  red particles on hit are. Bright, blocky, cartoon art counts as "childlike style".
- **Gambling (`Q49`):** simulated gambling for Robux is banned anyway. Casino-looking decoration
  counts as "gambling themes".
- **AI (`R6`):** only AI that players interact with counts, not AI used to make the game.

## Defaults by feature
Start from "No" everywhere, then change what the game has:
| The game has | Answer |
|---|---|
| Any Robux purchase | `Q79` Yes -> "Purchases of digital goods" |
| Paid random items (spins, eggs or crates bought with Robux or bought currency) | `Q81` Yes |
| Combat, enemies, hazards to dodge, PVP | `Q1` Yes; answer the follow-ups honestly (targets, setting, style, reactions, camera, blood). The section most likely to raise the rating |
| An intimidating boss or dark sounds | the "fierce sounds / sinister characters" follow-up Yes: the first answer to reconsider if the preview jumps |
| Player trading | `Q82` Yes |
| Roblox chat | `Q87` Yes, `Q88`-`Q91` Yes |
| Drawing, spray paint, whiteboards | `R3` Yes |
| An NPC that talks through an AI model | `R6` Yes |
| Anything casino-like | rename it first; otherwise `Q49` "gambling themes" (Moderate) |

## Examples
| | DigPower (incremental sim) | HarvestHex (roguelite) |
|---|---|---|
| `Q1` violence | No: you dig rocks with excavators | Yes: weapons auto-hit hordes, PVP; fantastical, childlike, unrealistic reactions, distant camera, no blood; the boss marked intimidating |
| `Q49` gambling | No | No, after the wheel's "JACKPOT" became "MEGA PRIZE" (with Yes the label was Moderate) |
| `Q79` / `Q81` / `Q82` | Yes / Yes (Robux spins, a luck potion, packs that open crates; odds shown, fixed reward where restricted) / No | Yes / Yes (paid spins, odds printed, PolicyService fails closed) / No (gifts only) |
| `Q87`-`Q91` chat | Yes (Roblox chat and its tools) | Yes |
| `R1`-`R10` | No (error reporting is the only web request; AI only made assets) | No |
| Result | **Minimal**, submitted 2026-11-23 | **Mild** (Violence Repeated/Mild), ESRB Everyone 10+, PEGI 7 |

Full sheets: each repo's `docs/content-rating.md` ([[DigPower]], [[HarvestHex]]).
