# Character Sheet — New AI Influencer from Text Description

**Use when:** The user wants to create a new AI influencer character from scratch — starting from a text description and generating a 10-image character sheet covering all angles.

## What this workflow produces

A set of 10 still images (via Nano Banana) that establish a consistent AI person from every angle:

1. Full-body front (hero portrait)
2. Three-quarter view, left side
3. Three-quarter view, right side
4. Left profile
5. Right profile
6. Face close-up
7. Back / over-shoulder
8. Medium portrait (chest up)
9. Full-body three-quarter
10. Above-angle shot

These images are saved to `references/influencers/` and become the foundation for all future content featuring this character.

## Step 1: Expand the description

Ask the user to describe the influencer in plain English. Expand their description into a detailed visual prompt block:

```
{{AGE}}-year-old {{GENDER}} with {{HAIR_COLOR}} {{HAIR_TEXTURE}} hair,
{{HAIR_LENGTH}}. {{SKIN_TONE}} skin with {{DISTINGUISHING_SKIN_FEATURES}}.
{{EYE_COLOR}} eyes, {{EYE_SHAPE}}. {{BUILD_TYPE}} build.
{{MAKEUP_LEVEL}} makeup. Dressed in simple, neutral clothing (not the focus).
```

**Prompting rules:**
- Be specific about distinguishing features (beard style, freckles, eye shape, hair texture)
- Do NOT use celebrity names or real people's names
- Keep clothing simple and neutral — the character sheet is about the person, not the outfit
- Include 2-3 skin texture cues: visible pores, slight unevenness, undereye shadows (avoid clinical terms)

## Step 2: Generate the hero portrait

Generate a single front-facing hero portrait first using `POST /V2/images/generate`:

```json
{
  "productId": "...",
  "prompt": "Studio character sheet portrait. Full-body front-facing view of {{EXPANDED_DESCRIPTION}}. Clean white or light grey background. Neutral expression, direct eye contact with camera. Even, soft lighting — key light from above-left with fill. Sharp focus on face and full body visible from head to toe. No props, no accessories, simple neutral clothing. The goal is to establish the person's exact physical appearance as a reference.",
  "model": "nano-banana-2",
  "aspectRatio": "9:16"
}
```

### QA and approval gate

After generation, visually inspect for:
- Correct anatomy (hands, fingers, limbs)
- Accurate representation of described features
- Clean, readable face without distortion

**Wait for explicit user approval before proceeding.** Show the hero portrait and ask: "Does this look right? Approve to continue with the full 9-angle set."

## Step 3: Generate the 9 remaining angles

After approval, upload the hero portrait as a reference image and generate the remaining 9 angles with `referenceImages` pointing to the hero.

**Prompt structure for each angle:**

```
Character sheet — {{ANGLE_NAME}}. The same person from the hero portrait @(img1):
{{EXPANDED_DESCRIPTION}}. {{ANGLE_SPECIFIC_INSTRUCTIONS}}.
Clean {{BACKGROUND}}. {{LIGHTING_NOTES}}. Sharp focus throughout.
Simple neutral clothing. No props.
```

**Angle-specific instructions:**

| Angle | Instructions |
|-------|-------------|
| Three-quarter left | "45-degree turn to the left, face partially visible, full body" |
| Three-quarter right | "45-degree turn to the right, face partially visible, full body" |
| Left profile | "90-degree left profile, full body, face in strict profile" |
| Right profile | "90-degree right profile, full body, face in strict profile" |
| Face close-up | "Tight head shot, chin to crown, face filling the frame, direct eye contact" |
| Back / over-shoulder | "Back view, slight over-shoulder turn to show partial profile" |
| Medium portrait | "Chest-up framing, 3/4 angle, slight head tilt" |
| Full-body three-quarter | "Full body at 3/4 angle, relaxed natural pose" |
| Above-angle | "Camera slightly above eye level looking down, head-and-shoulders frame" |

## Step 4: Save to references folder

Save all generated images to:

```
references/influencers/{name}-{hair_color}-{hair_style}-{feature}-{eye_color}-{skin_tone}/
  01-hero-front.jpg
  02-three-quarter-left.jpg
  03-three-quarter-right.jpg
  04-profile-left.jpg
  05-profile-right.jpg
  06-face-close-up.jpg
  07-back-over-shoulder.jpg
  08-medium-portrait.jpg
  09-full-body-three-quarter.jpg
  10-above-angle.jpg
```

## Credit cost

~0.30 credits total for the 10 images (assuming `nano-banana-2` at 0.03/generation, no QA retries).

## After the character sheet

The hero portrait and character sheet images become the reference inputs for:
- UGC product selfies: [ugc-product-selfie.md](ugc-product-selfie.md)
- Influencer recreation: [influencer-recreation.md](influencer-recreation.md)
- Video generation with `startFrame` or `referenceImages`
