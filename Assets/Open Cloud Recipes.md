---
tags: [assets, api, launch]
---
# Open Cloud Recipes

The Roblox web API calls an agent uses to set up and launch a game, all through Studio MCP
`open_cloud_invoke` (base `https://apis.roblox.com`). A Studio must be open on a **published**
place of the game (the MCP token comes from it), and the owner must have granted the scopes
(Assistant > Manage MCP Servers > MCP Permissions). Load Roblox's `rbx-open-cloud-usage` and
`rbx-permissions` skills first. Never use the owner's cookies. Where each call fits:
[[Launch Checklist]].

Read the ids first: `execute_luau` -> `game.GameId` (universe `{u}`), `game.PlaceId` (start place
`{p}`), `game.CreatorId` (owner userId, or the group); other places with
`GET /cloud/v2/universes/{u}/places`.

## The calls
| Task | Call | Notes |
|---|---|---|
| Name + description | `PATCH /cloud/v2/universes/{u}/places/{p}?updateMask=displayName,description`, body `{"path":"universes/{u}/places/{p}","displayName":..,"description":..}` | Scope `universe.place:write`. On the **start place**: the universe's own name is read-only and follows it. `updateMask=description` alone sets only the text. 409 = the place is open in Team Create: close it, retry |
| Server size | same place PATCH, `updateMask=serverSize`, `{"serverSize": 6}` | Live for new servers, no republish. `GET` it back |
| Upload image / audio / model | `POST /assets/v1/assets`, multipart: body `{"request":{"assetType":"Decal"/"Image"/"Audio"/"Model","displayName":..,"description":..,"creationContext":{"creator":{"userId":".."},"assetPrivacy":"OpenUse"}}}` + file part `fileContent` | Scopes `asset:read`, `asset:write`. Returns an operation: poll `GET /assets/v1/operations/{id}` until `done`, read `response.assetId`. Page icon and previews: **Image, Open Use** (Decal if Image is refused). Group games: `"groupId"` instead of `"userId"` |
| Devices, voice chat | `PATCH /cloud/v2/universes/{u}?updateMask=desktopEnabled,mobileEnabled,tabletEnabled,consoleEnabled,vrEnabled,voiceChatEnabled`, JSON body with those booleans | Scope `universe:write`; read back with `GET /cloud/v2/universes/{u}`. **A new game starts with Console and voice chat on** (DinoDig, 2026-12-03): set them to the store page's choice before launch |
| Page icon | `PATCH /assets/v1/assets/{p}?updateMask=icon`, body `{"request":{"assetId":"{p}","icon":"assets/<image id>"}}` | **Must be multipart with a dummy file part named `unused`** (any small file). A JSON body gives 404. The place version doesn't change |
| Thumbnails | same, `updateMask=previews`, `"previews":[{"asset":"assets/<id>","altText":".."}, ...]` | Same dummy-file trick. The list replaces the old one; its order is the page order. Check with `GET /assets/v1/assets/{p}?readMask=icon,previews` |
| Home page A/B test | `POST /thumbnail-personalization-api/v1/universes/{u}/thumbnails/uploads` (multipart field `files`, scope `universe.thumbnail:write`) -> poll `.../uploads/status?operationIds=..` (`universe.thumbnail:read`), take each `homepageThumbnailId` (not the asset id) -> `POST .../personalization/create` `{"homepageThumbnailIds":[up to 5]}` | Roblox picks one per player and keeps click stats. Later swaps: `.../personalization/update` with the active config id (read with `GET .../personalization?status=Active`) keeps the stats |
| List passes / products | `GET /game-passes/v1/universes/{u}/game-passes/creator?pageSize=50`, `GET /developer-products/v2/universes/{u}/developer-products/creator` | **Always list first**: they can't be deleted, so a rerun must reuse ids, not make twins |
| Game pass | `POST /game-passes/v1/universes/{u}/game-passes`, multipart form fields `name`, `description`, `price`, `isForSale=false`, `isManagedPricingEnabled=false`, `isTrialEnabled=false`, file `imageFile` | Scopes `game-pass:write`/`:read`. Reply `gamePassId`. Rate limit 5/s. Use the circle-safe image |
| Developer product | `POST /developer-products/v2/universes/{u}/developer-products`, fields `name`, `description`, `price`, `isForSale=false`, `isManagedPricingEnabled=false`, optional `imageFile` | Scopes `developer-product:write`/`:read`. Reply `productId`. Rate limit 3/s. Names must be unique |
| Price change / on sale | `PATCH /game-passes/v1/universes/{u}/game-passes/{id}` or `PATCH /developer-products/v2/universes/{u}/developer-products/{id}`, field `price` or `isForSale=true` | Multipart form fields, never a JSON body. On sale only at launch with the owner's yes |
| Ads | `GET /ads-management/v1/campaign-options?universeId={u}&objective=PLAYS` (eligibility, billing accounts with `paymentTypes`, minimum budget $0.95/day), `POST /ads-management/v1/campaigns:validate` then `POST /ads-management/v1/campaigns`, JSON body: `name`, `billingAccountId`, `targetUniverseId`, `objective` PLAYS, `paymentType` CREDIT_CARD, `budget {type DAILY, amountMicros "5000000"}`, `schedule {startTime (not in the past), durationInDays}`, `targeting {audienceType NEW_USERS}`, `creativeAssetIds` (image ids, strings), `idempotencyKey` (UUID); `GET .../campaigns/{id}` and `.../ads` read it back | Scopes `ad.campaign:read/write`, `ad.billing:read`. A group's ad account pays only with ad credit: a group game runs from the owner's personal card account. No bid field (automated). The end is local midnight of day N in the account's time zone, so day 1 is partial. Script: `SpiritDrift/tools/ads/campaign.py`. Exact amount confirmed by the owner first ([[Ads]]) |
| Analytics | `POST /analytics-query-api/v1/universes/{u}/metrics` with `x-api-key` | Not through Studio MCP (no analytics scope there): an owner-made API key ([[Analytics and Data]]) |

