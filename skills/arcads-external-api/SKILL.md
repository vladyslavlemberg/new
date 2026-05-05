# Arcads External API — Skill

Generate AI video and image assets via the Arcads external API. Supports Seedance 2.0, Sora 2, Veo 3.1, Kling 3.0, Grok Video, and Nano Banana.

## Setup

- API base: `https://external-api.arcads.ai`
- Auth: HTTP Basic — `ARCADS_API_KEY` as username, empty password. Or use `ARCADS_BASIC_AUTH` (pre-encoded `Basic ...` header).
- Store credentials in `.env` — never commit or share in chat.
- Run `./scripts/check-arcads-env.sh` to verify connectivity.

## Session initialization

At the start of each session that will generate assets:
1. Read `MASTER_CONTEXT.md` for brand voice, default product ID, credit costs, and accumulated learnings.
2. Create or reuse a dated folder + project: **"Arcads API - YYYY-MM-DD"**.
   - `GET /v1/products/{productId}/folders` — check for existing dated folder first.
   - `POST /v1/folders` → `POST /v1/projects` if not found.

## Model decision tree

| User goal | Model | Endpoint | Prompt library |
|-----------|-------|----------|----------------|
| UGC selfie video (person talking to camera) | Seedance 2.0 | `POST /v2/videos/generate` | `prompting/prompt-library/seedance-2-ugc.md` |
| Premium product reveal (dark/moody) | Seedance 2.0 | `POST /v2/videos/generate` | `prompting/prompt-library/seedance-2-premium-reveal.md` |
| Product hero / elemental | Seedance 2.0 | `POST /v2/videos/generate` | `prompting/prompt-library/seedance-2-product-hero.md` |
| Studio lookbook | Seedance 2.0 | `POST /v2/videos/generate` | `prompting/prompt-library/seedance-2-studio-lookbook.md` |
| Feature walkthrough / demo | Seedance 2.0 | `POST /v2/videos/generate` | `prompting/prompt-library/seedance-2-feature-walkthrough.md` |
| Text-only video (no image input) | Sora 2 | `POST /v2/videos/generate` | `prompting/prompt-library/sora-2.md` |
| Video from start frame / animate photo | Veo 3.1 or Kling 3.0 | `POST /v2/videos/generate` | `prompting/prompt-library/veo-3-1.md` or `kling-3.md` |
| Still image (influencer, product still) | Nano Banana 2 | `POST /V2/images/generate` | `prompting/prompt-library/nano-banana.md` |
| Influencer recreation | Nano Banana 2 → video | image then video | `prompting/prompt-library/influencer-recreation.md` |
| Product showcase | Nano Banana 2 → video | image then video | `prompting/prompt-library/product-showcase.md` |
| Character sheet | Nano Banana 2 | `POST /V2/images/generate` | `prompting/prompt-library/character-sheet.md` |
| UGC selfie style | Seedance 2.0 | `POST /v2/videos/generate` | `prompting/prompt-library/ugc-selfie-style.md` |
| UGC product selfie | Seedance 2.0 | `POST /v2/videos/generate` | `prompting/prompt-library/ugc-product-selfie.md` |
| Analyze a video style | — | — | `prompting/analyze-video/SKILL.md` |
| Clone an ad | Seedance 2.0 | `POST /v2/videos/generate` | `prompting/clone-ad/SKILL.md` |

See `reference.md` for full API docs, request bodies, and field compatibility tables.

## Mandatory pre-generation gates

Complete all three gates **before** firing any generation call:

### Gate 1 — Dialogue approval (speaking videos only)

Extract all dialogue lines into a numbered block with beat labels:

```
Beat 1: "Opening line here."
Beat 2: "Second line here."
Beat 3: "Closing line here."
```

Verify word count fits the target duration (~2–3 short sentences per 15 seconds). **Wait for explicit user confirmation before proceeding.**

### Gate 2 — Credit cost estimate

Show a breakdown citing sources (logs at `logs/arcads-api.jsonl`, `MASTER_CONTEXT.md` pricing table, or ask user):

```
Model: Seedance 2.0 — 15s × 0.06 credits/sec = ~0.9 credits
Variations: 1
Total estimate: ~0.9 credits
Source: MASTER_CONTEXT.md pricing table
```

Always label as **estimate** — Arcads has no billing endpoint. **Wait for explicit user go-ahead.**

### Gate 3 — Generation count

Confirm how many variations. Each variation = separate API call. Default: 1.

## Image model selection gate (Nano Banana)

Before Nano Banana calls, confirm:
- **Default:** `nano-banana-2` (Nano Banana 2, ~0.03 credits, ~35s)
- **Alternative:** `nano-banana` (Nano Banana Pro — user must request this explicitly)

## Image QA

After every Nano Banana generation, visually inspect the image:
- Hands, fingers, limb count
- Face — symmetry, eyes, ears
- Merged objects or artifacts

If defective → regenerate with refined prompt. Up to **2 retries** (3 total attempts). Retries are billed; skip second credit confirmation but note the retry.

## Influencer / character recreation flow

1. Generate still image (Nano Banana 2) with reference image → show user for approval.
2. **Never skip approval** — video is expensive, stills are cheap.
3. After approval → upload approved still as `startFrame` (Veo 3.1 / Kling 3.0) or `referenceImages` (Seedance 2.0) for video generation.

## Logging

Log every generation call to `logs/arcads-api.jsonl`:

```json
{"ts":"2026-05-05T10:00:00Z","model":"seedance-2.0","endpoint":"/v2/videos/generate","assetId":"...","creditsCharged":0.9,"durationSec":15,"status":"generated"}
```

## File map

```
skills/arcads-external-api/
├── SKILL.md                              ← this file
├── reference.md                          ← API routes, DTOs, polling, errors
└── prompting/
    ├── guide.md                          ← marketing brief → prompt workflow
    ├── brand-voice-starter.md            ← brand voice template
    ├── analyze-video/
    │   ├── SKILL.md                      ← reverse-engineer video styles
    │   └── scripts/extract-frames.sh
    ├── clone-ad/
    │   └── SKILL.md                      ← clone an existing ad
    └── prompt-library/
        ├── seedance-2.md                 ← Seedance 2.0 platform rules
        ├── seedance-2-ugc.md
        ├── seedance-2-premium-reveal.md
        ├── seedance-2-product-hero.md
        ├── seedance-2-studio-lookbook.md
        ├── seedance-2-feature-walkthrough.md
        ├── sora-2.md
        ├── veo-3-1.md
        ├── kling-3.md
        ├── nano-banana.md
        ├── influencer-recreation.md
        ├── product-showcase.md
        ├── character-sheet.md
        ├── ugc-selfie-style.md
        └── ugc-product-selfie.md
```
