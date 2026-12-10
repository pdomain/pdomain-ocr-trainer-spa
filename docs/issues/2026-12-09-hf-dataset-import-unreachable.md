---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I2
---

# A Hugging Face dataset cannot be brought into a profile

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I2
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Feature request
- **Request state:** Proposed
- **Workflow:** train
- **Severity:** Medium — remote datasets are visible to the API only, and never usable
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** changing `adapters/dataset_sources/huggingface.py`, `api/sources.py`, or adding a dataset import path.
- **Search terms:** huggingface preview, fetch_repo_to_local, fetch_to_local, dataset import, snapshot_download, sources route
- **Relates to:** [Hugging Face read and publish](../architecture/huggingface.md), [workflow review](2026-12-09-workflow-review.md)

## Summary

`GET /api/sources/huggingface/preview` reads up to 50 rows of a remote
dataset, but no page calls it. The adapter has `fetch_repo_to_local`, which
snapshots a repo and lays it out as a detection or recognition dataset, but
nothing calls that either. `list` and `fetch_to_local` raise
`NotImplementedError`. So a dataset published to the Hub, by this suite or
anyone else, cannot become training data through the app.

## Impact

- The train workflow's data comes only from labeler exports and files a
  person places by hand under `~/ml-training`.
- The eval form accepts `hf:repo@rev` as a validation source, but the worker
  cannot score anything, so that path is unproven.

## Environment / versions

```text
src/pdomain_ocr_trainer_spa/adapters/dataset_sources/huggingface.py:49-76 (list, fetch_to_local raise), :81-200 (fetch_repo_to_local, materialize helpers)
src/pdomain_ocr_trainer_spa/api/sources.py:58-82 (preview)
frontend/src: no caller of /api/sources
```

## Evidence

1. `grep -rn fetch_repo_to_local src` finds only its definition (2026-12-09).
2. `grep -rln 'sources/hugging' frontend/src` returns nothing.
3. Sprawl flags `list` and `fetch_to_local` as placeholders.

## Root-cause hypotheses

1. **(Most likely)** Import was planned with the dropped source-list route,
   and only preview shipped. The roadmap's dropped list names "A source-list route".

## Defects to fix

1. A route and page action that imports a Hub dataset into a profile's training or validation root.
2. Remove the raising placeholders if import uses `fetch_repo_to_local` instead.

## Next steps

1. Decide whether Hub import belongs in the trainer or in `pdomain-source-data`.
   This is part of `trainer:q-dataset-sources-home` in the [owner decisions](2026-12-09-owner-decisions.md).

## What is NOT broken (to scope the fix)

- Preview and its token handling.

## Work graph

```yaml
- id: trainer:req-hf-dataset-import
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-train-walkthrough]
- id: trainer:task-import-hub-dataset
  kind: task
  state: open
  check: >-
    A known Hub dataset revision becomes selectable from the intended training profile through the agreed import path.
  links:
    part_of: trainer:req-hf-dataset-import
    blocked_by:
      - target: trainer:q-dataset-sources-home
        release_check: >-
          The owner names the repo that imports Hub datasets and confirms how they reach a profile.
```

## Resolution

_Open._
