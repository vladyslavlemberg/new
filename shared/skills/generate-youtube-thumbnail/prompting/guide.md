# YouTube Thumbnails via Nano Banana 2 — Prompting Guide

## Core principles

### 1. Character likeness

Use **at least 5 face reference images** showing different angles and expressions. Always include a **CRITICAL CHARACTER LIKENESS** block that explicitly names distinctive features — this prevents the model from defaulting to a generic person.

Example:
```
CRITICAL CHARACTER LIKENESS: Match John's face EXACTLY — square jaw, dark brown eyes,
thick black eyebrows, short brown hair with fade, medium skin tone, light stubble.
Maintain exact facial proportions and bone structure.
```

Without this block, the model will use your reference images as style hints only, not as strict identity anchors.

### 2. Expression selection

Be specific. Vague expressions produce generic results.

**Instead of:** "happy"
**Use:** "wide excited open-mouth smile showing teeth, eyebrows raised in genuine excitement, eyes wide"

**Expression bank (ranked by CTR performance):**

| Expression | Prompt phrasing |
|-----------|----------------|
| Shock / surprise | "mouth wide open in shock, eyebrows raised as high as possible, eyes wide and staring" |
| Excited smile | "wide excited open-mouth smile showing teeth, eyebrows raised in genuine excitement, eyes wide" |
| Proud / confident | "slight smirk, one eyebrow raised, confident direct eye contact with camera" |
| Disbelief | "jaw dropped slightly, head tilted back, eyes narrowed skeptically" |
| Pointing / reacting | "pointing finger directly at camera, mouth open mid-speech, eyebrows furrowed" |
| Before (neutral/sad) | "flat neutral expression, slight downturn at mouth corners, tired eyes" |
| After (transformed) | "beaming full smile, bright eyes, lifted posture, relaxed shoulders" |

### 3. Prompt structure

```
THUMBNAIL FORMULA: [formula name]

SUBJECT: [person description — age range, style, vibe]

CRITICAL CHARACTER LIKENESS: Match [name]'s face EXACTLY — [list key features].
Maintain exact facial proportions, eye shape, [other anchors].

EXPRESSION: [specific expression phrasing]

LEFT SIDE: [what appears on the left — text, person, element]
RIGHT SIDE: [what appears on the right — product, text, element]

TEXT: "[thumbnail text]" in bold yellow with black outline, large and legible.

BACKGROUND: [describe background]

STYLE: tight head-and-shoulders crop, thumbnail composition, high contrast

AVOID: watermarks, extra people, blurry faces, text cutoff
```

### 4. Framing matters

**Tight head-and-shoulders crops** let the model allocate more capacity to face fidelity. Wide shots reduce likeness accuracy.

### 5. Text treatment

For legible text: `bold yellow text with black outline, high contrast against background`

Never rely on the model to choose text color — specify it.

## The 5 proven CTR formulas

### Formula 1: Peace-sign / branding
Person doing peace sign or brand gesture, product prominently displayed, creator's name or channel branding.

### Formula 2: Real vs AI
Split composition showing "real" vs "AI-generated" comparison. High contrast, clear labels.

### Formula 3: Terminal flow
Dark background, terminal/code aesthetic, text revealing a result or number. Person reacting in corner.

### Formula 4: Reaction shock
Person with extreme shock/surprise expression taking up ~60% of frame. Bold claim text on the remaining side.

### Formula 5: Before / after split
Left half shows "before" (person looking tired/neutral). Right half shows "after" (person transformed/excited). Dividing line in center.

## Iteration guide

| Problem | Fix |
|---------|-----|
| Face doesn't look like the person | Add more face reference images; describe features more specifically in the likeness block |
| Wrong expression | Use more precise phrasing from the expression bank above |
| Text not legible | Specify "bold yellow + black outline, high contrast" |
| Text cut off | Add "full text visible, no cropping" to avoid list |
| Layout wrong | Be explicit about which element appears on left vs right |
| Background too busy | Specify "clean [color] background, minimal distractions" |
| Skin looks too polished | Add "visible pores, slight unevenness in skin tone, natural lighting" |
