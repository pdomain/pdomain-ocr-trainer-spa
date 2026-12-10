---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I1
---

# Owner decisions the trainer's open work waits on

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I1
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Investigation
- **Request state:** Proposed
- **Workflow:** train
- **Severity:** Medium — seven open questions block or shape trainer work
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** asking "what needs the owner?" for the trainer, or before starting work on a record this file names.
- **Search terms:** owner decision, human_decides, device mapping, toast hook, classifier package, dataset sources, check boundary, publish scope, rs-trainer, frontend charters
- **Relates to:** [intent map](../context/intent-map.md), [roadmap](../roadmap.md), [docs drift](2026-12-09-docs-drift-after-december-rollout.md)

## Summary

Seven questions are open for the owner. The intent map supplied three, the
walkthrough supplied three, and the production eval proof needs explicit
model-use authorization under the rollout owner gate. The three decisions in the Dec 2–6 rollout file `rs-trainer.md`
were answered and applied on 2026-12-09, so they are recorded below as
answered, with their diagrams.

## Impact

- The [issue index](README.md#backlog-readiness) lists the affected tasks and
  their release checks. Source review and offline checks can proceed where
  their prerequisites are met and the work is authorized.

## Environment / versions

```text
sources: docs/context/intent-map.md "Needs owner decision";
         /mnt/work/projects/pdomain/docs/coordination/2026-12-05-resume/decisions/rs-trainer.md;
         commit 671222c (owner approval 2026-12-09, pda:ovr, b-20261209-2208-37c6)
```

## Evidence

### Open: needs the owner

1. **`trainer:q-run-form-device`.** How does the stored suite device string
   map to `CreateRunRequest.device`, an integer, and what does CPU mean for a
   run? From the intent map and the review-fixes plan, Task 4. Affects
   [run form device](2026-12-09-run-form-device.md).
2. **`trainer:q-toast-hook`.** Mount `useNotificationStream` or delete it?
   From the intent map. Affects [Jobs surfaces](2026-07-21-gh-025-unify-jobs-surfaces.md).
3. **`trainer:q-classifier-package-scope`.** Should a typeface or glyph
   classifier be built, as a separate model package? From the intent map and
   `pdomain-ocr-training` `docs/ROADMAP.md`. Affects [M12](2026-07-21-gh-014-m12-typeface-classifier.md)
   and [M14](2026-07-21-gh-016-m14-glyph-classifier.md).
4. **`trainer:q-dataset-sources-home`.** Which repo builds datasets from
   synthetic and source data, and imports Hub datasets: the trainer,
   `pdomain-source-data`, `pdomain-ocr-synth`, or `pdomain-ocr-training`?
   Inference from the parent request's train workflow and the roadmap's
   "This repo does not depend on `pdomain-ocr-synth`". Affects
   [synthetic and source datasets](2026-12-09-synthetic-and-source-datasets.md)
   and [Hub import](2026-12-09-hf-dataset-import-unreachable.md).
5. **`trainer:q-check-boundary`.** Should the trainer compare a new model with
   the current one, or hand that to `pdomain-pgdp-measure`? The parent
   request lists measure, OCR CLI and simple GUI for the check workflow.
   Affects [eval comparison](2026-12-09-eval-model-comparison.md).
6. **`trainer:q-publish-in-scope`.** Is Hub publish part of the toolkit's
   first usable version? The parent request does not name it. Affects
   [publish](2026-12-09-publish-upload-missing.md) and [env flags](2026-12-09-env-flags-unread.md).

7. **`trainer:q-eval-model-use`.** May the production eval proof use a
   specific small trained model and validation dataset? The trained-model-use
   gate is in `OWNER-DIGEST.md`. Affects the [production eval proof](2026-12-09-eval-worker-never-scores.md)
   and the later [M12 round-trip](2026-07-21-gh-014-m12-typeface-classifier.md),
   which needs separate approval for its own run and publication.

### Answered on 2026-12-09

These were open in `OWNER-DIGEST.md`. Commit `671222c` records "Owner approved
2026-12-09 (pda:ovr, b-20261209-2208-37c6)".

1. **`trainer:q-frontend-charters`.** Approve the frontend `may_import` and
   `public` lists. Applied as D1.
   Diagram: [frontend-imports](/mnt/work/projects/pdomain/docs/coordination/2026-12-05-resume/decisions/rs-trainer-pictures/frontend-imports.svg) ·
   [PlantUML source](/mnt/work/projects/pdomain/docs/coordination/2026-12-05-resume/decisions/rs-trainer-pictures/frontend-imports.puml)
2. **`trainer:q-public-entry-exceptions`.** Accept the 11 public-entry
   exceptions as one set. Applied as D2. Sprawl still warns on them; see
   [accepted edges](2026-12-09-sprawl-accepted-edges-still-warn.md).
   Diagram: [exception-review](/mnt/work/projects/pdomain/docs/coordination/2026-12-05-resume/decisions/rs-trainer-pictures/exception-review.svg) ·
   [PlantUML source](/mnt/work/projects/pdomain/docs/coordination/2026-12-05-resume/decisions/rs-trainer-pictures/exception-review.puml)
3. **`trainer:q-module-owns`.** Approve the ten missing `owns` statements.
   Applied as D3.
   Diagram: [ownership](/mnt/work/projects/pdomain/docs/coordination/2026-12-05-resume/decisions/rs-trainer-pictures/ownership.svg) ·
   [PlantUML source](/mnt/work/projects/pdomain/docs/coordination/2026-12-05-resume/decisions/rs-trainer-pictures/ownership.puml)

## Root-cause hypotheses

1. Product scope for the toolkit was set on 2026-12-07, after most of this
   code shipped, so several boundaries were never decided.

## Defects to fix

1. Answer the seven open questions, or say which can wait.

## Next steps

1. Owner reads the seven open questions. Agents keep the answers in this file's work graph.

## What is NOT broken (to scope the fix)

- Work on records no question blocks can start without these answers.

## Work graph

```yaml
- id: trainer:q-run-form-device
  kind: question
  question:
    prompt: How does the stored suite device string map to CreateRunRequest.device (an integer), and what does CPU mean for a training run?
    route: human_decides
    status: open
    affects: [trainer:req-run-form-device]
  links:
    originates_from: [intake:obs-pdomain-toolkit-goal]
- id: trainer:q-toast-hook
  kind: question
  question:
    prompt: Should useNotificationStream be mounted so terminal job events toast, or deleted?
    route: human_decides
    status: open
    affects: [trainer:bug-toast-hook-unmounted]
  links:
    originates_from: [intake:obs-pdomain-toolkit-goal]
- id: trainer:q-classifier-package-scope
  kind: question
  question:
    prompt: Should a typeface or glyph classifier be built, and if so as a separate model package rather than in pdomain-ocr-training?
    route: human_decides
    status: open
    affects: [trainer:req-m12-typeface-classifier, trainer:req-m14-glyph-classifier]
  links:
    originates_from: [intake:obs-pdomain-toolkit-goal]
- id: trainer:q-dataset-sources-home
  kind: question
  question:
    prompt: Which repo builds training datasets from synthetic data, source data and Hugging Face datasets, and how does the trainer receive them?
    route: human_decides
    status: open
    affects: [trainer:req-synth-source-datasets, trainer:req-hf-dataset-import]
  links:
    originates_from: [intake:obs-pdomain-toolkit-goal]
- id: trainer:q-check-boundary
  kind: question
  question:
    prompt: Does the trainer compare a new model with the current one, or does pdomain-pgdp-measure own model comparison?
    route: human_decides
    status: open
    affects: [trainer:req-eval-compare-models, trainer:task-choose-model-comparison-path]
  links:
    originates_from: [intake:obs-pdomain-toolkit-goal]
- id: trainer:q-publish-in-scope
  kind: question
  question:
    prompt: Is Hugging Face dataset and model publish part of the toolkit's first usable version?
    route: human_decides
    status: open
    affects: [trainer:req-publish-upload, trainer:bug-env-flags-unread, trainer:task-publish-upload, trainer:task-prove-typeface-round-trip]
  links:
    originates_from: [intake:obs-pdomain-toolkit-goal]
- id: trainer:q-eval-model-use
  kind: question
  question:
    prompt: May the production eval proof use the specific small trained model and validation dataset proposed for the run?
    route: human_decides
    status: open
    affects: [trainer:task-prove-production-eval, trainer:task-prove-typeface-round-trip]
  links:
    originates_from: [trainer:obs-check-walkthrough]
- id: trainer:q-frontend-charters
  kind: question
  question:
    prompt: Approve the frontend may_import and public charter lists in rs-trainer.md section 1?
    route: human_decides
    status: answered
    affects: [trainer:req-sprawl-size-duplication]
    answer: Approved and applied as D1.
    answered_by: human
    evidence: Commit 671222c, "Owner approved 2026-12-09 (pda:ovr, b-20261209-2208-37c6)".
  links:
    originates_from: [intake:obs-pdomain-toolkit-goal]
- id: trainer:q-public-entry-exceptions
  kind: question
  question:
    prompt: Accept the 11 public-entry Sprawl exceptions as one set, per rs-trainer.md section 2?
    route: human_decides
    status: answered
    affects: [trainer:bug-sprawl-accepted-edges-warn]
    answer: Accepted and applied as D2.
    answered_by: human
    evidence: Commit 671222c, "Owner approved 2026-12-09 (pda:ovr, b-20261209-2208-37c6)".
  links:
    originates_from: [intake:obs-pdomain-toolkit-goal]
- id: trainer:q-module-owns
  kind: question
  question:
    prompt: Approve the ten missing owns statements in rs-trainer.md section 3?
    route: human_decides
    status: answered
    affects: [trainer:req-sprawl-size-duplication]
    answer: Approved and applied as D3.
    answered_by: human
    evidence: Commit 671222c, "Owner approved 2026-12-09 (pda:ovr, b-20261209-2208-37c6)".
  links:
    originates_from: [intake:obs-pdomain-toolkit-goal]
```

## Resolution

_Open._
