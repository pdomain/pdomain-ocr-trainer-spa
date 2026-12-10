---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I1
---

# The trainer cannot build a dataset from synthetic or source data

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I1
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Feature request
- **Request state:** Proposed
- **Workflow:** train
- **Severity:** Medium — one of the three data sources the owner named has no path
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** planning dataset building, synthetic data, `pdomain-ocr-synth`, or `pdomain-source-data` integration.
- **Search terms:** synthetic data, pdomain-ocr-synth, pdomain-source-data, dataset mix, dataset builder, source data
- **Relates to:** [workflow review](2026-12-09-workflow-review.md), [owner decisions](2026-12-09-owner-decisions.md)

## Summary

The parent request defines the train workflow as "build datasets from labels,
source data and synthetic data, then run training". The trainer reads labeler
exports and local folders. It has no way to generate, import or mix synthetic
data from `pdomain-ocr-synth` or pages from `pdomain-source-data`. The roadmap
states "This repo does not depend on `pdomain-ocr-synth`." Inference: the
gap may belong in another repo, so where it lives is an owner question.

## Impact

- A person who wants a mixed dataset must build it with other tools and copy
  it under `~/ml-training/<profile>/<task>/` by hand.
- An agent has no operation for it.

## Environment / versions

```text
pyproject.toml dependencies: pdomain-book-tools, pdomain-book-contracts, pdomain-ops, pdomain-ocr-training (no synth, no source-data)
grep -rn -i 'synth\|source_data' src frontend/src: no dataset-building code (2026-12-09)
```

## Evidence

1. The parent request `intake:req-pdomain-ocr-toolkit`, workflow 2.
2. `docs/roadmap.md`, "Kanban, training defaults, and `create_run` reject the glyph classifier".
3. Dataset sources in the code are the labeler export manifest
   (`domain/labeler_export.py`) and the local training and validation roots.

## Root-cause hypotheses

1. **(Most likely)** Synthetic and source data were produced by separate tools
   and never connected to the trainer's dataset model.

## Defects to fix

1. Decide where mixed datasets are built.
2. Give the trainer a way to select or import them into a profile.

## Next steps

1. Owner answers `trainer:q-dataset-sources-home`.

## What is NOT broken (to scope the fix)

- Labeler-export datasets and the kanban split.

## Work graph

```yaml
- id: trainer:req-synth-source-datasets
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-train-walkthrough]
- id: trainer:task-receive-mixed-dataset
  kind: task
  state: open
  check: >-
    A training profile can select a dataset containing labels, synthetic data and source pages through the agreed handoff.
  links:
    part_of: trainer:req-synth-source-datasets
    blocked_by:
      - target: trainer:q-dataset-sources-home
        release_check: >-
          The owner names the repo that builds mixed datasets and how the trainer receives them.
```

## Resolution

_Open._
