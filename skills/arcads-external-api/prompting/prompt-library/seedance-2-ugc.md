# UGC Selfie-Style — Seedance 2.0 (9-Layer Formula)

**Use when:** You need an authentic user-generated content video — a real person talking to camera about a product in a casual, lived-in environment. The video should feel like an Instagram Reel or TikTok that someone filmed on their phone, not a polished ad.

**Model guide:** Read [seedance-2.md](seedance-2.md) first for platform rules, API parameters, and the adaptation checklist.

## What defines this style

UGC works because it feels real. The person looks like a real human (not a model), the environment looks lived-in (not staged), the camera looks like a phone (not a cinema rig), and the dialogue sounds natural (not scripted). Every prompt element must fight the AI's tendency toward polish.

**The 9 layers in order:**

```
1. FORMAT HEADER     — duration, device, lighting, angle
2. PERSON            — appearance with skin texture cues
3. SETTING           — lived-in environment with clutter details
4. PRODUCT INTRO     — how the product enters the frame
5. SCRIPT BEATS      — jump-cut scenes with dialogue and action
6. TONE DIRECTION    — emotional texture and pacing
7. EDIT STYLE        — how cuts connect
8. TECHNICAL FLAWS   — intentional imperfections
9. VIBE STATEMENT    — one-sentence emotional anchor
```

---

## Layer-by-layer formula

### Layer 1: Format header

Set the technical foundation before any creative content.

**Pattern:**
```
{{DURATION}}-second UGC video, filmed on {{DEVICE}} in {{LIGHTING}} from {{ANGLE}}.
```

**Variables:**

| Variable | Options | Notes |
|----------|---------|-------|
| `DURATION` | 10, 12, 15 | 15 is maximum for Seedance 2.0; use 10-12 for tighter, punchier content |
| `DEVICE` | phone propped on a shelf, phone held at arm's length (selfie), friend filming handheld | Determines camera perspective |
| `LIGHTING` | natural window light from the left, overhead room lighting, golden hour through curtains, overcast daylight | Always natural — never "studio lighting" |
| `ANGLE` | slight downward angle (phone above eye level), eye level, slight upward angle (phone on counter) | Affects perceived confidence and intimacy |

---

### Layer 2: Person

The subject must read as a real person, not an AI model.

**Pattern:**
```
{{AGE_RANGE}}-year-old {{GENDER_DESC}} with {{HAIR}}, {{SKIN_DESC}} — {{SKIN_TEXTURE_CUES}}.
Wearing {{OUTFIT}}. {{BODY_POSITION}}.
```

**Skin realism block (mandatory — pick 2-3 cues):**

| Cue | Example |
|-----|---------|
| Pore visibility | "visible pores on nose and cheeks" |
| Undereye | "slight undereye shadows" |
| Skin tone variation | "slight unevenness in skin tone, warmer on cheeks" |
| Natural shine | "hint of natural oils on the T-zone" |
| Freckles | "light scatter of freckles across nose bridge" |

**DO NOT use:** acne, pimples, blemishes, redness, skin problems — these trigger content filters and look wrong. Goal is "real person, not retouched" — not "person with skin problems."

---

### Layer 3: Setting

The environment must feel lived-in, not staged.

**Pattern:**
```
{{ROOM}} — {{BACKGROUND_DETAIL_1}}, {{BACKGROUND_DETAIL_2}}, {{BACKGROUND_DETAIL_3}}.
```

**Setting + clutter bank:**

| Room | Background details |
|------|-------------------|
| Bedroom | unmade bed, pile of clothes on chair, phone charger on nightstand |
| Kitchen | dishes drying on the rack, half-empty coffee maker, paper towels on counter |
| Living room | throw blanket on couch, TV remote visible, plant that needs watering |
| Bathroom | toothbrush in holder, towel slightly off-center, skincare products on counter |
| Home office | monitor with sticky notes, coffee mug, stack of papers |

**Key rule:** Include exactly 2-3 background details. More than 3 becomes distracting. Fewer than 2 looks staged.

---

### Layer 4: Product introduction

How the product enters the frame on the first beat.

**Pattern:**
```
{{HOW_PRODUCT_ENTERS}}.
```

**Introduction options:**

| Option | Example | Best for |
|--------|---------|----------|
| Already in hand | "She's already holding the product in her right hand" | Faster, higher energy |
| Reaches and picks up | "She reaches off-screen and picks up the product" | Natural, casual feel |
| Already on counter | "The product sits on the counter in front of her" | Product-focused intros |
| Pulls from bag | "She pulls the product out of a tote bag" | Unboxing/discovery feel |

