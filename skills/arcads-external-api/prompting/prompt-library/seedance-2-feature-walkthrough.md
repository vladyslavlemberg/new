# Feature Walkthrough — Seedance 2.0

**Use when:** You need a product showcase video where the person is actively wearing or using the product and walks the viewer through its features one by one, physically demonstrating each one. The vibe is enthusiastic, informative, and fast-paced — like an influencer who genuinely loves a product and is speedrunning every reason why.

**Model guide:** Read [seedance-2.md](seedance-2.md) first for platform rules, API parameters, and the adaptation checklist.

## What defines this style

The feature walkthrough is built on one principle: **show, don't tell.** Every feature claim must be backed by a physical action. The person never just *talks about* a feature — they *prove it* with their hands.

- Pulls at the pocket to show it's real
- Stretches the waistband to show elasticity
- Snaps the closure to show it's satisfying
- Tilts the bottle to show there's no leak

This creates **density without overwhelm** — you cover a lot of ground in 15 seconds, but each feature gets its own clean beat with a jump cut between.

**First-person embodiment:** The person IS the demo. They're not holding up the product for the camera — they're wearing it, using it, experiencing it in the moment. The camera is close. The framing is tight. The product is always visible.

## The structure

```
1. FORMAT HEADER    — duration, device, lighting, camera angle
2. PERSON + PRODUCT — appearance and product worn/held from frame one
3. SETTING          — simple residential background (2 details max)
4. FEATURE BEATS    — one feature per beat with dialogue + physical demo
5. GRAPHIC OVERLAYS — captions, size refs, color swatches (optional)
6. TONE & PACING    — confident, fast, enthusiastic delivery
7. TECHNICAL        — smartphone, natural lighting, clear audio
```

---

## Layer-by-layer formula

### Layer 1: Format header

**Pattern:**
```
{{DURATION}}-second feature walkthrough video. Filmed on {{DEVICE}} in
{{LIGHTING}}, {{CAMERA_ANGLE}}.
```

**Variables:**

| Variable | Options |
|----------|---------|
| `DURATION` | 15 seconds (use full duration — features take time to demo) |
| `DEVICE` | phone propped on counter, friend filming handheld, phone on mini tripod at chest height |
| `LIGHTING` | natural window light, overhead room lighting, outdoor daylight |
| `CAMERA_ANGLE` | tight head-and-shoulders frame, medium shot showing hands and torso, waist-up frame |

---

### Layer 2: Person + product

The product must be visible from the very first frame. The person is wearing it, holding it, or actively using it — never introduced partway through.

**Pattern:**
```
{{AGE_GENDER}} wearing/holding/using the product @(img1) from the first frame.
{{PRODUCT_POSITION_DESCRIPTION}}.
{{PERSON_APPEARANCE}}.
```

**Product position options:**
- "wearing the jacket, fully zipped, both hands at sides"
- "holding the water bottle with their right hand, label visible"
- "wearing the backpack, straps on both shoulders, hands free"
- "holding the device in both hands, screen facing camera"

---

### Layer 3: Setting

Simple, residential. The setting should never compete with the product demo.

**Pattern:**
```
Setting: {{ROOM}} — {{BACKGROUND_DETAIL_1}}, {{BACKGROUND_DETAIL_2}}.
```

**Good settings:** living room with a couch visible, bedroom doorway, kitchen counter, front door with shoes visible, hallway with hooks on the wall

**Max 2 background details.** More than 2 competes with the product.

---

### Layer 4: Feature beats

This is the core of the template. Each beat = one feature + one physical demonstration + dialogue.

**Pattern (repeat per feature):**
```
[Beat {{N}} — {{FEATURE_NAME}}]: {{DIALOGUE_LINE}}. {{PHYSICAL_DEMO}}.
```

**Beat structure for a 15-second clip:**

| Beat | Timing | Focus |
|------|--------|-------|
| **Beat 1: Hook** | 0–4s | Opening confident claim |
| **Beat 2: Hero feature** | 4–9s | The most important feature with hands-on demo |
| **Beat 3: Kicker** | 9–15s | Secondary feature OR reaction/CTA |

**Feature beat examples:**

| Feature type | Dialogue | Physical demo |
|-------------|----------|---------------|
| Pocket | "Real pockets. Watch." | Slides entire hand into pocket, pulls it out |
| Waterproof | "Waterproofed." | Pours a small splash of water on the surface, wipes it off |
| Closure | "And the zipper? Satisfying." | Zips and unzips slowly in front of camera |
| Stretch | "It moves with you." | Grabs the hem with both hands, stretches it out |
| Weight | "Barely feel it." | Lifts it with one finger, sets it back down |
| Fit | "Fits a 5'4 on the XS, runs true." | Steps back to show full body silhouette |
| Color | "Available in four." | Holds up four fingers, points to the one they're wearing |

**Physical demo bank (pick one per feature):**
- Reaches in / pulls out / puts back
- Stretches / compresses / releases
- Opens / closes / snaps / zips
- Tilts / pours / wipes
- Lifts / balances / drops (gently)
- Points to / taps / traces with finger
- Holds up comparison item for scale

---

### Layer 5: Graphic overlays (optional)

Text and graphics that appear on screen to reinforce the spoken claim.

**Options:**
- Caption bar: bold white text at bottom reading the exact spoken line
- Size callout: "Wearing: XS / 5'4" 118lbs" in the corner
- Color chip: a small swatch showing the product color next to the name
- Feature label: a small arrow pointing to the feature being discussed