## With an owner-made API key (no Studio needed)
**Ask for the key at the first owner gate, before any upload:** it replaces the Studio MCP
permission round trips (in SpiritDrift the owner reopened the place and granted permissions about
5 times). Scopes for a whole game: `asset` read/write, `universe` and `universe.place` write
(publishing), `game-pass` and `developer-product` read/write, `universe.analytics` read, `ad.campaign`
read/write and `ad.billing` read if an ad test is planned. Check it with `introspect` (below).
A place publish that answers `409 Server is busy` goes through on a retry every 45 s, unless the place
has Team Create on and is open in Studio: then turn Team Create off first
(`PATCH /legacy-develop/v1/universes/{u}/teamcreate`, `{"isEnabled": false}`).
The owner can make a **user** API key (Creator Hub > Open Cloud > API Keys; Roblox advises user
keys over group keys). Agents read it from `~\.opencloud\api-key.txt` (the same key publishes
places: "Publishing a place" below), send it as the `x-api-key` header, and never print or commit it.
- **See what a key may do:** `POST /api-keys/v1/introspect` with body `{"apiKey": "<key>"}` returns
  the owner's `authorizedUserId`, `enabled`, `expired` and every scope with its operations and
  `universeIds` / `groupIds`. Run it first, then a read such as `GET /cloud/v2/universes/{u}`.