---

### Layer 5: Script beats

The actual content — what happens in each jump-cut segment.

**Pattern (repeat for each beat):**
```
[Beat {{N}}]: {{ACTION_OR_DIALOGUE}}. {{PHYSICAL_MICRO_BEHAVIOR}}.
```

**Beat types:**

| Type | Example | Length |
|------|---------|--------|
| **Hook** | "Opens her eyes wide: 'Wait, I actually love this'" | 2-3 seconds |
| **Dialogue** | "Speaks directly to camera: '[SCRIPT LINE]'" | 2-4 seconds |
| **Silent action** | "Tilts the bottle, examines the label, nods slowly" | 1-2 seconds |
| **Demo** | "Applies a small amount to the back of her hand, rubs it in" | 2-3 seconds |
| **Kicker** | "Shrugs and grins: 'Okay, I get why everyone's obsessed'" | 2-3 seconds |

**Micro-behavior bank (add 1-2 per beat):**
- Nods slightly while speaking
- Glances down at the product, then back up
- Tucks hair behind ear
- Adjusts grip on the product
- Raises one eyebrow
- Brief pause before continuing
- Quick exhale or small laugh

**Dialogue pacing rule:** Read every line of dialogue out loud at a natural, unhurried pace with pauses between sentences. If it doesn't fit comfortably in the allocated beat time, remove words — don't rush.

---

### Layer 6: Tone direction

The emotional texture of the delivery.

**Pattern:**
```
Tone: {{TONE_PRIMARY}}, with {{TONE_SECONDARY}}. Pacing: {{PACING}}.
```

**Tone bank:**

| Tone | Description | Best for |
|------|-------------|----------|
| Genuine surprise | Authentic discovery, not performed | First-use moments |
| Low-key enthusiasm | Excited but not hyper, like telling a friend | Most product reviews |
| Skeptic-converted | Started doubtful, genuinely persuaded | High-skepticism products |
| Expert casual | Knowledgeable but approachable | Technical products |
| Relatable frustration | "I've tried everything" energy | Problem-solution products |

---

### Layer 7: Edit style

How the jump cuts connect and feel.

**Pattern:**
```
Edit style: {{CUT_STYLE}}. {{CONTINUITY_NOTE}}.
```

**Options:**

| Style | Description |
|-------|-------------|
| `Tight jump cuts between takes` | Classic UGC — cuts between slightly different positions/angles |
| `Continuous single take` | No cuts; authentic but risks monotony |
| `Wide to close-up` | Starts wide, cuts to close-up for emphasis moments |
| `Action-cut` | Cuts happen during movement (reaching, turning) for seamless feel |

---

### Layer 8: Technical flaws

The imperfections that make it feel real.

**Pattern (pick 2-3):**
```
{{FLAW_1}}, {{FLAW_2}}, {{FLAW_3}}.
```

**Flaw bank:**

| Flaw | Example phrase |
|------|---------------|
| Grain | "slight luminance grain, especially in shadows" |
| Soft focus | "soft focus on edges, sharpest on face" |
| Overexposure | "slight overexposure on the window side of her face" |
| Motion blur | "subtle motion blur on fast hand movements" |
| Audio | "phone microphone audio with slight room reverb" |
| Focus hunting | "autofocus briefly hunts when she moves closer to camera" |
| Framing | "slightly off-center framing, her shoulder cuts the right edge" |

---

### Layer 9: Vibe statement

One sentence that captures the emotional truth of the video.

**Pattern:**
```
The overall vibe is: {{VIBE}}.
```

**Examples:**
- "The overall vibe is: your friend texting you about something they just found."
- "The overall vibe is: a real person who tried something and wants to report back honestly."
- "The overall vibe is: low-effort share, high-conviction recommendation."

---

## Complete template

