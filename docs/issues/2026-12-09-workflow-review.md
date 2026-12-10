---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I1
---

# Train and check in the trainer today: a person must type URLs, eval always fails, and an agent has no supported interface

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I1
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Investigation
- **Request state:** Proposed
- **Workflow:** train
- **Severity:** High — neither workflow completes end to end in the app
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** deciding what to fix first in the trainer, preparing the UI consult, or checking whether an agent can train or check a model.
- **Search terms:** workflow review, walkthrough, train workflow, check workflow, agent interface, pdomain:ac-workflow-review, pdomain:ac-agent-interface
- **Relates to:** [roadmap](../roadmap.md), [trainer workflows](../architecture/trainer-workflows.md), [owner decisions](2026-12-09-owner-decisions.md), [UI page review](2026-12-09-ui-page-review.md)

## Summary

This record covers `pdomain:ac-workflow-review` and `pdomain:ac-agent-interface`
for the trainer's three workflows: train, check and agent-interface. A person
can train a detection or recognition model, but must type `/runs/new` to
start, may lose dataset work, and cannot trust the progress dock. Typeface
training reaches a method the production runner lacks. Checking a model
always fails, because the eval worker raises. An agent can call the JSON API
but has no supported, documented interface for either workflow.

The steps come from source and docs read on 2026-12-09. The app was not
started and no run was made, because model runs are gated on the owner.

## Impact

- The toolkit goal, "A person can follow each workflow from start to finish
  in the apps without falling back to scripts", is not met for train or check.

## Environment / versions

```text
pdomain-ocr-trainer-spa master 6c2d012; launcher pdomain-ocr-trainer-ui (default port 8081)
locked: pdomain-ops 0.12.6, pdomain-ocr-training 0.4.2, @pdomain/pdomain-ui ^0.13.0
data roots: ~/ml-training, ~/ml-validation, ~/shared-models; labeler exports via pdomain-ops doctr-export-root
```

## Evidence

### Train: how a person does it today

| Step | What the person does | Where it breaks |
| --- | --- | --- |
| 1 | Run `pdomain-ocr-trainer-ui`. The browser opens `/profiles`. | Works. |
| 2 | Export pages from the labeler. The trainer shows a "fresh labeled pages" banner. | "Open Datasets" goes to `/datasets`, not a route: [banner links](2026-12-09-banner-links-not-routes.md). |
| 3 | Create or open a profile on `/profiles`. | Delete and "Migrate Legacy" act without confirmation: [UI page review](2026-12-09-ui-page-review.md). |
| 4 | Bring in data that is not from the labeler. | No path for synthetic or source data: [synthetic and source datasets](2026-12-09-synthetic-and-source-datasets.md). Hub datasets can be previewed by API only: [Hub import](2026-12-09-hf-dataset-import-unreachable.md). |
| 5 | Open the dataset board from the profile page's Datasets tab. | The tab opens only the recognition board. Detection and typeface boards need a typed URL: [navigation gaps](2026-12-09-train-workflow-navigation-gaps.md). |
| 6 | Scan, move crops with `t`, `v`, `u`, then Apply. | Staged moves vanish on a stray `d` or `r` or on leaving the page: [kanban](2026-12-09-kanban-staged-moves-lost.md). Typeface Apply writes a file the board does not read: [typeface apply](2026-12-09-typeface-apply-writes-wrong-file.md). |
| 7 | Edit detection or recognition training defaults on the profile page. | Switching tab discards edits: [UI page review](2026-12-09-ui-page-review.md). |
| 8 | Start a run at `/runs/new`. | No page links there: [navigation gaps](2026-12-09-train-workflow-navigation-gaps.md). No device choice: [run form device](2026-12-09-run-form-device.md). A second run is refused with 409 `run.already_running`; runs are not queued. |
| 9 | Watch progress in the jobs dock and on run detail. | The dock shows 0.42 as 0.42% and opens the wrong page: [jobs dock](2026-12-09-jobs-dock-row-mapping.md). No toast at the end: [Jobs surfaces](2026-07-21-gh-025-unify-jobs-surfaces.md). A failed run shows no stderr or reason: [run detail](2026-12-09-run-detail-missing-failure-info.md). |
| 10 | For typeface, the run calls `train_typeface`. | The production runner's typed interface lacks it: [M12](2026-07-21-gh-014-m12-typeface-classifier.md). Glyph training is refused: [M14](2026-07-21-gh-016-m14-glyph-classifier.md). |
| 11 | Open the model from run detail's "Open Model". | Works, by full page reload. |
| 12 | Publish the model or dataset on `/publish`. | Always fails after validation: [publish](2026-12-09-publish-upload-missing.md). Flags meant to hide it are unread: [env flags](2026-12-09-env-flags-unread.md). |