**Note:** Graphic overlays increase text generation errors. Only include if essential.

---

### Layer 6: Tone & pacing

**Pattern:**
```
Tone: {{TONE}}. Delivery: {{DELIVERY_STYLE}}. Pacing: fast, punchy,
clean jump cuts between beats.
```

**Tone bank:**

| Tone | Description |
|------|-------------|
| Confident and excited | Loves the product from the first frame, no skepticism |
| Expert-casual | Knowledgeable but approachable, like a trusted recommendation |
| Enthusiastic and fast | High energy, moves quickly, talks fast but clearly |
| Matter-of-fact convinced | "These are just the facts, and they're good" |

**Delivery notes:**
- Fast but clear — every word should be distinct
- Short sentences — no compound clauses
- Declarative — "It has X" not "It seems to have X" or "I think it might have X"
- The person loves this product from the first frame

---

### Layer 7: Technical quality

**Pattern:**
```
Filmed on a smartphone. Natural lighting. Clear, direct audio.
Slight imperfections: {{FLAW_1}}, {{FLAW_2}}.
```

**Technical flaw bank (pick 2):**
- Slight motion blur when hands move fast
- Autofocus briefly adjusts when subject moves closer
- Slight overexposure near the window
- Phone microphone audio with subtle room presence

---

## Beat structure (15-second format)

| Beat | Timing | Content | Dialogue length |
|------|--------|---------|-----------------|
| **Hook** | 0–4s | Bold opening claim + product fully visible | 1 short punchy sentence (8-12 words) |
| **Hero feature** | 4–9s | Physical demo of main feature + explanation | 1-2 sentences (12-20 words total) |
| **Kicker** | 9–15s | Secondary feature OR "this is why I bought it" moment | 1 sentence + optional silent reaction |

**Total spoken words:** 25-40 words across all beats. Read out loud at natural pace before writing the prompt — it must fit comfortably in 15 seconds.

---

## Multi-clip strategy

Products with 4+ features: split across 2-3 clips.

| Clip | Features covered |
|------|-----------------|
| **Clip 1** | Hero feature + #2 feature + strong hook/kicker |
| **Clip 2** | Features #3 + #4 + fit/size info |
| **Clip 3** | Use case / styling options + CTA |

Each clip must stand alone with its own hook energy — don't rely on viewers seeing clip 1 before clip 2.

---

## Complete template

```
15-second feature walkthrough video. Filmed on {{DEVICE}} in
{{LIGHTING}}, {{CAMERA_ANGLE}}.

{{PERSON_DESCRIPTION}} wearing/using the product @(img1) from the
first frame. {{PRODUCT_POSITION}}.

Setting: {{ROOM}} — {{BACKGROUND_DETAIL_1}}, {{BACKGROUND_DETAIL_2}}.

[Beat 1 — Hook, 0-4s]: "{{HOOK_DIALOGUE}}" {{MICRO_BEHAVIOR}}.
The product @(img1) is clearly visible throughout.

[Beat 2 — {{FEATURE_NAME}}, 4-9s]: "{{FEATURE_DIALOGUE}}"
{{PHYSICAL_DEMO}}.

[Beat 3 — Kicker, 9-15s]: "{{KICKER_DIALOGUE}}" {{KICKER_ACTION}}.

Tone: {{TONE}}. Delivery: fast, clear, declarative sentences. Every
feature beat has a physical demonstration — the person proves each
claim with their hands.

Pacing: tight jump cuts between beats. Each cut is clean — no overlap,
no transition effects.

{{TECHNICAL_FLAW_1}}, {{TECHNICAL_FLAW_2}}.
```

---

## Example: Outdoor Jacket

```
15-second feature walkthrough video. Filmed on phone propped on
a counter in natural window light, waist-up framing.

29-year-old woman with short natural hair, medium brown skin, wearing
the hiking jacket @(img1) fully zipped from the first frame. Jacket
visible from collar to waist.

Setting: kitchen — coffee maker on the counter behind her, window
with blinds half-open.

[Beat 1 — Hook, 0-4s]: "Okay, I need to talk about this jacket."
Arms at sides, fully zipped, looks directly at camera with wide eyes.

[Beat 2 — Pockets, 4-9s]: "Real zip pockets. Both sides."
Unzips the left chest pocket, slides her entire hand in, pulls it
back out, rezips. Clean and deliberate.

[Beat 3 — Packability + Kicker, 9-15s]: "And it packs into itself."
Unzips a hidden pocket, starts stuffing the jacket in. Grins: "Yeah."

Tone: confident and excited — she loves this jacket from frame one.
Delivery: fast and clear, short declarative sentences. Every feature
beat has physical proof.

Packing: tight jump cuts, no transitions. Clean frame between each beat.

Slight motion blur when hands move fast, phone microphone audio with
subtle kitchen ambience.
```

---

## Adaptation checklist

- [ ] **Product visible from frame one** — worn, held, or used immediately
- [ ] **Max 3 beats** per 15-second clip
- [ ] **Every feature beat has a physical demo** — claim + proof with hands
- [ ] **Spoken word count** — 25-40 words total; read aloud at natural pace
- [ ] **Setting has max 2 background details**
- [ ] **Tone is confident from the start** — no skepticism, no hedging
- [ ] **Tight jump cuts** specified between beats
- [ ] **`@(img1)` reference** included with consistency note
- [ ] **Word count** — 100–260 words in full prompt
- [ ] **No forbidden words** — cinematic, professional, stunning, 8k, studio, perfect
