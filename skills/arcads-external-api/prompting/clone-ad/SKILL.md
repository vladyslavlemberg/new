# Clone Ad — Seedance 2.0

Recreate an existing video ad adapted for a different product, preserving the source video's style, pacing, camera work, and energy arc.

## Dependencies

- **ffmpeg** / **ffprobe** — frame extraction. Install via `brew install ffmpeg`.
- **whisper** — audio transcription (optional). Install via `pip3 install openai-whisper`.

## Inputs

- **Source video** (required): path to the ad you want to clone
- **Product image or description** (required): what you're making the ad for
- **Brand voice** (optional): tone, audience, words to use/avoid

## Step 1: Analyze the source video

Extract frames and transcribe audio:

```bash
bash "skills/arcads-external-api/prompting/analyze-video/scripts/extract-frames.sh" "<video_path>" "/tmp/clone-analysis" <num_frames>
```

Frame count by duration: under 10s → 8, 10–20s → 12, 20–30s → 16, over 30s → 20.

Read ALL frames. Identify:
- **Beat structure**: how many distinct beats? What happens in each?
- **Camera work**: selfie, propped, professional? How does framing change between beats?
- **Edit rhythm**: fast cuts, lingering shots, jump cuts?
- **Dialogue structure**: hook format, speech patterns, filler words
- **Tone / energy**: 3–4 emotion words; how energy changes across the video
- **Defining traits**: the 2–3 things that make this ad distinctive

## Step 2: Present analysis summary

Show the user:
- Beat map (beat number, duration estimate, what happens, dialogue if any)
- Defining characteristics
- Proposed adaptation approach

**Wait for user confirmation before proceeding.**

## Step 3: Determine generation mode

**Single clip (≤15s source):** one Seedance 2.0 call.

**Multi-clip chained (>15s source):**
- Clip 1: i2v — product image as `referenceImages` for brand fidelity
- Clips 2+: v2v — previous clip output as `referenceVideos` for visual continuity
- Each clip targets 15s max; identify 2–3 essential beats per clip

Confirm with user: number of clips, audio enabled, aspect ratio.

## Step 4: Adapt the dialogue

- Keep the source's conversational pattern, energy arc, sentence length
- Replace product-specific references only
- Validate word count: ~2–3 short sentences per 15s clip (~30–40 words)

Present adapted dialogue as a numbered beat list. **Wait for explicit dialogue approval** (this is separate from the credit confirmation gate).

## Step 5: Estimate credits and confirm

Show breakdown:
```
Clip 1 (i2v, 15s): ~0.9 credits (0.06/sec)
Clip 2 (v2v, 15s): ~1.5 credits (0.10/sec)
Total: ~2.4 credits
Source: MASTER_CONTEXT.md
```

**Wait for explicit approval before generating.**

## Step 6: Upload references and generate

**For i2v (Clip 1):**
1. Upload product image via `POST /v1/file-upload/get-presigned-url` (`fileType: "image/jpeg"`)
2. PUT to presigned URL
3. Use `filePath` in `referenceImages`

**Important constraints:**
- `referenceImages` and `referenceVideos` are mutually exclusive per request
- Only 1 reference video accepted (array length 1) despite spec saying max 3
- `audioEnabled: true` + `referenceImages` — run sanity probe first (regression history; see `reference.md`)
- v2v with human faces in reference video: now fixed as of 2026-04-14 (was broken)
- Content checking is billed at create time — tighten prompt if flagged, do NOT auto-retry same payload

**Request body (Seedance 2.0 i2v):**
```json
{
  "model": "seedance-2.0",
  "productId": "<your-product-id>",
  "prompt": "<adapted-prompt>",
  "aspectRatio": "9:16",
  "duration": 15,
  "resolution": "720p",
  "audioEnabled": true,
  "referenceImages": ["<filePath>"]
}
```

**Request body (Seedance 2.0 v2v — clip 2+):**
```json
{
  "model": "seedance-2.0",
  "productId": "<your-product-id>",
  "prompt": "<adapted-prompt>",
  "aspectRatio": "9:16",
  "duration": 15,
  "resolution": "720p",
  "audioEnabled": true,
  "referenceVideos": ["<filePath-of-previous-clip>"]
}
```

Poll `GET /v1/assets/{id}` until `status: "generated"` or `"failed"`.

## Step 7: Log and deliver

Log each call to `logs/arcads-api.jsonl`. For multi-clip output, offer to stitch with ffmpeg:

```bash
ffmpeg -f concat -safe 0 -i clips.txt -c copy output.mp4
```

Present results with credit totals (labeled as estimates).
