# UGC Product Selfie — AI Influencer Holding Product

**Use when:** You want a UGC-style selfie still image that shows an AI influencer character holding or using a product. Combines the character hero image, product photo, and style references into a single Nano Banana 2 image.

## What this produces

A still image (via `POST /V2/images/generate`) showing a specific AI influencer holding or interacting with a product in an authentic, unpolished selfie style. The image is designed to look like a real person posted it on Instagram.

## Inputs needed

1. **Character hero image** — from `references/influencers/` (the 01-hero-front.jpg from the character sheet)
2. **Product photo** — from `references/products/` (front-facing product shot)
3. **Style references** (2-4 images) — from `references/aesthetics/` (mood boards, lighting references)

Upload all reference images via `POST /v1/file-upload/get-presigned-url` before generating.

## The prompt formula

The prompt must fight the AI's tendency toward polish. Include explicit imperfection cues throughout.

**Template:**
```
UGC selfie-style photo. {{PERSON_DESCRIPTION_FROM_CHARACTER_SHEET}} —
{{SKIN_TEXTURE_CUES}}.

Holding the product @(img1) in their {{HAND_POSITION}}.
{{PRODUCT_PLACEMENT_DETAIL}}.

Setting: {{LIVED_IN_LOCATION}} — {{BACKGROUND_DETAIL_1}}, {{BACKGROUND_DETAIL_2}}.

Lighting: {{NATURAL_LIGHTING_DESC}} — uneven, slightly overexposed on one side.

Camera: phone selfie, held at arm's length. {{ARM_VISIBILITY}}.
{{FRAMING_DESC}}.

Technical imperfections: {{FLAW_1}}, {{FLAW_2}}, {{FLAW_3}}.

Expression: {{AUTHENTIC_EXPRESSION}}.

Avoid: studio lighting, stock photo aesthetics, perfect skin, centered
framing, professional photography, hands with wrong finger count,
distorted product, extra limbs.
```

**Skin texture cues (mandatory — pick 2-3):**
- "visible pores on the nose and cheeks"
- "slight unevenness in skin tone"
- "minor undereye shadows"
- "hint of natural oils on the T-zone"
- "light scatter of freckles"

Do NOT use: acne, blemishes, redness, breakouts.

**Product placement options:**
- "right hand extended toward camera, product facing lens, label readable"
- "both hands cradling the product, label visible between thumbs"
- "product held at chest height, person looking slightly down at it then back to camera"

**Technical imperfections (pick 2-3):**
- "motion blur on the edges of the frame"
- "slight overexposure on the window side"
- "soft focus on background"
- "grain visible in shadow areas"
- "slightly off-center framing, right shoulder cuts the frame"
- "lens flare from the light source"

## Generation call

Generate 3 variations per session (separate API calls):

```bash
# For each of 3 variations:
source .env && curl -sS -X POST \
  -H "Authorization: $ARCADS_BASIC_AUTH" \
  -H "Content-Type: application/json" \
  -d '{
    "productId": "...",
    "prompt": "{{PROMPT}}",
    "model": "nano-banana-2",
    "aspectRatio": "9:16",
    "referenceImages": [
      "{{CHARACTER_HERO_FILE_PATH}}",
      "{{PRODUCT_PHOTO_FILE_PATH}}",
      "{{STYLE_REF_1_FILE_PATH}}",
      "{{STYLE_REF_2_FILE_PATH}}"
    ],
    "projectId": "..."
  }' \
  "https://external-api.arcads.ai/V2/images/generate"
```

**Note:** Always upload fresh per generation. Reusing `filePath` values across calls causes HTTP 500 errors.

## QA checklist (mandatory)

After each generation, inspect for:

- [ ] **Character likeness** — matches the hero reference photo
- [ ] **Product visible and readable** — not distorted, label legible
- [ ] **Hand anatomy** — correct number of fingers, natural grip
- [ ] **Authentic imperfection** — doesn't look like a polished ad
- [ ] **Composition** — person and product both well-framed
- [ ] **Expression** — genuine, not plastic or overly posed

If defective, regenerate with corrective constraints (up to 2 retries per image).

## Credit cost

~0.09 credits per 3-variation batch (0.03 × 3 at Nano Banana 2 pricing).

## After the selfie: video option

Approved stills can become video:

- **Veo 3.1 with `startFrame`** — animates from the exact approved still, preserving character
- **Sora 2** — use for longer content (up to 20s) where exact frame match isn't needed

See [influencer-recreation.md](influencer-recreation.md) for the video generation step.
