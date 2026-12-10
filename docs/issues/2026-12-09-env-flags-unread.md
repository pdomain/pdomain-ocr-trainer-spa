---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I2
---

# Three feature flags are emitted to the browser and read by nothing

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I2
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Bug
- **Request state:** Proposed
- **Workflow:** train
- **Severity:** Low — settings that look like switches do nothing
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** changing `/env.js`, `Settings.enable_*`, or gating typeface, glyph or publish UI.
- **Search terms:** env.js, enableTypefaceTraining, enableGlyphTraining, enableHfPublish, enable_hf_publish, enable_glyph_training, feature flag
- **Relates to:** [roadmap](../roadmap.md), [Hugging Face read and publish](../architecture/huggingface.md)

## Summary

`/env.js` emits `enableTypefaceTraining`, `enableGlyphTraining` and
`enableHfPublish` from `Settings`. No React module reads them, and no route
checks them. `enable_glyph_training` defaults to true although glyph training
is rejected with 422 `run.task_unsupported`.

## Impact

- An operator who sets `PD_OCR_TRAINER_SPA_ENABLE_HF_PUBLISH=false` still sees
  and can submit the publish form.
- The UI offers typeface and glyph actions whatever the flags say.

## Environment / versions

```text
src/pdomain_ocr_trainer_spa/settings.py:58-60
src/pdomain_ocr_trainer_spa/api/env_js.py:26-28
```

## Evidence

1. `grep -rn 'enableTypefaceTraining\|enableGlyphTraining\|enableHfPublish' frontend/src`
   outside tests returns nothing (2026-12-09).
2. `settings.py:59`: `enable_glyph_training: bool = True`.

## Root-cause hypotheses

1. **(Most likely)** The flags were planned as UI gates and the gating was not built.

## Defects to fix

1. Either gate the UI and routes on the flags, or remove the flags.

## Next steps

1. Decide with the publish and classifier-scope decisions, since the flags exist for those features.

## What is NOT broken (to scope the fix)

- `/env.js` itself and `driverContractVersion`.

## Work graph

```yaml
- id: trainer:bug-env-flags-unread
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-train-walkthrough]
```

## Resolution

_Open._
