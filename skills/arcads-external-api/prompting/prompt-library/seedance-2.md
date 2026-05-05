# Seedance 2.0 — platform guide for Arcads

**Endpoint:** `POST /v2/videos/generate` with `"model": "seedance-2.0"`  
**Asset type on responses:** `seedance_20`  
**Poll:** `GET /v1/assets/{id}`

## API parameters

| Parameter | Required | Values | Notes |
|-----------|----------|--------|-------|
| `model` | yes | `seedance-2.0` | |
| `productId` | yes | UUID | |
| `prompt` | yes | 100–260 words | See prompt rules below |
| `aspectRatio` | no | `9:16`, `16:9` | Default: `9:16` |
| `duration` | no | 4–15 (integer) | Seconds; default 15 for no-dialogue styles |
| `resolution` | no | `480p`, `720p` | Default: `720p` |
| `referenceImages` | no | array of filePath | Max 3; mutually exclusive with `referenceVideos` |
| `referenceVideos` | no | array of filePath | Max 3 (but only 1 works in practice); mutually exclusive with `referenceImages` |
| `referenceAudios` | no | array of filePath | Max 3; can combine with either ref mode |
| `audioEnabled` | no | boolean | Enable speech/audio output |
| `projectId` | no | UUID | Assign to session project |

## Prompt structure

**Formula:** Subject + Action + Camera + Style + Constraints

```
[WHO/WHAT] [doing WHAT] [HOW they move]. [CAMERA framing and movement].
[STYLE/TONE anchor — 1-2 keywords]. [CONSTRAINTS — what to avoid].
```

**Motion specificity:** Use degree adverbs to communicate intensity:
- "turns her head **slowly**" not just "turns her head"
- "**deliberately** picks up the product" not just "picks it up"
- "**quickly** glances at camera, then back down"

**Timestamps for multi-beat sequences:**
```
[00:00] Opening beat description.
[00:05] Second beat description.
[00:10] Third beat — closing action or kicker.
```

**Product reference token:** When passing `referenceImages`, include `@(img1)` in the prompt text:
```
The product @(img1) must remain visually unchanged in every shot.
```

## Prompt rules

### Word count
- **Minimum:** 100 words — below this, the model lacks enough direction
- **Maximum:** 260 words — above this, the model may ignore later instructions
- Sweet spot: 140–200 words

### Forbidden words (avoid entirely)
Do NOT use: `cinematic`, `professional`, `stunning`, `8k`, `studio`, `perfect`

These words pull output toward generic stock-footage aesthetics and undermine authenticity.

### Style anchors (use instead)
Use at least one of: `documentary`, `photorealistic`, `handheld`, `observational`, `vérité`, `authentic`, `candid`

### Consistency anchor (when using reference images)
Always include: `"The product from @(img1) must remain visually unchanged in every shot."`

## Duration → script length table

| Script length | Duration |
|---------------|----------|
| 1–8 words | 4–5s |
| 9–15 words | 6–8s |
| 16–25 words | 9–12s |
| 26–35 words | 13–15s |
| **36+ words** | **Too long — split into multiple clips** |

For **no-dialogue** styles (product hero, premium reveal, studio lookbook): default to **15s**.

## Mutually exclusive reference modes (confirmed 2026-04-09)

`referenceVideos` and `referenceImages` **cannot be combined** in the same request. Sending both returns `HTTP 500 UNKNOWN_ERROR`.

| Mode | Use when |
|------|----------|
| **Image-to-video (i2v)** — `referenceImages` only | You have a still photo (influencer, product) to animate |
| **Video-to-video (v2v)** — `referenceVideos` only | You have an existing video clip to use as style reference |
| `referenceAudios` | Can combine with either mode |

## Style template directory

| Template | File | Use when |
|----------|------|----------|
| UGC selfie-style (9-layer formula) | [seedance-2-ugc.md](seedance-2-ugc.md) | Person reviews/uses product on camera |
| Premium product reveal (dark void) | [seedance-2-premium-reveal.md](seedance-2-premium-reveal.md) | Dramatic no-person product launch |
| Product hero (elemental effects) | [seedance-2-product-hero.md](seedance-2-product-hero.md) | Product with water/ice/mist effects |
| Studio lookbook (voiceover) | [seedance-2-studio-lookbook.md](seedance-2-studio-lookbook.md) | Polished model showcase |
| Feature walkthrough (demo) | [seedance-2-feature-walkthrough.md](seedance-2-feature-walkthrough.md) | Person demonstrates product features |

## Adaptation checklist (all Seedance 2.0 prompts)

- [ ] **Word count** between 100–260
- [ ] **Aspect ratio** specified (`9:16` or `16:9`)
- [ ] **Duration** set based on script length (or 15s for no-dialogue)
- [ ] **Resolution** set to `720p` (default)
- [ ] **At least one style anchor** present (documentary, photorealistic, handheld, etc.)
- [ ] **No forbidden words** (cinematic, professional, stunning, 8k, studio, perfect)
- [ ] **Motion is explicit** — use degree adverbs, not generic actions
- [ ] **Timestamps** used if prompt has multiple beats
- [ ] **`@(img1)` consistency anchor** present if using `referenceImages`
- [ ] **Reference mode** is i2v OR v2v, not both
- [ ] **`audioEnabled`** confirmed with user before generating talking-head videos