```
{{DURATION}}-second UGC video, filmed on {{DEVICE}} in {{LIGHTING}} from {{ANGLE}}.

{{AGE_RANGE}}-year-old {{GENDER_DESC}} with {{HAIR}}, {{SKIN_DESC}} — {{SKIN_TEXTURE_CUE_1}},
{{SKIN_TEXTURE_CUE_2}}. Wearing {{OUTFIT}}. {{BODY_POSITION}}.

{{ROOM}} — {{BACKGROUND_DETAIL_1}}, {{BACKGROUND_DETAIL_2}}, {{BACKGROUND_DETAIL_3}}.

{{HOW_PRODUCT_ENTERS}}.

[Beat 1 — Hook]: {{HOOK_ACTION_OR_DIALOGUE}}. {{MICRO_BEHAVIOR}}.
[Beat 2 — Core]: {{DIALOGUE_LINE_1}}. {{MICRO_BEHAVIOR}}.
[Beat 3 — Demo]: {{PHYSICAL_DEMO}}. {{MICRO_BEHAVIOR}}.
[Beat 4 — Kicker]: {{CLOSING_LINE_OR_ACTION}}.

Tone: {{TONE_PRIMARY}}, with {{TONE_SECONDARY}}. Pacing: {{PACING}}.

Edit style: {{CUT_STYLE}}. {{CONTINUITY_NOTE}}.

{{FLAW_1}}, {{FLAW_2}}, {{FLAW_3}}.

The overall vibe is: {{VIBE}}.
```

---

## Example 1: Skincare (bedroom, 15s)

```
15-second UGC video, filmed on phone propped on a shelf in natural
window light from the left, at a slight downward angle.

26-year-old woman with dark wavy hair pulled back loosely, medium
olive skin — visible pores on nose and cheeks, slight undereye shadows,
hint of natural oils on the T-zone. Wearing an oversized grey hoodie.
Sitting on the edge of an unmade bed.

Bedroom — unmade bed with a white duvet, stack of books on the
nightstand, phone charger dangling off the edge.

The product @(img1) is already sitting on the bed next to her.

[Beat 1 — Hook]: She glances at the product, then looks straight at
camera with wide eyes: "Okay I wasn't going to talk about this but."
Tucks hair behind her ear.
[Beat 2 — Core]: Picks up the product, holds it to camera:
"Three weeks in and my skin texture is just — different." Nods slowly,
genuinely surprised.
[Beat 3 — Demo]: Pumps a small amount onto her fingertip, dabs it
under her eye. Tilts chin up slightly so camera can see.
[Beat 4 — Kicker]: Shrugs: "I don't know, I'm not going back."
Faint smile.

Tone: low-key enthusiasm, like she's texting a friend. Pacing: unhurried,
pauses feel natural.

Edit style: tight jump cuts between takes. Slight position shift between
each cut — her head angle changes 5-10 degrees.

Slight luminance grain, soft focus on background, slight overexposure
near the window, phone microphone audio with room reverb.

The overall vibe is: a real person who tried something and wants to
report back honestly.
```

---

## Example 2: Supplement (kitchen, 10s)

```
10-second UGC video, filmed on phone held at arm's length in overhead
room lighting, at eye level.

31-year-old man with short brown hair, slightly stubbled jaw, light
skin — visible pores, slight redness at the nose, freckles across
the cheeks. Wearing a plain white t-shirt. Standing at the kitchen
counter.

Kitchen — dishes drying on the rack, half-empty coffee maker behind
him, paper towels on the counter to his right.

He pulls the product @(img1) out from behind the camera, sets it on
the counter.

[Beat 1 — Hook]: Looks at the product, then camera: "I was skeptical."
Raises one eyebrow.
[Beat 2 — Core]: Picks it up: "This is day 14. I feel like a different
person." Laughs slightly, shakes head.
[Beat 3 — Kicker]: Sets it back down, taps the top: "Yeah. That's it.
That's the review." Shrugs.

Tone: skeptic-converted, low-effort. Pacing: fast and punchy,
minimal pauses.

Edit style: tight jump cuts. He's in slightly different positions
each cut.

Slight motion blur on hand movements, autofocus briefly hunts at
the start, phone mic audio with kitchen ambience.

The overall vibe is: your friend texting you about something
that actually worked.
```

---

## Adaptation checklist

- [ ] **9 layers present** — all layers filled in or consciously omitted with reason
- [ ] **Skin texture cues** — 2-3 specific, non-clinical cues included
- [ ] **Setting clutter** — exactly 2-3 background details
- [ ] **Dialogue timing** — read aloud at natural pace; fits within beat duration
- [ ] **At least one silent beat** — prevents wall-to-wall dialogue that feels scripted
- [ ] **Micro-behaviors** — at least 3 total across all beats
- [ ] **Technical flaws** — at least 2 imperfections specified
- [ ] **`@(img1)` token** — included if using `referenceImages`
- [ ] **Word count** — total prompt between 100–260 words
- [ ] **No forbidden words** — cinematic, professional, stunning, 8k, studio, perfect
- [ ] **`audioEnabled: true`** confirmed with user before generating (Seedance 2.0 specific)
