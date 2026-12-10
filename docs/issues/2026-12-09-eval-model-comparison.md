---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I1
---

# Eval accepts one model and has no path to compare it with the current one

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
trainer's eval form takes one model. It offers detection and recognition.
Typeface is absent, and [the worker fails before scoring](2026-12-09-eval-worker-never-scores.md). The
validation source is "Local" or a free-text path or `hf:repo@rev`, with no
list of sets. There is no side-by-side result. The parent request assigns
the check workflow to `pdomain-pgdp-measure`, `pdomain-ocr-cli` and
`pdomain-ocr-simple-gui`, so the trainer's share is an owner question.

## Impact

- A person cannot tell from the trainer whether a new model beats the one in use.
- Typeface is absent from the task picker. Production typeface scoring depends on the [M12 classifier contract](2026-07-21-gh-014-m12-typeface-classifier.md).

## Environment / versions

```text
frontend/src/pages/EvalFormPage.tsx:21       default task is "recognition"
frontend/src/pages/EvalFormPage.tsx:122-176  one model picker; val source Local or free text
src/pdomain_ocr_trainer_spa/api/eval.py:43-52 EvalRequest has one model_name
```

## Evidence

1. The initial intake read `useState<string>("recognition")` at line 21 as a fixed task.
   `EvalFormPage.tsx:13,109-117` defines detection and recognition and calls
   `setTask(t)` when either radio button changes.
2. `api/eval.py:43-52` lists `profile`, `task`, `model_name`, `val_source`,
   `persist_predictions`, `slice_glyph_features` and `notes`.
3. Picking "Custom path" sets the literal `"custom:"`, which is submitted if
   not edited (Explore review, `EvalFormPage.tsx:165`).

## Root-cause hypotheses

1. **(Most likely)** Eval was built as a per-model report. Comparison was
   expected from `pdomain-pgdp-measure`. Inference.

## Defects to fix

1. Keep this record focused on validation-source selection and model comparison.
   Track typeface scoring and task availability with M12.
2. Offer known validation sets, and reject an unedited custom path.
3. After the owner decides the boundary, either add a comparison view or link to the measure tool.

## Next steps

1. Owner answers `trainer:q-check-boundary`.
2. Review validation-source selection independently. If the owner selects
   trainer-side comparison, verify it with real results after the production
   eval proof. A handoff to Measure uses that tool’s own result path.

## What is NOT broken (to scope the fix)

- The result table's slice sorting and support flags.

## Work graph

```yaml
- id: trainer:req-eval-compare-models
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-check-walkthrough]
- id: trainer:task-validate-eval-source
  kind: task
  state: open
  check: >-
    Submitting an untouched Custom path is rejected and the operator can select a known validation set.
  links:
    part_of: trainer:req-eval-compare-models
- id: trainer:task-choose-model-comparison-path
  kind: task
  state: open
  check: >-
    The trainer provides the agreed compare entry point or hands off to the owning app.
  links:
    part_of: trainer:req-eval-compare-models
    blocked_by:
      - target: trainer:q-check-boundary
        release_check: >-
          The owner assigns model comparison to the trainer or pdomain-pgdp-measure.
- id: trainer:task-verify-model-comparison
  kind: task
  state: open
  check: >-
    Through the agreed entry point, an operator can compare the candidate with the model in use against the same validation inputs.
  links:
    part_of: trainer:req-eval-compare-models
    blocked_by:
      - target: trainer:task-choose-model-comparison-path
        release_check: >-
          The agreed entry point can read results from its owning app.
          Trainer-side comparison needs a working production eval result.
```

## Resolution

_Open._
