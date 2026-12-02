---
tags: [assets, images, archive]
---
# ForgeGUI

**Archived reference.** A paid image/3D/audio generation service with an MCP connector. It is
superseded for game-page art by StudKit `tools/thumbgen` (below), and the owner's own image
generator makes the UI icons and branding ([[Environment]], [[Icons and Images]]). Kept for the facts and the price check.

> Example (DigPower): Forge made the concept art, the thumbnails and the icon.

## Before depending on a paid tool
Check what it really is (OSINT the outputs and storage) and whether it is worth its price against
the direct APIs. Its credits are the owner's money: confirm before spending
([[Owner Preferences#Money and spending]]).

## What it really is (checked 2026-11-24)
- **Images come from Google's Gemini image models.** Every output carries Google-signed C2PA
  content credentials ("Created by Google Generative AI", "Applied imperceptible SynthID
  watermark") and the IPTC credit "Made with Google AI". Sizes are 1376x768 (16:9) and 1024x1024
  (1:1): the 1K sizes of the Gemini 3 family (3.1 Flash Image, 3.1 Flash Lite Image, 3 Pro Image;
  2.5 Flash Image would be 1344x768). The exact model isn't embedded.
- **3D** goes through a "private provider pipeline" with a provider rig; its planned retarget
  profile is named `tripo-humanoid-to-r15`, so 3D is very likely Tripo.
- Storage is a **public Supabase bucket** (unguessable UUID paths, but anyone with the URL can
  open the file). Free-credit generations may go in Forge's public catalog.
- What Forge adds: Roblox-tuned prompts per type (thumbnail, icon_gfx, mixed cut-outs with a
  transparency check, badges, gamepasses, clothing templates), a style system, refunds on failed
  generations, Roblox publishing, music/SFX and 3D in one place.

## Price per image (official pages, 2026-11-24)
| Option | Per image |
|---|---|
| ForgeGUI (10 credits/image) | Starter: $0.169 monthly ($16.90 for 100) or $0.080 on the yearly plan; Studio: $0.100 / $0.067; Team: $0.130 / $0.060 |
| Gemini 3.1 Flash Image, direct | $0.034 (1K), $0.050 (2K); batch $0.017 |
| Gemini 3 Pro Image, direct | $0.134 (1K/2K), $0.24 (4K) |
| Gemini 2.5 Flash Image, direct | $0.039 |
| xAI Grok Imagine | from $0.02 (official "starting at"); Image 2.0 $0.04-0.08 (third-party) |
| OpenAI gpt-image-2.6 | token-billed: $30 / 1M image output tokens (per-image depends on quality and size) |
| Flux 2 Klein on your own GPU | free (electricity) |

**Verdict:** at a few dozen images a month, direct APIs cost a few dollars with no subscription;
Forge only pays off on a yearly plan with heavy use, or for its 3D/music/publishing extras.

## The replacement: StudKit `tools/thumbgen`
ForgeGUI's value is its prompt templates and reference roles, so StudKit now has both:
`tools/thumbgen/prompts/{thumbnail,icon}.md` + `gen_images.py`, any image model on Atlas Cloud
with one key (`~/.atlascloud/api-key.txt`). Presets `nb2` / `nb2-lite` / `nbpro` (Nano Banana);
`--dry-run` shows the prompts for free. First test: 2 thumbnails in ~75 s, same look as Forge's.
Atlas Cloud's Cloudflare blocks Python's default user agent (error 1010): send a named one. See
[[Store Page and Art]].

## Practical notes
- Credits run out: a call fails with "insufficient credits": stop paid calls and tell the owner.
- References: upload a reference image (`image_upload_authorize` -> upload -> register) and pass
  its id. A reference from an old account isn't found on a new one: re-upload.
- Thumbnails: the hero image as the style reference gave consistent concepts (1376x768), centre
  cropped to 16:9 and scaled to 1920x1080.
- If a tool claims Roblox focus, look at its MCP prompts and tools first; if they don't help (Forge
  didn't for UI or map layout), use StudKit, screenshots and footprint maths in code
  ([[UI and HUD Rules]], [[World and Level Layout]]).
- Uploading to Roblox isn't needed through Forge: Open Cloud does it ([[Open Cloud Recipes]]).
