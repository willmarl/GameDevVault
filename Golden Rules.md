---
tags: [moc, rules]
---
# Golden Rules

The non-negotiables every game follows. One line each; the link holds the detail and the story.
Read this after [[Home]] and before [[Start a New Game]]. A rule here beats a default anywhere
else; if a game truly needs otherwise, raise it in the main chat ([[Working with the Owner]]).

## UI
- **StudKit components only**, started from its blocks; never hand-made look-alikes ([[UI and HUD Rules#Build UI from the kit]]).
- **No emoji in the Roblox UI**, not even as placeholders ([[Icons and Images#The rule: no emoji]]).
- **No flat images:** every picture is a detailed, shaded icon; watch the StudKit `Core/Assets` keys that shadow `Core/Icons` ([[Icons and Images#The rule: no flat images (hard rule, owner 2026-11-30)]]).
- **Copy an existing game's screen** (its component tree) instead of redesigning it ([[Design and Balance Lessons#Three egg tiers in one menu]]).
- **Live-ops go top right** (Daily, Spin, Gifts, Quests, events), never in the left nav ([[UI and HUD Rules#HUD layout]]).
- **A slow button shows a spinner** and a "Going to ..." label at once, ignores repeat presses ([[UI and HUD Rules#Buttons and toggles]], [[Multiplayer and Places#Busy teleport buttons]]).
- **Phone floors:** taps at least 36 screen px, text at least 11 ([[UI and HUD Rules#Phones]]).
- **Round numbers** (1,900 not 1.92K; K only from 10,000) ([[Economy and Balance]]).

## Store and policy
- **Every darkened buy button offers a top-up:** the cheapest pack that covers the shortfall ([[Monetization and Pricing#The top-up (build it in from the start)]]).
- **Prices end in 9** (from R$ 19), with a cheap first buy ([[Monetization and Pricing#Price rules]]).
- **No paid random items:** eggs and crates cost soft currency only; Robux never rolls anything random ([[Policy and Safety#Purchases]], [[Monetization and Policy Lessons#A Robux top-up that rolled an egg]]).
- **Content rating stays Minimal or Mild:** no casino words or art ([[Content Rating]]).
- **Store ids stay 0 ("SOON") until created;** Studio test purchases are free ([[Monetization and Pricing]]).

## World
- **One world station per egg or crate tier;** the menu closes for the in-world opening, then the result pops up and the menu returns ([[Retention and Live-ops]], [[Juice and Feel]]).
- **Stylized stud look everywhere;** no realistic materials next to cartoon ones ([[Owner Preferences#Taste: look and feel]]).
- **A free 3D camera** unless the game is built for a fixed view ([[Camera and Controls]]).
- **Long runs and bosses get a hidden owner-only dev skip** ([[Testing#Dev panel and dev hooks]]).

## Working
- **Keep going without asking;** stop only at the four gates ([[Milestones and Gates]]).
- **Confirm any Robux, ad or paid-credit spend first,** with the exact amount ([[Owner Preferences#Money and spending]]).
- **Uploads and anything public or irreversible get a yes first** (asked once per batch) ([[Working with the Owner#What needs a yes]]).
- **Never touch the owner's Studio windows:** your own copy, opened with `studio-launch.ps1` (the RAM gate, quiet, behind the owner's windows), closed with `studio-close.ps1` the moment you stop needing it ([[Studio MCP]], [[Parallel Agents#Opening and closing Studio]]).
- **Never fork subagents:** brief fresh agents with a brief file ([[Parallel Agents#HARD RULE: never fork, brief fresh agents]]).
- **`build/` holds only the two place files** for the owner; check copies go elsewhere ([[Toolchain#The build folder]]).
- **Commit by file name, never `git commit -a`** ([[Agent and Workflow Lessons#Committing with -a published a private file]]).
- **One main chat:** side sessions and subagents never ask the owner ([[Working with the Owner]]).
- **Explain at the owner's level;** read their background in [[Environment]] first (web devs get the web analogies in the [[Glossary]]).
