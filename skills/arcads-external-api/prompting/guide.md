# Creative Brief Playbook

This playbook provides a structured workflow for generating video creative briefs.

## Phase 1: Capture Intent

Gather core marketing details:
- Target audience
- Desired viewer response
- Product/benefit
- Opening hook strategy
- Call-to-action language
- Technical constraints

## Phase 2: Synthesize Direction

Convert brief elements into a "single coherent prompt" rather than keyword lists. Include specifics like:
- Subject matter
- Environment
- Camera techniques
- Lighting approach
- Visual style
- Audio atmosphere (when applicable)

## Phase 3: Route to Model

Consult the decision tree in `SKILL.md`, select the appropriate vendor (Sora 2, Veo 3.1, Kling 3.0, Seedance 2.0, or Nano Banana), and review that model's prompt library file to align terminology with vendor requirements. Prepare necessary IDs from prior API responses.

## Phase 4: Apply Brand Context

Reference any existing `MASTER_CONTEXT.md` guidelines covering brand voice, restricted language, or proven prompt patterns.

## Phase 5: Validation

Confirm:
- Required JSON fields match OpenAPI specs
- Vendor-specific language is applied
- No sensitive data appears in requests
- User approves technical settings like aspect ratio and duration
