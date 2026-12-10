---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I2
---

# The new-run form cannot choose a GPU or CPU

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I2
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Feature request
- **Request state:** Proposed
- **Workflow:** train
- **Severity:** Medium — a run always uses whatever device the worker sees
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** wiring the compute device into `NewRunPage`, `CreateRunRequest.device`, or the worker's `CUDA_VISIBLE_DEVICES`.
- **Search terms:** device, compute_device, CUDA_VISIBLE_DEVICES, CreateRunRequest.device, NewRunPage, string-to-index, CPU
- **Relates to:** [review-fixes plan](../plans/2026-07-14-review-fixes.md), [owner decisions](2026-12-09-owner-decisions.md)

## Summary

`NewRunPage` sends no `device`. `CreateRunRequest.device` is `int | None`.
The worker sets `CUDA_VISIBLE_DEVICES` only for an integer on the manifest.
The suite Compute panel stores a device string. How a stored string maps to
an index, and what CPU means, is an open owner decision. This record gives
the review-fixes plan's Task 4 an issue file, which the plan asked for.

## Impact

- On a machine with more than one device, a person cannot pick one per run.
- Choosing CPU for a small test run is not possible from the form.

## Environment / versions

```text
src/pdomain_ocr_trainer_spa/api/runs.py:56          device: int | None = None
src/pdomain_ocr_trainer_spa/worker/train.py:84-86   sets CUDA_VISIBLE_DEVICES for int only
frontend/src/pages/NewRunPage.tsx                   no "device" anywhere
```

## Evidence

1. `grep -n device frontend/src/pages/NewRunPage.tsx` returns nothing (2026-12-09).
2. `worker/train.py:84-86` read on 2026-12-09.

## Root-cause hypotheses

1. **(Most likely)** The mapping was left open on purpose. The plan says not
   to invent it before the owner decides.

## Defects to fix

1. After the decision, send the chosen device from the form and map it in the worker.

## Next steps

1. Owner answers `trainer:q-run-form-device` in the [owner decisions record](2026-12-09-owner-decisions.md).

## What is NOT broken (to scope the fix)

- Suite device persistence and the preference migration in `bootstrap.py`.

## Work graph

```yaml
- id: trainer:req-run-form-device
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-train-walkthrough]
- id: trainer:task-send-run-device
  kind: task
  state: open
  check: >-
    Submit a run with CPU and with each offered GPU. The request and worker use the agreed device mapping.
  links:
    part_of: trainer:req-run-form-device
    blocked_by:
      - target: trainer:q-run-form-device
        release_check: >-
          The owner records how a stored device string maps to CreateRunRequest.device, including CPU.
```

## Resolution

_Open._
