---
tags: [launch, checklist]
---
# Launch Checklist

The full path from an empty repo to a public game with an ad test running. Work top to bottom.
Each phase ends in a gate: do not start the next phase until every box above it is ticked.
**OWNER** marks a step only the owner can do (Roblox has no API for it, or it is their money or
their call). Everything else is an agent step. The gates themselves are in [[Milestones and Gates]].

Web analogy: shipping a web app. Phases 0-1 are "build with feature flags off", Phase 2 is
"create the cloud project", Phase 3 is "upload assets to the CDN", Phase 7 is "flip the flags and
open DNS", Phase 8 is "buy a little traffic and read the metrics".

## Phase 0: before the build (set once, at the plan)
- [ ] Genre picked from [[Genre Index]]; note the store **genre and subgenre** you will use
      ([[Game Details Form]]: the genre is locked for weeks after a save, so it is chosen once).
- [ ] **Server size** for each place decided from the genre ([[Publishing]], server-size table).
- [ ] Monetisation plan written: what is sold, where, and the price rules
      ([[Monetization by Genre]], [[Monetization and Pricing]]).
- [ ] Content-rating limits known before any art: no casino words or art, no staking currency,
      paid random items only with odds and `PolicyService` ([[Content Rating]], [[Policy and Safety]]).
- [ ] The game's name, description and promo text live in **one config** (`Config/Game`): name,
      `nameIsFinal = false`, description, tagline. Everything that shows the name reads it.
- [ ] Ledgers exist from day 1 (`docs/robux-ids.tsv`, `art/sound/uploads.json`,
      `art/icons/uploads.json`, `art/thumbnails/README.md`) and the checks compare them with the
      configs ([[Open Cloud Recipes]], "Keep a ledger").
- [ ] `docs/releases.md` exists (one line per publish; [[Post-launch Playbook]]).

## Phase 1: during the build
- [ ] Every store id is 0, or real but **off sale** behind one switch (`Store.onSale = false`):
      live servers show "Coming soon"; Studio grants a free test purchase through the same receipt
      path ([[Monetization and Pricing]], "Mechanics").
- [ ] No emoji anywhere in the Roblox build; every icon is a UI-kit icon or a generated one
      ([[Icons and Images]]).
- [ ] Analytics wired against Roblox's `rbx-instrument-analytics` skill: funnel step 1 "Joined",
      the main faucet logged as an economy source, every Robux grant logged ([[Analytics and Data]]).
- [ ] `docs/content-rating.json` kept in step with features: a new weapon, wheel, trade or chat
      feature changes an answer the day it lands ([[Content Rating]]).
- [ ] The trailer director is built in the store and art milestone, not left to the owner
      ([[Trailer]]).
- [ ] After the core loop, in this order: store, SFX, BGM, icons and thumbnails, trailer
      ([[Asset Pipeline Overview]]).

**Gate B passed** (core loop approved by the owner). Then:

## Phase 2: create the game on Roblox (Gate C, OWNER)
No API creates a universe or adds a place, so the owner does this once. Give them these steps.
1. [ ] **OWNER:** close any old Studio window of the game without saving.
2. [ ] **OWNER:** open the start-place build (`build/<Game>.rbxl`, or `build/<Game>Hub.rbxl` when a hub is the start place), File > Publish to
       Roblox As... > **Create new game**. Name it with the working title. Leave it **private**.
3. [ ] **OWNER** (multi-place games): in that Studio, View > Asset Manager > Places > Add New
       Place, named `<Game>: Match` (or `<Game>: <Role>`, so later games never clash).
4. [ ] **OWNER:** open each other place's build, Publish to Roblox As... > the same game >
       **that place's slot** > overwrite. Never "Create new game" twice ([[Publishing]]).
5. [ ] **OWNER:** grant the MCP permissions in the start place's Studio (Assistant > Manage MCP
       Servers > MCP Permissions): Assets read + write; Places (universe place write); Game
       passes read + write; Developer products read + write; Thumbnails read + write. This grant is
       the owner's approval for the uploads in Phase 3.
6. [ ] **OWNER**, only if the agent must read DataStores: Game Settings > Security > Enable Studio
       Access to API Services. Turn it off again after (it makes Studio write live data, and the
       trailer director refuses to run with it on).
7. [ ] `build/` holds only the owner's publish files (`<Game>.rbxl` and `<Game>Hub.rbxl`); agent
       check copies go to the agent's scratchpad ([[Publishing]]).

## Phase 3: the upload list (agent; nothing public, no Robux spent)
Run all of it through Studio MCP `open_cloud_invoke` from the agent's **own** Studio opened on
the published start place. Load Roblox's `rbx-open-cloud-usage` and `rbx-permissions` skills
first. Exact calls: [[Open Cloud Recipes]]. Split the lists across parallel agents
([[Parallel Agents]]).
- [ ] Read the ids: `execute_luau` -> `game.GameId` (universe), `game.PlaceId` (start place),
      `game.CreatorId` (the owner); other places with `GET /cloud/v2/universes/{u}/places`.
      Record them in the repo's handoff and in the case study.
