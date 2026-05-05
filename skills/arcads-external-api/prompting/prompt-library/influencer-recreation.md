# Influencer Recreation from Reference Image

**Use when:** The user provides a photo of a real person (or character) and wants to recreate that person's appearance in AI-generated content via Arcads.

## The two-step workflow

1. **Step 1:** Generate a still image via Nano Banana using the reference photo
2. **Step 2 (after approval):** Use the approved still as a `startFrame` for video via Veo 3.1 or Sora 2

**Never skip the approval step.** Video is expensive. Stills are cheap to iterate.

## Step 1: Analyze the reference photo

When the user shares a reference photo, systematically examine:

- **Face:** face shape, eye color and shape, nose shape, lip shape, jawline, cheekbones
- **Hair:** color, texture, length, style (straight/wavy/curly), any distinctive features
- **Skin:** tone (use descriptive language, not "white/black"), texture, any distinguishing features
- **Body:** build type, approximate height/proportions
- **Makeup/grooming:** level of makeup, facial hair, brows
- **Lighting in reference:** note how they're lit to preserve it in generation
- **Overall energy:** casual, professional, editorial, candid, etc.

## Step 2: Write the recreation prompt

Compose a **dense paragraph** (80–150 words) combining all observations:

```
{{AGE_RANGE}}-year-old {{GENDER}}, {{FACE_SHAPE}} face with {{EYE_DESC}} eyes,
{{NOSE_DESC}}, {{LIP_DESC}}. {{HAIR_DESC}} hair. {{SKIN_TONE_DESC}} skin with
{{SKIN_TEXTURE_CUES}}. {{BUILD_DESC}}. {{MAKEUP_GROOMING_DESC}}.
{{OUTFIT_DESC}} (simple, not the focus).
{{EXPRESSION_DESC}}.
{{LIGHTING_DESC}}.
Reference image provided — match this person's exact appearance.
```

**Prompting principles:**
- Use **specific visual language**, not vague adjectives ("almond-shaped hazel eyes" not "pretty eyes")
- Describe lighting as physics: "soft diffused light from camera-left creating gentle shadows on the right cheek"
- Include at least one texture cue: "visible pores," "slight unevenness in skin tone," "fine lines near the eyes"
- Do NOT use real people's names — describe only visual features

## Step 3: Generate the still

Use `POST /V2/images/generate`:

```json
{
  "productId": "...",
  "prompt": "{{RECREATION_PROMPT}}",
  "model": "nano-banana-2",
  "aspectRatio": "{{ASPECT_RATIO}}",
  "referenceImages": ["{{UPLOADED_REFERENCE_FILE_PATH}}"]
}
```

Upload the reference photo via `POST /v1/file-upload/get-presigned-url` first.

### QA checklist (mandatory)

After generation, inspect for:
- [ ] Face matches the reference (same bone structure, eye shape, hair)
- [ ] Correct hand anatomy (if hands visible)
- [ ] No merged or duplicated facial features
- [ ] No extra limbs
- [ ] Natural skin texture (not overly smooth or plasticky)

If defective, regenerate with a refined prompt (up to 2 retries).

## Step 4: Present for approval

Show the generated still alongside the original reference photo. Ask:

"Does this look like the right person? Approve to proceed to video, or let me know what to adjust."

**Wait for explicit "yes" or equivalent before proceeding.**

## Step 5: Generate video (after approval)

Upload the approved still via presigned URL, then use it as `startFrame`:

**For Veo 3.1:**
```json
{
  "productId": "...",
  "prompt": "{{VIDEO_PROMPT}}",
  "resolution": "720p",
  "aspectRatio": "9:16",
  "startFrame": "{{APPROVED_STILL_FILE_PATH}}"
}
```

**For Sora 2** (when exact frame matching isn't required):
```json
{
  "productId": "...",
  "prompt": "{{VIDEO_PROMPT}}",
  "aspectRatio": "9:16",
  "duration": 8,
  "resolution": "720p"
}
```

## Save approved prompts

After a successful recreation, save the working description to `MASTER_CONTEXT.md` under the influencer's name — this ensures consistency across future sessions:

```
## Influencer: {{NAME_OR_IDENTIFIER}}
- Prompt description: {{VISUAL_DESCRIPTION}}
- Reference files: references/influencers/{{FOLDER_NAME}}/
- Approved on: {{DATE}}
- Works well with: {{MODELS_THAT_WORKED}}
```
