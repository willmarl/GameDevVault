---
tags: [lessons, monetization, policy, leaderboards]
---
# Monetization and Policy Lessons

Lessons about the store, prices, leaderboards and the content rating. Each one is
Symptom / Cause / Rule / Example; the rule's full wording lives on the linked page. Index:
[[Lessons Index]].

## Leaderboards

### A buyer vanished from Top Spenders
- **Symptom:** a friend's Robux purchase showed on Top Spenders, then disappeared.
- **Cause:** one DataStore error switched a live server to "this server's players" boards for
  good, and that mode skipped every write, so his score was never saved. Keys are UserIds, so it
  wasn't a tie overwriting him.
- **Rule:** only Studio may fall back to local boards; live errors back off, retry and keep the
  last good top 50; a new server reads the global top 50 before its first writes; write a
  purchase to the board within seconds ([[Leaderboards]]).
- **Example:** DigPower, 2026-11-27.

### The owner topped Top Spenders
- **Symptom:** the owner led Top Spenders on the live game.
- **Cause:** free Studio test purchases count when Studio API access is on, because Studio writes
  to live data.
- **Rule:** keep the owner off global boards: never write, remove old entries, skip on every
  read; alts that make real purchases stay on ([[Leaderboards]]).
- **Example:** DigPower, 2026-11-23.

## Store logic

### A paid limit the UI didn't know about
- **Symptom:** the +50 Pet Storage pass raised the server's limit but the window still read the
  config's 50, so a buyer saw STORAGE FULL; a Barn upgrade and a pass both granted Extra Card,
  and each sold to owners of the other.
- **Rule:** every paid limit reads one shared rule on both server and UI; when two sources grant
  one perk, each buy path checks the other ([[Monetization and Pricing]]).
- **Example:** HarvestHex M4 drift check, 2026-11-26.

### A fresh save that owned a pass
- **Symptom:** on a new save, x2 Wins showed as owned.
- **Rule:** a fresh save shows nothing as owned; check every pass and product's default state
  ([[Testing]]).
- **Example:** DigPower, 2026-11-22.

### A display with no way to buy
- **Symptom:** the premium display next to the spin wheel had no buy prompt; a paid node's prompt
  was too small to trigger.
- **Rule:** every premium display has a reachable Robux prompt, or a stated reason it doesn't
  ([[Monetization and Pricing]]).
- **Example:** DigPower, 2026-11-23.

### An offer clock that would burn early
- **Symptom (caught in review):** the Starter Pack's 48 h would have started while the pack still
  read SOON.
- **Cause:** the clock checked the store's on-sale switch, not the pack's own id.
- **Rule:** a timed offer starts only once its own item is buyable ([[Monetization and Pricing]]).
- **Example:** HarvestHex pricing pass, 2026-11-29.

### A pop-up that only said Owned
- **Symptom:** the Starter Pack pop-up opened with its buy button reading "Owned".
- **Cause:** the client held the offer until a calm moment (no window, bag not full, above
  ground), and the pack was bought while it waited; at open time it checked only the calm.
- **Rule:** a deferred offer re-checks that it is still for sale and still due at the moment it
  opens, not only when it was queued ([[Monetization and Pricing]]).
- **Example:** DinoDig M2 Studio pass, 2026-12-02.

## Prices

### A boost that skipped the game
- **Symptom:** at x2, the R$ 79 XP pass alone took a fresh save to the boss in 2 of 3 bot runs.
- **Rule:** run the pacing bot with each paid item before setting its strength; HarvestHex's XP
  pass shipped at +50% ([[Monetization and Pricing]], [[Economy and Balance]]).
- **Example:** HarvestHex M4, 2026-11-26.

### A ladder that got dearer per unit
- **Symptom:** x2 + x4 Grain cost 66 R$ per +100% against x2's 49, so the BEST VALUE tag was
  untrue.
- **Rule:** a ladder gets cheaper per unit as it grows; check every value tag against the maths
  ([[Monetization and Pricing]]).
- **Example:** HarvestHex, x4 Grain 149 -> 89, 2026-11-29.

### A popularity tag with no sales data
- **Symptom (caught in review):** a pack was tagged MOST POPULAR before anything had sold.
- **Rule:** no popularity claims without data; use a true tag (GREAT DEAL: more per R$)
  ([[Monetization and Pricing]], [[Policy and Safety]]).
- **Example:** HarvestHex pricing pass, 2026-11-29.

### A limited item nobody would pick
- **Symptom:** the Founder's Excavator (x24) at R$ 499 lost to Magma Maw (x150) at R$ 399.
- **Rule:** check each item against its neighbours in the catalogue; it became a R$ 149
  early-supporter collectible ([[Monetization and Pricing]]).
- **Example:** DigPower, 2026-11-22.

### The Shop's price and Roblox's price disagreed
- **Symptom:** after a price cut, the Shop said 89 while Roblox would still charge 149.
- **Rule:** PATCH the live product price in the same change as the config price, before going on
  sale; a mismatch is a launch blocker ([[Launch Checklist]], [[Open Cloud Recipes]]).
- **Example:** HarvestHex, 2026-11-29.

## Content rating

### One word made the game Moderate
- **Symptom:** Roblox's own label came out Moderate (hidden from many young accounts).
- **Cause:** the prize wheel had a slice named "JACKPOT", which made "gambling themes" a Yes.
- **Rule:** no casino words or art in any game (wheels say MEGA PRIZE); read the preview's Roblox
  label first and fix the game, not the answer ([[Content Rating]]).
- **Example:** HarvestHex, 2026-11-29 (back to Mild).

### A Robux top-up that rolled an egg
- **Symptom:** after a Grain pack bought for a short egg landed, the egg window hatched the egg by
  itself: a Robux purchase followed at once by a random roll with no second tap.
- **Cause:** the generic top-up "retry the buy once it lands" was reused for a random item.
- **Rule:** a top-up may retry a fixed buy, never a random roll; random items wait for the
  player's own tap ([[Retention and Live-ops]], [[Content Rating]]).
- **Example:** HarvestHex egg tiers, 2026-11-29 (caught by the review).

### The answer file and the sheet disagreed
- **Symptom:** `docs/content-rating.json` still answered Q49 Yes while the hand-edited
  `content-rating.md` said No; re-running the script would have put the Moderate answer back.
- **Cause:** the fix was typed into the generated sheet instead of the answer file.
- **Rule:** change answers only in the `.json` and regenerate the sheet ([[Content Rating]]).
- **Example:** HarvestHex, found 2026-11-29.

### Answers written for a different game
- **Symptom:** the content-rating sheet answered the gambling and random-purchase questions for a
  game without the spin wheel.
- **Cause:** the paperwork agent started from a branch 12 commits behind.
- **Rule:** write the answers from what is in the current build, and re-check them before launch
  ([[Content Rating]]).
- **Example:** HarvestHex wave B, 2026-11-28.

### Only the spins checked the paid-random policy
- **Symptom:** the spin packs were hidden where paid random items are restricted, but Coin packs
  (Coins buy random eggs), luck passes and luck boosts were sold everywhere.
- **Rule:** flag every Robux item that sells odds or the currency that buys random items, and
  gate them all from one policy lookup that fails closed, in the Shop, every top-up and every
  pop-up ([[Policy and Safety]]).
- **Example:** DinoDig M5, 2026-12-02 (`Core/Policy`, `paidRandom` flags).