- [ ] Server size per place (place PATCH, `serverSize`). Live for new servers, no republish.
- [ ] Name and description on the start place (`updateMask=displayName,description`). The page
      is private, so the working title is fine for now.
- [ ] Icons (Decal or Image), sounds (Audio), models (Model): `POST /assets/v1/assets`, poll the
      operation, write each id to its config **and** its ledger at once. Only rows without an id
      (audio has a 30-day cap: [[Sound and Music]]).
- [ ] Load the first uploaded icon in an ImageLabel. Blank means the id is a decal id: resolve the
      image id and store that ([[Open Cloud Recipes]]).
- [ ] Page icon (512) and 3-5+ thumbnails (1920x1080), **generated on Atlas Cloud** (StudKit
      `tools/thumbgen`, REQUIRED: plain Studio screenshots are not a finished page) with **real
      Studio captures** as subject references ([[Store Page and Art#Making the art]]). Paid: about
      $2-3 a game; ask the owner for the cap at the gate with the other spends, never skip it for
      lack of a yes,
      uploaded as Open Use Images, then set on the
      start place (`updateMask=icon`, `updateMask=previews`, multipart with the dummy `unused`
      file) ([[Store Page and Art]]).
- [ ] Every game pass and developer product **created off sale** (`isForSale=false`). List what
      exists first: they can never be deleted, so a rerun must not make twins. Ids into the
      store config, then rewrite the ledger and run the checks.
- [ ] Rebuild every place with the new ids. **OWNER:** publish each place into its slot
      (`open_cloud_invoke` can't send a `.rbxl`). Batch every code change before asking, so the
      owner publishes once per round.
- [ ] Check live from the agent's own Studio and the published game: icons show, sounds play
      (after moderation, minutes to hours), meshes load, the Shop still says "Coming soon", both
      creator lists show every item off sale.

## Phase 4: the Gate C playtest (OWNER plays, agent prepares the list)
- [ ] **OWNER:** play the published game from the Roblox app, not Studio, on PC: the core loop,
      every teleport (place to place), save -> leave -> rejoin, the Shop shows "Coming soon".
- [ ] **OWNER:** the same on the phone: windows clear of the thumbstick, the notch edge, the
      frame rate in the heaviest late-game moment ([[Performance and Mobile]]).
- [ ] **OWNER:** two players with an alt: same server or match, see each other, any PVP or
      spectate flow.
- [ ] A **fresh save owns nothing**: no pass or product shows as owned on a new account.
- [ ] The production client on PC has no first-hit freezes (Studio hides them).
- [ ] Write the QA list in plain words the owner understands ([[Working with the Owner]]).

## Phase 5: store page and media
- [ ] **Final name** chosen by the agent (it is the agent's job: [[Store Page and Art]],
      "Naming"), set in `Config/Game` **before** the trailer is assembled and before any
      thumbnail carries text. Title format: an update tag in brackets, then the name, 50 characters
      at most.
- [ ] **Description** (1,000 characters max) in the emoji game-page form: "Welcome to...",
      "HOW TO PLAY:" with one emoji and verb per line, a hook, the like + join-the-group ask. Every
      claim true today. Emoji are fine here and only here ([[Store Page and Art]]).
- [ ] **Promotional text**, 25 characters at most (the input cuts longer text silently).
- [ ] The drafted name, description and promo text saved in the repo (`Config/Game` plus the case
      study), so the next update starts from them.
- [ ] Thumbnails re-checked against the final art (regenerate any that show old art).
- [ ] **Localization** with `/roblox-localize` ([[Localization]]): sentences with numbers or names
      keyed (`Loc`, the loc check, the CSV export), then in the built-in browser the CSV uploaded,
      text capture and translated text on, every auto-translated language added with automatic
      translation of the strings and of the name and description.
- [ ] **OWNER** records the trailer shots once the HUD and visuals are frozen; the agent says
      when it is safe to record and whether a later change needs a re-record ([[Trailer]]).
- [ ] The agent assembles after the final name: the 40 s and 15 s cuts, the 9:16 versions, and the
      **video-slot cut** (brand-only cards, the game's own music). Re-encode so the file is
      **under 100 MB** (a 107 MB file was refused) ([[Trailer]], "Upload").

## Phase 6: content rating
- [ ] `docs/content-rating.json` matches the game as it will launch (store on sale counts).
- [ ] `python "<vault>/Reference/Content Rating/answer_sheet.py" docs/content-rating.json --out docs/content-rating.md`
      exits 0.
- [ ] The agent fills the questionnaire in the built-in browser (owner signed in) from the sheet,
      reads the preview, and checks **Roblox's own label is Minimal or Mild**. If not, change the
      game, not the answer ([[Content Rating]]).
- [ ] **OWNER** says yes, then Send (the answers are the owner's declaration).

## Phase 7: Gate D, going public (OWNER decides)
Give the owner one readiness summary, short, in this shape:
> Ready to go public: name "X" (final), prices below (set, for information), rating Mild, thumbnails and video
> ready, store on sale after your yes. Left: (nothing / item). Your steps: republish, Release.

- [ ] **OWNER:** picks the final name (or leaves it to the agent). Prices are the agent's: never
      ask the owner to set or confirm them ([[Monetization and Pricing]]).
- [ ] Price changes, if any: `PATCH` each pass or product `price`. The Shop's number and Roblox's
      price must agree before anything goes on sale (a mismatch is a launch blocker).
- [ ] Every pass and product `PATCH isForSale=true`; set `Store.onSale = true`; flip the
      "off sale" checks to "on sale"; run the checks; rebuild.
- [ ] **OWNER:** republishes every place.
- [ ] Game Details on the dashboard (agent in the built-in browser after the owner's yes): genre
      and subgenre, the final title, promo text; read each input back, Save, reload
      ([[Game Details Form]]).
- [ ] **OWNER** (dashboard only): the video upload (3 uploads a month; a rejection counts).
- [ ] Home page thumbnail test started with the owner's yes (Thumbnail Personalization,
      [[Open Cloud Recipes]]).
- [ ] A real purchase of the cheapest item on an alt account proves the store end to end. The alt
      may stay in the game afterwards.
- [ ] A line in `docs/releases.md` for the launch.
- [ ] **OWNER:** makes the game public on the Creator Dashboard: the experience's **Manage
      audience** page, **Release publicly on Roblox**, then **Continue**. Never an agent click.

## Phase 8: after public
- [ ] The **under-16 gate**: a new game shows only to verified 16+ players until 100 "highly
      engaged players" have played it (or a 50,000 Robux expedited review). Source: developer
      posts, not official docs, so re-check. Kids' games need it passed: small ads plus friends
      usually get there.
- [ ] **OWNER** confirms the exact ad amount, then the agent creates the ad test ([[Ads]]).
- [ ] Analytics events show in the dashboard's View Events panel; charts fill in about 24 h.
- [ ] Read the first numbers 2 days after the ad test ends, the verdict after about a week
      ([[Post-launch Playbook]]).

## What can wait until launch: the latest point for each step
When the owner asks "does X need doing now?", answer from this table.

| Step | Latest point | Why it can wait (or can't) |
|---|---|---|
| Server size | can wait until launch (Phase 7) | Place PATCH, live for new servers, no republish |
| Name, description, promo text | can wait until launch; the **name** must be final before the trailer is assembled | Place PATCH, live at once |
| Icon, thumbnails | can wait until launch | Asset PATCH, no republish |
| Prices | before anything goes on sale | Price PATCH; the Shop config must match |
| Creating passes and products | before the last pre-launch republish (their ids go into code) | Can't be deleted; off sale they are invisible |
| Putting them on sale | launch (Phase 7) | `isForSale` PATCH plus the `onSale` switch |
| Store switch `onSale` | launch, in the last republish | Code: needs a rebuild and the owner's republish |
| Genre and subgenre | launch, once | Locked for weeks after a save |
| Content rating | before public (Phase 6) | Required to go public; change the game early if it would rate Moderate |
| Trailer recording | after the HUD and visuals freeze | Later HUD or world changes force a re-record |
| Video upload | after the final name | 3 uploads a month, rejections count |
| Home page thumbnail test | at or after launch | Only matters once players see the page |
| Ad test | after public | Needs a public game and the owner's confirmed amount |

## "What's left before public?"
Answer with this list, each line ticked or with the one thing missing:
- [ ] Final name in `Config/Game`, title, description and promo text set
- [ ] Icon and thumbnails current with the final art
- [ ] Every pass and product created; prices set by the agent (ledger) and matching Roblox
- [ ] Content rating sent, Roblox label Minimal or Mild
- [ ] Trailer assembled after the final name; video-slot cut under 100 MB
- [ ] Gate C playtest passed (PC, phone, alt)
- [ ] Last republish done with the store on sale
- [ ] Then the owner's two steps: Release publicly on Roblox -> Continue (Manage audience), and
      the ad amount

## API or dashboard
- **Agent by API:** name, description, server size, icon, thumbnails, home page test, uploads,
  passes and products (create, price, on sale), ads.
- **Dashboard (agent in the built-in browser with the owner's yes):** Game Details (genre,
  subgenre, promo text), the content-rating form.
- **Owner only:** creating the game and its places, publishing `.rbxl` files, MCP permission
  grants, the video upload, making the game public, any spending.

> Example (HarvestHex): Phases 2-3 ran on 2026-11-27 with 5 parallel agents (45 icons, 37
> sounds, 12 models, 6 page images, 29 store items off sale); Gate D on 2026-11-29 added the new
> products from the pricing pass (spins, Starter Pack, unlock skips), two price PATCHes, the wheel rename for the rating, and the trailer re-encode. See
> [[HarvestHex]]. DigPower went public on 2026-11-23 the same way with a single place
> ([[DigPower]]).
