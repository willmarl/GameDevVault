---
tags: [business, monetization]
---
# Monetization and Pricing

How a Roblox game sells things, how to price them, and the mechanics that keep purchases safe.
What to sell in each genre: [[Monetization by Genre]]. What Roblox forbids: [[Policy and Safety]].

## Roblox's ways to earn
| Kind | What it is | Web analogy | Use for |
|---|---|---|---|
| Game pass | A one-time lifetime purchase; Roblox remembers the owner (`UserOwnsGamePassAsync`) | A lifetime licence | Multipliers, slots, VIP, permanent perks |
| Developer product | A consumable, bought any number of times; granted in `MarketplaceService.ProcessReceipt` | A Stripe charge + its webhook | Currency packs, boosts, spins, revives, skips, gifts |
| Premium Payouts | Roblox pays for Premium members' playtime | Revenue share | Free money; a small Premium bonus thanks them |
| Subscriptions | A monthly product (check eligibility first) | A SaaS plan | A post-launch idea, not MVP |
| Rewarded video ads | Roblox's in-game ads (limited reach) | AdSense | A post-launch idea |

## Who sets prices
- Rule: **the agent sets every price, with a reason per item**, using mobile-game
  microtransaction psychology. **Never ask the owner to set, pick or confirm a price**, not at
  planning, not at Gate D, not for a change (the owner, 2026-12-03: "each game im making AI ask me to set pricing but i dont know anything about pricing"). The agent's
  table is final when written; at Gate D it is shown for information only. The owner's one money
  question is the yes to go live (everything on sale, the game public), plus any real spend.
- Price changes after launch follow the same rule: the agent decides from the data
  ([[Post-launch Playbook]]), PATCHes Roblox and the config together, and logs the reason in the
  game's price ledger.
- Pricing psychology is a solved problem: apply the rules below; don't copy another game's
  numbers from screenshots.

## Price rules
1. **Prices end in 9 from R$ 19 up** (19, 29, 49, 99, 149...), the Roblox norm. Below that, R$ 9
   (a near-free entry step like R$ 4 is allowed when it is the first rung of a ladder).
2. **A cheap first buy in every area** (R$ 4-29; the cheapest under R$ 20), tagged FIRST BUY. The
   hardest sale is the first; a player who paid once buys again far more often.
3. **Ladders get cheaper per unit** as they grow, and **BEST VALUE goes only on the step that
   really is the cheapest per unit**. Check the maths: a pass that needs the one below it is
   priced on the pair's total ("x2 + x4 = 138 for +300% beats x2's 49 per +100%").
4. **One expensive anchor** (R$ 699-799), shown first in its section: it makes R$ 99-149 look fair,
   and the few big spenders need something to buy.
   **The anchor must be the strongest item in its category, and the player must feel it**
   (clearly beyond the next tier, not a few percent). A weak anchor reads as a rip-off.
   > Example (BuildMarbleRun, 2026-12-08): the R$ 699 Galaxy Marble has to be the best marble in
   > the game, clearly noticeable ([[BuildMarbleRun]]).
5. **A decoy middle**: the middle pack sits next to a much better big one ("GREAT DEAL" on the
   middle is fine only when it is true, e.g. more per R$ than the small one).
6. **A one-time starter pack** with a real deadline (e.g. 48 h from the first finished session):
   its crossed-out "value" is the **true sum** of the contents' separate prices.
