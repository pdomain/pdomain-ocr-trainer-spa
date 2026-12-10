---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I2
---

# Typeface kanban apply writes labels.json, but the board and training read metadata.jsonl

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I2
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Bug
- **Request state:** Proposed
- **Workflow:** train
- **Severity:** High — an applied typeface move is lost on reload and never reaches training
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** changing typeface-classification dataset apply, `_write_labels`, or `metadata.jsonl` handling.
- **Search terms:** typeface apply, labels.json, metadata.jsonl, _write_labels, _read_task_labels, typeface-classification kanban
- **Relates to:** [roadmap](../roadmap.md), [M12 Typeface classifier](2026-07-21-gh-014-m12-typeface-classifier.md), [workflow review](2026-12-09-workflow-review.md)

## Summary

A person moves typeface crops between `unassigned`, `train` and `val` on
`/profiles/:name/datasets/typeface-classification` and presses Apply. Apply
writes the moves to `labels.json`. The board and the typeface training config
read `metadata.jsonl`. So the board reloads without the move, and a typeface
run trains on the old split. The roadmap already lists this under "Typeface
apply writes a file the board does not read"; it had no issue file.

## Impact

- Typeface dataset curation is silently lost. Apply reports success.
- Typeface training, once wired, would train on a split the person did not choose.

## Environment / versions

```text
repo: pdomain-ocr-trainer-spa master 6c2d012
code: src/pdomain_ocr_trainer_spa/domain/datasets.py
route: POST /api/profiles/{profile}/datasets/typeface-classification/apply
```

## Evidence

Read from source on 2026-12-09. Tests were not run.

1. `domain/datasets.py:184-192` `_read_task_labels` reads `metadata.jsonl`
   for typeface and glyph tasks and `labels.json` otherwise. The kanban read at
   line 418 uses it.
2. Apply's move helpers at `domain/datasets.py:579-609` call `_read_labels`
   and `_write_labels` for every task. `_write_labels` at line 195 writes only
   `labels.json`.
3. `api/datasets.py:83-94`: a partial failure returns 200 with
   `X-Apply-Errors`; a full failure is 409 `dataset.apply_failed`. Neither
   path detects the wrong file.

## Root-cause hypotheses

1. **(Most likely)** Apply was written for the detection and recognition
   `labels.json` layout, and the typeface `metadata.jsonl` reader was added
   later without a matching writer.

## Defects to fix

1. Apply must read and write the same file the board reads for each task.
2. A test must apply a typeface move and reload the board to see it.

## Next steps

1. Write the failing reload test for a typeface move.
2. Route apply through a per-task reader and writer pair.

## What is NOT broken (to scope the fix)

- Detection and recognition apply, which use `labels.json` on both sides.

## Work graph

```yaml
- id: trainer:bug-typeface-apply-labels-file
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-train-walkthrough]
- id: trainer:task-persist-typeface-apply
  kind: task
  state: open
  check: >-
    Apply a typeface move, reload the board and read the training split. Both reflect the move in metadata.jsonl.
  links:
    part_of: trainer:bug-typeface-apply-labels-file
```

## Resolution

_Open._
