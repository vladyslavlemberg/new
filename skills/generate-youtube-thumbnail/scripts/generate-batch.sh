#!/usr/bin/env bash
# Batch YouTube thumbnail generator — Arcads Nano Banana 2
# ------------------------------------------------------------
# SETUP (edit these three sections before running):
#   1. Set PRODUCT_ID from your Arcads dashboard / GET /v1/products
#   2. Update COMMON_REFS with paths to your reference images
#      (5+ face photos recommended; max 14 total per generation)
#   3. Replace the PROMPTS array with your thumbnail prompts
#
# Run:  bash skills/generate-youtube-thumbnail/scripts/generate-batch.sh
# Log:  bash ... > output/run.log 2>&1 &
# Watch: tail -F output/run.log | grep -E "DONE|FAILED|Asset"
#
# Requirements: bash, curl, python3 with Pillow (pip3 install Pillow)
# Credentials:  .env with ARCADS_BASIC_AUTH and ARCADS_API_KEY
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../../.." && pwd)"
if [[ -f "$ROOT/.env" ]]; then
  set -a; source "$ROOT/.env"; set +a
fi

BASE="${ARCADS_BASE_URL:-https://external-api.arcads.ai}"
AUTH_HEADER="${ARCADS_BASIC_AUTH:-}"
if [[ -z "$AUTH_HEADER" ]] && [[ -n "${ARCADS_API_KEY:-}" ]]; then
  AUTH_HEADER="Basic $(printf '%s:' "$ARCADS_API_KEY" | base64)"
fi
if [[ -z "$AUTH_HEADER" ]]; then
  echo "ERROR: No credentials found. Set ARCADS_BASIC_AUTH or ARCADS_API_KEY in .env" >&2
  exit 1
fi

# ── CONFIGURATION — edit these ───────────────────────────────────────────────

PRODUCT_ID="YOUR_PRODUCT_ID_HERE"

# Reference images: face photos first (strongest identity signal), then logos/products/style
COMMON_REFS=(
  "references/influencers/face/photo1.jpg"
  "references/influencers/face/photo2.jpg"
  "references/influencers/face/photo3.jpg"
  "references/influencers/face/photo4.jpg"
  "references/influencers/face/photo5.jpg"
  # "references/influencers/logos/logo.png"
  # "references/products/product.jpg"
)

PROMPTS=(
  "THUMBNAIL FORMULA: Reaction shock. SUBJECT: [describe person]. CRITICAL CHARACTER LIKENESS: Match [name]'s face EXACTLY — [describe key features]. Expression: wide open-mouth shock, eyebrows raised high, eyes wide. LEFT SIDE: bold yellow text 'I TRIED THIS FOR 30 DAYS' with black outline. RIGHT SIDE: product photo. BACKGROUND: bright studio backdrop. NO watermarks, NO extra people."
  # Add more prompts here — one per thumbnail variation
)

# ── END CONFIGURATION ────────────────────────────────────────────────────────

TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
OUT_DIR="$ROOT/output/thumbnails_$TIMESTAMP"
mkdir -p "$OUT_DIR"

echo "=== YouTube Thumbnail Batch Generator ==="
echo "Output: $OUT_DIR"
echo "Prompts: ${#PROMPTS[@]}"
echo ""

# Upscale image to minimum 1080px longest side, convert to RGB JPEG
upscale_image() {
  local src="$1" dst="$2"
  python3 - "$src" "$dst" <<'PYEOF'
import sys
from PIL import Image

src, dst = sys.argv[1], sys.argv[2]
img = Image.open(src).convert("RGB")
w, h = img.size
longest = max(w, h)
if longest < 1024:
    scale = 1080 / longest
    img = img.resize((int(w * scale), int(h * scale)), Image.LANCZOS)
img.save(dst, "JPEG", quality=92)
PYEOF
}

