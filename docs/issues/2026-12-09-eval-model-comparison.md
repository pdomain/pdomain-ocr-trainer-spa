---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I1
---

# Eval scores one recognition model and cannot compare it with the current one

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I1
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Feature request
- **Request state:** Proposed
- **Workflow:** check
- **Severity:** Medium — the check workflow's main question has no screen
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** designing model checks, `EvalFormPage`, `EvalRequest`, or the boundary with `pdomain-pgdp-measure`.
- **Search terms:** compare models, baseline model, current model, eval form, val_source, held-out, PGDP pages, detection eval, typeface eval
- **Relates to:** [eval worker](2026-12-09-eval-worker-never-scores.md), [workflow review](2026-12-09-workflow-review.md), [owner decisions](2026-12-09-owner-decisions.md)

## Summary

The parent request's check workflow is to "measure a trained model against
held-out and real PGDP pages and compare it with the current model". The
trainer's eval takes one model. `EvalFormPage` fixes the task to
`recognition`, so detection and typeface models cannot be chosen. The
validation source is "Local" or a free-text path or `hf:repo@rev`, with no
list of sets. There is no side-by-side result. The parent request assigns
the check workflow to `pdomain-pgdp-measure`, `pdomain-ocr-cli` and
`pdomain-ocr-simple-gui`, so the trainer's share is an owner question.

## Impact

- A person cannot tell from the trainer whether a new model beats the one in use.
- Even after the eval worker is fixed, only recognition models can be checked from the form.

## Environment / versions

```text
frontend/src/pages/EvalFormPage.tsx:21       task state fixed to "recognition"
frontend/src/pages/EvalFormPage.tsx:122-176  one model picker; val source Local or free text
src/pdomain_ocr_trainer_spa/api/eval.py:43-52 EvalRequest has one model_name
```

## Evidence

1. `EvalFormPage.tsx:21`: `useState<string>("recognition")`, read on 2026-12-09.
2. `api/eval.py:43-52` lists `profile`, `task`, `model_name`, `val_source`,
   `persist_predictions`, `slice_glyph_features` and `notes`.
3. Picking "Custom path" sets the literal `"custom:"`, which is submitted if
   not edited (Explore review, `EvalFormPage.tsx:165`).

## Root-cause hypotheses

1. **(Most likely)** Eval was built as a per-model report. Comparison was
   expected from `pdomain-pgdp-measure`. Inference.

## Defects to fix

1. Let the form choose any task the model has.
2. Offer known validation sets, and reject an unedited custom path.
3. After the owner decides the boundary, either add a comparison view or link to the measure tool.

## Next steps

1. Owner answers `trainer:q-check-boundary`.
2. Fix the task and validation-set defects, which are needed either way.

## What is NOT broken (to scope the fix)

- The result table's slice sorting and support flags.

## Work graph

```yaml
- id: trainer:req-eval-compare-models
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-check-walkthrough]
    blocked_by:
      - target: trainer:bug-eval-worker-raises
        release_check: A production eval run writes a result file for a real model.
```

## Resolution

_Open._
