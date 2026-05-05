# Product Showcase — AI Person with Product

**Use when:** The user wants a video of an AI person holding, using, or demonstrating a physical product. The workflow generates a still image first (person + product), gets user approval, then generates the video.

## The workflow

1. Collect product images and user intent
2. Compose a Nano Banana image prompt (person + product)
3. Generate still image via `POST /V2/images/generate`
4. QA and get user approval
5. Upload approved still as `startFrame`
6. Generate video via `POST /v2/videos/generate`

## Step 1: Gather inputs

Ask the user for:
- **Product images** — photos of the item from different angles (front, side, back, in use)
- **What they're demonstrating** — unboxing? applying? holding? reviewing?
- **Video style** — UGC selfie? Professional demo? Lifestyle shot?
- **Person description** — or select from `references/influencers/` if one exists

## Step 2: Compose the Nano Banana prompt

The prompt must describe BOTH the person AND the product interaction in detail.

**Template:**
```
{{AGE_GENDER}} with {{HAIR_AND_SKIN_DESC}} — {{SKIN_TEXTURE_CUES}}.
{{OUTFIT_DESC}}.
{{HOW_THEY_HOLD_OR_USE_PRODUCT}}: the product @(img1) is clearly visible,
{{PRODUCT_POSITION}} — in-focus, {{PRODUCT_DETAIL_VISIBLE}}.
{{SETTING_DESC}}.
{{LIGHTING_DESC}}.
{{EXPRESSION_DESC}}.
Avoid: distorted hands, extra fingers, merged product edges, blurry label.
```

**Critical product placement rules:**
- The product must be **clearly visible, in-focus, natural grip**
- Describe the exact hand position: "right hand gripping the bottle at the middle, label facing camera"
- Include what's readable: "the product label is sharp and readable"
- State what NOT to do: "the product shape must not be distorted"

**Hand anatomy guidance (critical for QA):**
- Always specify: "exactly two hands visible" or "right hand only visible"
- Add: "five fingers on each visible hand, anatomically correct"
- Natural grips: "wrapped grip," "pinch grip at the top," "both hands cradling the base"

## Step 3: Generate the still

```bash
source .env && curl -sS -X POST \
  -H "Authorization: $ARCADS_BASIC_AUTH" \
  -H "Content-Type: application/json" \
  -d '{
    "productId": "...",
    "prompt": "{{PROMPT}}",
    "model": "nano-banana-2",
    "aspectRatio": "9:16",
    "referenceImages": ["{{PRODUCT_IMAGE_FILE_PATH}}"]
  }' \
  "https://external-api.arcads.ai/V2/images/generate"
```

### QA checklist (mandatory)

After generation, inspect for:

- [ ] **Product visible and in-focus** — label readable, shape correct
- [ ] **Hand anatomy** — correct number of fingers, natural grip position
- [ ] **Product edges** — not melted, merged with hand, or distorted
- [ ] **Face** — no duplicated or distorted features
- [ ] **Overall composition** — person and product both look natural together

If defective, regenerate with a refined prompt correcting the specific issue (up to 2 retries).

## Step 4: User approval gate

Show the approved still and ask: "Does this look right — person, product position, and composition? Approve to proceed to video."

**Never proceed to video without explicit approval.**

## Step 5: Generate video

Upload the approved still via presigned URL, then generate video using it as the starting frame.

**For Veo 3.1 (recommended — animates from the exact still):**
```json
{
  "model": "veo31",
  "productId": "...",
  "prompt": "{{VIDEO_PROMPT}}",
  "resolution": "720p",
  "aspectRatio": "9:16",
  "startFrame": "{{APPROVED_STILL_FILE_PATH}}"
}
```

**Video prompt structure:**
```
The person in the starting frame {{WHAT_THEY_DO_IN_VIDEO}}.
The product @(img1) remains visible and in focus throughout.
{{CAMERA_BEHAVIOR}}. {{DIALOGUE_OR_VOICE_IF_ANY}}.
{{MOTION_CUES — at least 3-4 natural human movement cues}}.
No subtitles, no captions, no text overlays.
```

**Motion cues (mandatory for Veo — prevents mannequin effect):**
- "Briefly breaks eye contact with camera, glances at the product, then back"
- "Adjusts grip on the product"
- "Shifts weight slightly"
- "Nods while speaking"
- "Raises eyebrows for emphasis"

## Marketing context via Arcads product

If the product is already set up in Arcads, the `productId` provides text context (name, description, features, target audience) that the API uses for script/scene generation. This is separate from the visual reference images — you still need to upload product photos for visual generation.

## Alternate paths

**For Sora 2** (style inspiration, not exact frame):
- Use `refImageAsBase64` with the product photo
- Sora 2 will use it as style reference, NOT as a starting frame
- Character consistency is NOT preserved from Sora reference images

**For Seedance 2.0** (best for UGC style):
- Use `referenceImages` with the product photo (and optionally the person photo)
- See [seedance-2-ugc.md](seedance-2-ugc.md) for the 9-layer UGC formula