# Upload one file via presigned URL; prints filePath to stdout
upload_file() {
  local path="$1"
  local mime
  case "${path##*.}" in
    jpg|jpeg) mime="image/jpeg" ;;
    png)      mime="image/png" ;;
    gif)      mime="image/gif" ;;
    webp)     mime="image/webp" ;;
    *)        mime="image/jpeg" ;;
  esac

  # Upscale to temp file
  local tmp
  tmp="$(mktemp /tmp/arcads_upload_XXXXXX.jpg)"
  upscale_image "$path" "$tmp"

  # Get presigned URL
  local presign_resp
  presign_resp="$(curl -sS -X POST \
    -H "Authorization: $AUTH_HEADER" \
    -H "Content-Type: application/json" \
    -d "{\"fileType\":\"$mime\"}" \
    "$BASE/v1/file-upload/get-presigned-url")"

  local presigned_url file_path
  presigned_url="$(echo "$presign_resp" | python3 -c "import sys,json; print(json.load(sys.stdin)['presignedUrl'])")"
  file_path="$(echo "$presign_resp" | python3 -c "import sys,json; print(json.load(sys.stdin)['filePath'])")"

  # Upload
  curl -sS -X PUT -H "Content-Type: $mime" --data-binary "@$tmp" "$presigned_url" > /dev/null
  rm -f "$tmp"

  echo "$file_path"
}

# Poll asset until generated or failed; prints download URL to stdout
poll_asset() {
  local asset_id="$1" timeout="${2:-300}" interval=5 elapsed=0
  while (( elapsed < timeout )); do
    local resp status
    resp="$(curl -sS -H "Authorization: $AUTH_HEADER" "$BASE/v1/assets/$asset_id")"
    status="$(echo "$resp" | python3 -c "import sys,json; print(json.load(sys.stdin).get('status','unknown'))")"
    case "$status" in
      generated)
        echo "$resp" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('url',''))"
        return 0 ;;
      failed)
        echo "FAILED: $(echo "$resp" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('data',{}).get('error',{}).get('message','unknown error'))")" >&2
        return 1 ;;
    esac
    sleep "$interval"
    elapsed=$(( elapsed + interval ))
  done
  echo "TIMEOUT after ${timeout}s" >&2
  return 1
}

# Process each prompt
idx=0
for prompt in "${PROMPTS[@]}"; do
  idx=$(( idx + 1 ))
  echo "--- Thumbnail $idx/${#PROMPTS[@]} ---"

  # Upload all references fresh (reusing filePaths across generations causes HTTP 500)
  echo "Uploading ${#COMMON_REFS[@]} reference images..."
  ref_paths=()
  for ref in "${COMMON_REFS[@]}"; do
    if [[ ! -f "$ROOT/$ref" ]]; then
      echo "WARNING: Reference not found: $ROOT/$ref — skipping" >&2
      continue
    fi
    fp="$(upload_file "$ROOT/$ref")"
    ref_paths+=("\"$fp\"")
    echo "  Uploaded: $ref → $fp"
  done

  if [[ ${#ref_paths[@]} -eq 0 ]]; then
    echo "ERROR: No references uploaded for prompt $idx — skipping" >&2
    continue
  fi

  refs_json="$(IFS=','; echo "[${ref_paths[*]}]")"

  # Submit generation
  echo "Submitting generation..."
  gen_resp="$(curl -sS -X POST \
    -H "Authorization: $AUTH_HEADER" \
    -H "Content-Type: application/json" \
    -d "{
      \"productId\": \"$PRODUCT_ID\",
      \"prompt\": $(python3 -c "import sys,json; print(json.dumps(sys.argv[1]))" "$prompt"),
      \"model\": \"nano-banana-2\",
      \"aspectRatio\": \"16:9\",
      \"referenceImages\": $refs_json
    }" \
    "$BASE/V2/images/generate")"

  asset_id="$(echo "$gen_resp" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('id',''))" 2>/dev/null || true)"
  if [[ -z "$asset_id" ]]; then
    echo "ERROR: No asset ID in response: $gen_resp" >&2
    echo "$gen_resp" > "$OUT_DIR/error_prompt${idx}.json"
    continue
  fi

  credits="$(echo "$gen_resp" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('data',{}).get('creditsCharged','?'))" 2>/dev/null || echo '?')"
  echo "Asset: $asset_id | Credits charged: ~$credits (estimate)"
  echo "$gen_resp" > "$OUT_DIR/asset_prompt${idx}.json"

  # Poll
  echo "Polling $asset_id..."
  img_url="$(poll_asset "$asset_id" 300)" || { echo "FAILED thumbnail $idx"; continue; }

  # Download
  out_file="$OUT_DIR/thumbnail_${idx}.png"
  curl -sS -o "$out_file" "$img_url"
  echo "DONE: $out_file"
  echo ""
done

echo "=== Batch complete. Output: $OUT_DIR ==="