7. **A first-buy bonus**: the first currency pack a player ever buys pays double (tag "x2 FIRST
   BUY"), applied once per account, never twice on a redelivered receipt.
8. **No invented popularity**: "MOST POPULAR" needs sales data. Until analytics show it, use a
   true tag instead.
9. **A paid revive escalates per match** (e.g. 19 / 39 / 79) behind a free one, on the death
   screen, with a short **real** countdown (e.g. an 8 s ring); the server refuses a new prompt
   after it ends.
10. **Gifts:** one gift developer product per giftable pass, at the pass's price, so a gift can be
    bought again and again.
11. **Pass ladders** (x2 -> x4 -> ...): each needs the one before; only the highest owned counts.
    Offer more rungs than first planned (x16, x32...) if the curve allows.
12. **Nothing Robux-only blocks play**: every item a player can buy also has a free way to get it
    (a goal, a currency price), except pure extras (an anchor, a top trail). Robux skips the grind.
13. In PVP, **no purchase changes damage or defence**. An account level gives rewards, not stats
    ([[Progression Systems]]).

## Boosters and random rewards
- **A timed booster is a felt edge,** not a rounding error: if the player can't tell it is on,
  it won't sell twice. Size it so the HUD number visibly jumps ([[Economy and Balance]]).
- **Random-reward capsules and crates are paid in the game's soft currency only:** no Robux
  button on the capsule itself (a paid random item is a policy risk, [[Policy and Safety]]).
  > Example (BuildMarbleRun, 2026-12-08): owner taste: cash boosters must be a felt edge, and
  > the random capsule stays Cash-only ([[BuildMarbleRun]]).

## Where the store shows
- The HUD's **Shop** button opens the Robux shop (as in reference games).
- Every currency chip on the HUD has a small **"+"** that opens the Shop on that currency
  ([[UI and HUD Rules]]).
- Shop order: the starter pack first while it's live, then passes with the anchor first, then
  boosts, currency packs, spins, gifts. Every currency the game has is for sale.
- Product cells show the **real model** with an outline, not primitives ([[3D Models and Meshes]]).
- Rule: **every premium display (a shop model, a VIP sign, a paid node in the world) has a
  reachable Robux prompt**, or a stated reason it doesn't. Its trigger must be big enough to
  touch: a prompt too small to trigger is a lost sale.
- A Robux prompt opens only when the player chose to buy (a click, never a walk-over pad).
- The moment of purchase gets a full-screen **purchase flash** (the item, what you got) and a
  thank-you toast; the Shop ends with a thank-you line built from the game's name.

## The top-up (build it in from the start)
Rule: **every darkened buy button offers the cheapest pack that covers the shortfall when
clicked.**
- A click on a buy the player can't afford (an upgrade, a hatch, a crate, a rebirth) prompts the
  **cheapest currency pack that covers the whole shortfall**, never one that leaves the player
  still short. Compute pack sizes exactly as the Shop does (they usually scale with progress) and
  include any first-buy bonus.
- If no pack covers it: a toast with the amount missing, and the Shop opens on the currency.
- Only on a click the player made; Roblox's own dialog still confirms.
- An unaffordable buy looks dark (not the kit's normal disabled colour) with a caption ("200
  MORE"); when the pack's grant lands and covers it, the original buy is retried once.
- Where it applies: any game with a currency-pack economy. A cosmetic-only shooter or an obby
  with no currency has nothing to top up.
- Code to copy (DigPower): `Shared/TopUp.luau` (the rule), `client/UI/TopUp.luau` (toast +
  prompt), wired through StudKit's `onDisabledActivated`; checks in `tools/lib/TopUpChecks.luau`.

## Mechanics
- **`ProcessReceipt` is idempotent per PurchaseId.** Refuse (NotProcessedYet) without a loaded
  save; acknowledge an id already in the save without granting again; otherwise grant, stamp the
  id, and answer PurchaseGranted only once a saved copy holds it. Keep the newest ~100 ids.
- **Side effects before the stamp:** do the revive or gift delivery first, check the save session
  is still yours, then grant and stamp. Nothing yields inside the save update ([[Data Saving]]).
- A receipt that can't do its job (the run ended, the player teleported) pays an equal or better
  value in currency: Robux can't be refunded by code.
- **Gifts:** re-check the recipient on the receipt, write the gift into their save and wait for
  the save before granting the buyer's receipt; an undeliverable gift pays the buyer its worth.
- **One multiplier stack with named sources** (prestige, tier, pets, passes, boosts, friends,
  Premium, group), so the HUD can explain any number ([[Economy and Balance]]).
- The Premium bonus (x1.1) is shown as "Premium bonus", never marketed as a multiplier.
- **Every paid limit reads one shared rule** on server and UI. When two sources grant one perk
  (a pass and an upgrade), each buy path checks the other, so nothing sells twice.
- **Before launch:** ids are 0, or real and **off sale** behind one `onSale` switch: live servers
  show "Coming soon"; Studio grants a free test purchase through the same receipt path (tagged
  TEST). Passes and products are created off sale and can't be deleted ([[Open Cloud Recipes]]).
- Developer product names must be unique in a game ("Revive", "Revive (2nd)").
- Every price and id is in a ledger that the checks compare with the config.
- Log every Robux grant as an economy source ([[Analytics and Data]]).
- A fresh save owns nothing: check it before launch ([[Launch Checklist]]).

## After launch
Let data move prices (conversion per item, the dashboard's price testing). Watch: the first-buy
conversion (nobody buys it = a visibility problem, not price), which pack sells (the big one
outselling the middle = the middle is too close), limited stock (sold out in hours = raise stock
or price next time), and heavy repeat buys of a skip (consider a daily cap).

> Examples: DigPower's 50-item catalogue (reasoning in DigPower `docs/pricing.md`, config in
> `Config/Store.luau` and `Config/Limited.luau`) with a R$ 4 / 9 / 17 entry ladder
> ([[DigPower - Catalogue and Pacing]]); HarvestHex's priced store with a starter pack, revive
> ladder and the x4 pass cut from 149 to 89 so its BEST VALUE was true
> ([[HarvestHex - Monetization and Pacing]]).
