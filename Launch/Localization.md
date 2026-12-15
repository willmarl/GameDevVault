---
tags: [launch, localization]
---
# Localization

How a game reaches players in other languages: write the text in English, key the sentences
automatic translation can't handle, and let Roblox translate the rest. The procedure (the code pass
and the Creator Hub setup) is the `/roblox-localize` skill (`Skills/roblox-localize/SKILL.md`).
Every StudStart game starts with the code layer (`Loc`, a Text table per feature, the loc check,
the CSV export; StudStart's `template/docs/localization.md`), and the catalog's features come
keyed, so the code pass is only the game's own sentences.
Do it before Gate D ([[Launch Checklist]]).

## How Roblox translates
- **Automatic translation** translates whole strings. Fixed text ("Garage", "Not now") is captured
  while people play (or uploaded) and translated as it is.
- A sentence with a changing part ("+34 scrap", "Claim Day 3", "Cinderpup joined you!") is a new
  string every time, so it never matches a translation. These sentences get a **key**: the English
  source with parameters ("+{1} scrap") goes into the cloud localization table, Roblox translates the
  source once, and the game fills the parameters in at runtime (`Translator:FormatByKey`).
- Text capture and the uploaded table both feed one cloud table per game. Automatic translation fills
  every blank cell and never overwrites a manual translation.
- Quotas: an initial and a monthly character quota, shown on the dashboard's Languages tab.

## The code rule
- **Fixed text** stays a plain string in UI code. Do nothing.
- **A sentence with a changing part** gets a key in a Text table (`core` for shared code, one per
  feature), and the code shows `Loc.t(key, args)`; text the server builds for a player goes through
  `Loc.forPlayer(player, key, args)`.
- **One sentence, one key.** Never join translated pieces with `..`: word order differs between
  languages.
- **Plurals:** two keys (`one`, `many`), or a wording one form fits ("Spirits: {1}").
- **Numbers come preformatted** the game's way ("1,900", "12.5K", "3:42"), never raw.
- **Names stay English:** creatures, bosses, zones, items, players and other proper nouns are
  parameters, never part of the source.
- **Literal keys only** (`Loc.t("garage.bought")`, never a built key), so the check can find them.
- **Translate once, at the edge.** A remote carries data (a level, a name, an amount, a reward
  list, a key and its args), never a finished sentence. The side that shows the text translates
  it: the client with `Loc.t`, the server with `Loc.forPlayer` only for text it shows as is (a
  toast). A sentence translated on one side and wrapped in a keyed sentence on the other is
  translated twice, or leaves English inside a translated sentence (the SpiritDrift example below).
- **Translator context:** an entry can carry an example (`{ s = ..., ex = ... }`) that says what each
  parameter is and where the text shows.
- **Keep out of keys:** dev-only text, analytics names, saved data, ids, the trailer's captions.
- Pure shared modules can return parts (or a key and args) and let the client call `Loc.t`.

> Example (SpiritDrift): 295 keys, 2026-12-03. A server message about who
> wrecked you first sent "Lv 6 Porchbolt" already translated, and the client then keyed its own
> sentence around it: a double translation. The fix: the server sends the parts
> (`{ lv = "6", name = "Porchbolt" }`) and one keyed sentence uses them. The rule is in the header
> of StudStart's `Loc` module, so every game starts with it.

## Fitting longer languages
German and Portuguese run about 30% longer than English; Russian more.
- A label showing a sentence in a fixed box needs `TextScaled` with a max size, or wrapping, or room
  to spare, or StudKit's `fitText`; `Loc.fitSize` / `Loc.fitLines` pick a size that fits, or two
  lines rather than text under the floor. Never size a box to the English text's width.
- Check it in Studio with a long language or a pseudo-locale (Test > emulation / localization tools).

## At runtime
- English players always get the code's own English, so a cloud table one upload behind never shows
  stale English. Other languages show the table's translation; any failure falls back to English.
- Studio has no cloud translations: it shows English unless you emulate a translated language.

## Known limits
- Automatic text capture also sees keyed labels and may capture number variants; Roblox drops stale
  unedited auto-captured strings when "remove stale entries" is on.
- A name shown alone (a nameplate) is fixed text, so it may get translated. To keep it English, add
  it to the table with a manual translation equal to the English.
- Text that UI-kit components build inside themselves ("Day 3", "x5") stays English until the kit
  takes a sentence from the game.

## The Creator Hub side
- The CSV upload saves about 50 new entries per try, then reports "upstream request timeout":
  reload and upload the same file until nothing is left to add
  ([[Launch and Marketing Lessons#The CSV upload stopped at 50]]).
- Simplest upload: the built-in browser's `file_upload` tool sets the CSV straight on the Table
  Management page's `input[type=file]` (no `hub.js` paste needed for this step). Then click
  Confirm; re-upload once to see `Added entries: 0` and Cancel. 274 entries went in one try
  (Gold Rush Factory, 2026-12-15).
- Default languages: every language Roblox auto-translates English into (18 in 2026-12), each with
  automatic translation of the strings and of the experience information (name and description).
- Players see the translations once the build with the keyed code is published.

> Example (SpiritDrift): the CSV, settings and 18 languages set up in the built-in browser on
> 2026-12-03; every language showed 100% complete the same day.
