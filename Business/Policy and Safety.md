---
tags: [business, policy]
---
# Policy and Safety

Roblox rules that get games taken down or hidden, and the safety basics every game follows.
Re-read the current Creator Hub versions (Community Standards, monetisation and advertising
standards) before each launch. The rating form is on [[Content Rating]].

## Purchases
- **Paid random items** (Robux spins, loot boxes, eggs or crates bought with Robux or with bought
  currency) must show their odds, and must be refused where
  `PolicyService:GetPolicyInfoForPlayerAsync().ArePaidRandomItemsRestricted` is true.
  - Fail closed: while the policy answer is unknown, show no paid random item and refuse its
    prompt.
  - Where restricted, swap the random part for a fixed reward (spins become a fixed currency
    pack), and say so in the offer.
- **Real countdowns only:** a timer that resets to "ends in 10:00" is not allowed. Use server time
  windows (UTC), saved and stamped once.
- **Honest prices, boosts and tags:** a crossed-out value is the true sum, BEST VALUE is truly the
  cheapest per unit, "MOST POPULAR" needs sales data ([[Monetization and Pricing]]).
- **No prompt opens without the player choosing to buy.**
- **No simulated gambling:** players never stake a currency to win more of it. No casino words or
  art ([[Content Rating]]).
- **No trading items for Robux** between players unless the game is built and rated for it.

## Engagement
- **No reward for likes or favourites.** Asking is fine.
- Prompts (favourite, join group) wait until no menu is open and don't repeat often.

## Marketing
- Promotional media **shows the real game**: real gameplay, plausible end states, no captions the
  game can't back up, nothing Robux-only on screen ([[Trailer]], [[Store Page and Art]]).

## Player data and safety
- **Error reporting never sends usernames, display names or UserIds.** Secrets (a Sentry key, an
  API key) go in the Roblox **Secrets Store**, never in the repo.
- Don't print feedback senders' UserIds unless asked.
- Player-written text shown to others goes through Roblox's text filtering; use Roblox's own chat
  rather than a custom one.
- No links or instructions that send players off the platform.

## Audience
- Kids are the audience: keep Roblox's maturity label **Minimal or Mild** ([[Content Rating]]).
- A new game is shown only to verified 16+ players until it passes the under-16 gate
  ([[Launch Checklist]], Phase 8).
- Owner's money: any spend (ads, paid tools, Robux) gets the exact amount confirmed first
  ([[Working with the Owner]]).
- The maturity questionnaire is the owner's declaration.

> Example: both games sell paid spins with odds on the wheel and a fixed reward
> where restricted ([[DigPower]], [[HarvestHex]]).