No guide describes these steps: [user guide](2026-12-09-user-guide-missing.md).
Green CI did not catch the breaks: [test gaps](2026-12-09-test-gaps.md).

### Check: how a person does it today

| Step | What the person does | Where it breaks |
| --- | --- | --- |
| 1 | Open `/eval` from the rail, or "Open Eval" on run or model detail. | Works. |
| 2 | Pick profile, model and validation source. | Detection and recognition are selectable. Validation is "Local" or free text: [eval comparison](2026-12-09-eval-model-comparison.md). |
| 3 | Submit. The app opens `/runs/:id`. | The worker raises before scoring, for every task: [eval worker](2026-12-09-eval-worker-never-scores.md). No link to the result: [navigation gaps](2026-12-09-train-workflow-navigation-gaps.md). |
| 4 | Open `/eval/:runId/result` by URL. | Shows "has not finished yet" forever for a failed eval: [UI page review](2026-12-09-ui-page-review.md). |
| 5 | Read slices and per-class results. | Slices are not carried from the worker: [M13](2026-07-21-gh-015-m13-glyph-eval-slicing.md). Per-class typeface metrics are stored but not shown: [M12](2026-07-21-gh-014-m12-typeface-classifier.md). |
| 6 | Compare with the model in use, and with real PGDP pages. | No comparison exists; the boundary with `pdomain-pgdp-measure` is open: [owner decisions](2026-12-09-owner-decisions.md). |

### Can an agent do the same?

No supported interface exists for either workflow. Details are in
[agent control](2026-12-09-agent-control-interface.md).

| Workflow | Agent path today | Supported? |
| --- | --- | --- |
| Train | Raw HTTP: `POST /api/profiles`, `POST .../datasets/{task}/scan` and `/apply`, `PUT .../training-defaults/{task}`, `POST /api/runs`, `GET /api/jobs/{job_id}/events`, `GET /api/models`. The schema is at `/openapi.json` while the app runs. | No. No control CLI, no guide, no revision check on edits, and no replay-safe write IDs. The `openapi-export` recipe is broken: [openapi export](2026-12-09-openapi-export-missing-module.md). |
| Check | Raw HTTP: `POST /api/eval`, then `GET /api/eval/{run_id}/result`. | No. The same gaps, and every eval fails. |
| Agent-interface | `specs/13-driver-contract.md` lists test ids for a browser driver, but its test greps source and no driver exists. | No. The 2026-12-02 design plans `pdomain-ocr-trainer-control`; its shared modules are unreleased on pdomain-ops branch `feat/agent-control`. |

## Root-cause hypotheses

1. **(Most likely)** The app shipped page by page through milestones M0–M11
   with seam tests, and no one walked a whole workflow since.

## Defects to fix

The linked records. In order of what unblocks most:

1. [Eval worker](2026-12-09-eval-worker-never-scores.md), which blocks the whole check workflow.
2. [Navigation gaps](2026-12-09-train-workflow-navigation-gaps.md) and [jobs dock](2026-12-09-jobs-dock-row-mapping.md), small fixes on the train path.
3. [Typeface apply](2026-12-09-typeface-apply-writes-wrong-file.md), silent data loss.
4. [Agent control](2026-12-09-agent-control-interface.md), after the shared releases.
5. The UI consult over [UI page review](2026-12-09-ui-page-review.md).

## Next steps

1. Owner answers the open questions in [owner decisions](2026-12-09-owner-decisions.md).
2. Check the [issue index](README.md#backlog-readiness) for prerequisites and release checks.

## What is NOT broken (to scope the fix)

- Profile, dataset, run and model routes for detection and recognition.
- Labeler export discovery and freshness.
- Live run progress over SSE on run detail.

## Work graph

```yaml
- id: trainer:obs-train-walkthrough
  kind: observation
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [intake:obs-pdomain-toolkit-goal]
- id: trainer:obs-check-walkthrough
  kind: observation
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [intake:obs-pdomain-toolkit-goal]
- id: trainer:obs-agent-walkthrough
  kind: observation
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [intake:obs-pdomain-toolkit-goal]
```

## Resolution

_Open._
