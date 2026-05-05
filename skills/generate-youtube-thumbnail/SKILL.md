# Generate YouTube Thumbnail — Nano Banana 2

Generate high-CTR YouTube thumbnails via Arcads' Nano Banana 2 image endpoint.

## Activation triggers

- "make me a YouTube thumbnail"
- "create thumbnail variations" / "A/B test thumbnails"
- "thumbnail with my face" / "thumbnail with our brand"
- any request for thumbnail design with personal or branded assets

## Prerequisites

- `ARCADS_BASIC_AUTH` and `ARCADS_API_KEY` configured in `.env`
- Reference images saved as actual files on disk (NOT chat-pasted — chat images are inaccessible to the API):
  - `references/influencers/face/` — 5+ photos from different angles
  - `references/influencers/logos/` — brand logos
  - `references/products/` — product photos
  - `references/aesthetics/examples/` — high-CTR thumbnail examples
  - `references/aesthetics/style/` — style/mood references

## Workflow

### 1. Gather requirements

Ask for:
- Concept / topic of the video
- Subject (person, product, character)
- Brand assets available (logos, products, style refs)
- Any text to appear on thumbnail
- Comparison material (example thumbnails they like)

### 2. Verify references exist on disk

```bash
ls references/influencers/face/
ls references/products/
```

If files are missing, ask user to save them to disk before proceeding.

### 3. Estimate cost and confirm

Standard cost: **~24 credits per generation** (present as estimate).

| Batch size | Estimate |
|-----------|---------|
| 1 | ~24 credits |
| 6 | ~144 credits |
| 10 | ~240 credits |
| 20 | ~480 credits |

**Wait for explicit approval before generating.**

### 4. Select a CTR formula

Choose from `shared/skills/generate-youtube-thumbnail/prompting/formulas.md`:
- Peace-sign / branding
- Real vs AI
- Terminal flow
- Reaction shock
- Before / after split

### 5. Compose prompts

Follow the guide at `shared/skills/generate-youtube-thumbnail/prompting/guide.md`.

Key elements:
- **CRITICAL CHARACTER LIKENESS block**: name the person's distinctive features explicitly
- **Tight framing**: head-and-shoulders crop lets the model use more face reference data
- **Specific expression**: not "happy" — use "wide excited open-mouth smile showing teeth, eyebrows raised in genuine excitement, eyes wide"
- **Bold text treatment**: "bold yellow text with black outline" for legibility
- **Avoid list**: no watermarks, no extra people, no blurry faces

### 6. Execute batch generation

Use the versioned batch script at `skills/generate-youtube-thumbnail/scripts/generate-batch.sh`.

**Critical**: always upload fresh references per generation. Reusing the same `filePath` across multiple calls causes HTTP 500 errors.

The script handles:
- Image upscaling (Lanczos to 1080px longest side, RGB JPEG, quality 92)
- Presigned URL uploads (fresh per generation)
- Parallel generation
- Asset polling
- Download to timestamped output directory

### 7. Review and rank

After generation:
- Rank thumbnails by estimated CTR potential
- Explain what works for each (expression, composition, text placement)
- Suggest specific refinements for the next iteration

### 8. Iterate

Common fixes:
- Likeness issues → add more face reference images, describe features more specifically
- Expression wrong → use more precise phrasing from the expression bank in the guide
- Text not legible → specify "bold yellow + black outline, high contrast"
- Layout off → be more explicit about left/right element placement

## Image preprocessing (automatic)

Before every upload, check image dimensions. If longest side < 1024px:
1. Upscale with Lanczos so longest side = 1080px (preserve aspect ratio)
2. Convert to RGB JPEG at quality 92
3. Upload the resized file

Do this transparently — never ask the user about it.

## API details

**Endpoint:** `POST /V2/images/generate`

```json
{
  "productId": "<your-product-id>",
  "prompt": "<your-prompt>",
  "model": "nano-banana-2",
  "aspectRatio": "16:9",
  "referenceImages": ["<filePath1>", "<filePath2>", "..."]
}
```

- Max 14 reference images
- Poll `GET /v1/assets/{id}` until `status: "generated"` (~35s typical)
- Image URL is in the `url` field (not `thumbnailUrl`)
- Auth: use `Authorization: $ARCADS_BASIC_AUTH` header

Log each call to `logs/arcads-api.jsonl`.
