---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I1
---

# The eval worker never scores a model, for any task

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I1
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Bug
- **Request state:** Proposed
- **Workflow:** check
- **Severity:** High — the check workflow cannot produce a single result
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`; locked `pdomain-ocr-training` 0.4.2
- **Read when:** wiring production evaluation, `LocalEvalRunner`, or `worker/evaluate.py`.
- **Search terms:** _build_runner, LocalEvalRunner, eval raises, RuntimeError, production eval, check a model
- **Relates to:** [M13 Glyph eval slicing](2026-07-21-gh-015-m13-glyph-eval-slicing.md), [runs and evaluation](../architecture/runs-and-evaluation.md), [workflow review](2026-12-09-workflow-review.md)

## Summary

`POST /api/eval` creates an eval run and starts a worker, but the worker's
`_build_runner` always raises `RuntimeError`. No detection, recognition or
typeface model can be scored. The existing M13 record treats this raise as
part of glyph slicing. This record splits it out, because plain detection and
recognition eval need no slicing. The raise message blames missing glyph
inputs that the locked package already has.

## Impact

- A person cannot check any trained model from `/eval`. Every eval run fails.
- An agent has no supported way to score a model through this app.
- Production M13 slicing and the M12 round-trip wait for a working eval worker.
  Trainer-side comparison would use its results if the owner chooses that path.

## Environment / versions

```text
repo: pdomain-ocr-trainer-spa master 6c2d012
code: src/pdomain_ocr_trainer_spa/worker/evaluate.py:84-96
lock: pdomain-ocr-training 0.4.2 (uv.lock line 1924)
test: tests/unit/worker/test_evaluate.py::test_build_runner_surfaces_upstream_gap
```

## Evidence

Read from source on 2026-12-09. Tests were not run.

1. `worker/evaluate.py:84-96`: `_build_runner` raises `RuntimeError("Real
   model evaluation is not wired up yet ... RecognitionEvalConfig has no
   glyph-annotation input and evaluate_recognition_impl hard-codes slices=[]")`.
2. The installed `pdomain_ocr_training` 0.4.2 has `class LocalEvalRunner` in
   `local_eval.py:258`, and `RecognitionEvalConfig` has
   `glyph_annotations_path` and `slice_glyph_features` in `protocols.py:387-388`.
   The raise text is stale.
3. `test_build_runner_surfaces_upstream_gap` locks the raise, so the test
   suite passes while production eval cannot run.
4. `docs/roadmap.md` and the architecture pages still name the locked version
   as 0.3.0. See the [docs drift record](2026-12-09-docs-drift-after-december-rollout.md).

## Root-cause hypotheses

1. **(Most likely)** Detection and recognition wiring was held back behind
   the M13 slicing gap, and was not revisited when the upstream package gained
   the glyph fields.

## Defects to fix

1. Build `LocalEvalRunner` in `_build_runner` for detection and recognition.
2. Replace `test_build_runner_surfaces_upstream_gap` with a test of the real
   runner construction.
3. Leave glyph slicing to the [M13 record](2026-07-21-gh-015-m13-glyph-eval-slicing.md).

## Next steps

1. Map `EvalRequest` fields to the 0.4.2 eval configs.
2. Prove one real recognition eval on a small model. That is a GPU or CPU
   model run, so it waits for the model-use decision in the
   [owner decisions record](2026-12-09-owner-decisions.md).

## What is NOT broken (to scope the fix)

- The eval form, `POST /api/eval`, the result routes and the result table.
- Job submission and the run record.

## Work graph

```yaml
- id: trainer:bug-eval-worker-raises
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-check-walkthrough]
- id: trainer:task-wire-eval-runner
  kind: task
  state: open
  check: >-
    A worker test constructs LocalEvalRunner for detection and recognition in place of the expected RuntimeError.
  links:
    part_of: trainer:bug-eval-worker-raises
- id: trainer:task-prove-production-eval
  kind: task
  state: open
  check: >-
    A small authorized recognition eval writes a result file for the submitted run.
  links:
    part_of: trainer:bug-eval-worker-raises
    blocked_by:
      - target: trainer:task-wire-eval-runner
        release_check: >-
          The real runner construction test passes for detection and recognition.
      - target: trainer:q-eval-model-use
        release_check: >-
          The owner authorizes the specific model and validation data for the production proof.
```

## Resolution

_Open._