- **A user key works on a group-owned game** when its scopes allow that universe or group (the
  key's `asset` scope listed `groupIds: ["*"]`).
- **Images for a group game:** upload with `assetType "Image"` and `creationContext.creator.groupId`.
  The asset is the group's, so the game needs no permission grant, and the returned `assetId` is
  the image id (no decal step).
- **Keep a ledger** of uploads (file hash -> asset id) and skip a file already in it: audio
  uploads are limited per month.
- **Badges for free:** each universe gets a free badge quota (5 a UTC day in 2026); read it at
  `GET https://badges.roblox.com/v1/universes/{u}/free-badges-quota` (public, no key). Create with
  `POST /legacy-badges/v1/universes/{u}/badges`, multipart `name`, `description`,
  `paymentSourceType` 1, `expectedCost` 0, `isActive` true and the PNG as `files` (scope
  `legacy-universe.badge` write). With `expectedCost` 0, Roblox refuses rather than charges once
  the day's quota is spent. Example: GemMine's `tools/art/make_badges.py` ([[GemMine]]).
- **Least privilege:** suggest a key with only the scopes the job needs, the one universe, an
  expiry date and the PC's IP. A "select everything" key can delete data stores, ban players,
  run ads and spend Robux on badges.

> Example (DinoDig, 2026-12-02): 46 item icons uploaded as group Images with a user key, all
> Approved within about a minute; `tools/upload/upload.py` (upload, ledger, moderation check, and
> a generator for the Luau icon table).

## Decal id vs image id
An ImageLabel needs the **image** id (`rbxassetid://<id>`).
- **Where the image id is (Decal uploads, 2026-11):** the decal operation's `response.assetId` is the
  DECAL id (it won't load in an ImageLabel). The image id is in `metadata.childOperations[0]`: that
  child op ends `done` with a "1 item failed" error whose `failedItems` lists the image id (reason
  `ModerationPending`). Confirm with `GET /assets/v1/assets/{imageId}` (assetType Image, moderation
  Approved) and a PreloadAsync test in your own Studio.
  > Example (SpiritDrift): 31 icons, all resolved this way (`art/icons/uploads.json`).
- **Group-owned game = group creator:** with Studio's MCP token on a group-owned place, a
  `creator.userId` upload fails with 403 "User not authenticated" even though the `asset:write`
  scope probe passes; use `creator.groupId`. Open Cloud Decal uploads usually return
an id that works directly, but a Creator Store **decal** id is not its image id (e.g. decal
100000003 -> image 100000001). After the first upload, load one in your own Studio
(`ContentProvider:PreloadAsync`, then check it shows). If it stays blank, resolve it: insert the
decal in Studio and read its `Texture`, then store that image id (keep the decal id in the ledger).

## Images in-game without a Decal upload
A game thumbnail's asset id won't load as `rbxassetid://`, but
`rbxthumb://type=Asset&id=<id>&w=768&h=432` does (768 x 432 max). Roblox downsizes every uploaded
image to 1024 px.

## Reading DataStores
`execute_luau` in Edit with Studio API access on. Example: a feedback store with one key per UTC
day (`"Day_" .. utcDay`) ([[Analytics and Data]]). Turn the access off again after.

## Publishing a place (an owner API key)
Studio MCP can't send a `.rbxl`, but the Place Publishing API can, with an API key the owner makes
once: Creator Hub > Open Cloud > API Keys, the experience's **universe-places: write** permission (no
IP limit, or the PC's IP). The key lives in `~\.opencloud\api-key.txt`, never in a repo, never
printed. Then the agent publishes each place itself, so the owner no longer has to after each round:
```
POST https://apis.roblox.com/universes/v1/{u}/places/{p}/versions?versionType=Published
x-api-key: <the key>      Content-Type: application/octet-stream      body: the .rbxl file
```
Reply `{"versionNumber": N}`. `versionType=Saved` makes a version without publishing it. A bad publish
is undone in the Creator Hub (the place > Version History > Restore). Rebuild from the committed
branch right before publishing, and publish every place of the game in the same round.
> Example (SpiritDrift, 2026-12-02): the owner added the key; main place version 16 and race place version
> 8 were published from `build/` with curl, the key read from the file into a shell variable.

## Not in Open Cloud (dashboard or owner only)
Creating a universe or adding places, publishing a `.rbxl` through Studio MCP (an owner API key can:
above), genre and subgenre, promo text, the
video upload (3 a month), the maturity questionnaire, making the game public, earnings,
moderation, collaborators. Dashboard pages can be filled by the agent in the built-in browser with
the owner signed in and the owner's yes ([[Game Details Form]], [[Content Rating]]).

## Keep a ledger
Rule: every created id goes into a file the checks read (`docs/robux-ids.tsv` as kind / key / name /
price / id, `art/sound/uploads.json`, `art/icons/uploads.json`, `art/thumbnails/README.md`), at the
moment it is created. Config, ledger and Roblox can't drift apart; a store-ledger tool rewrites the
TSV from the config and the checks fail while they differ ([[Asset Pipeline Overview]]).

> Example: HarvestHex created 29 items off sale in one pass, then 6 more at launch, and PATCHed two
> prices ([[HarvestHex]]). DigPower found the multipart dummy-file trick ([[DigPower]]).
