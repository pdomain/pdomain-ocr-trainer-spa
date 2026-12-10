---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I1
---

# Trainer UI problems, page by page, for the UI consult

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I1
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Bug
- **Request state:** Proposed
- **Workflow:** train
- **Severity:** Medium — many small defects add up to the owner's "a lot of problems"
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** preparing the trainer UI consult, or changing any page under `frontend/src/pages/`.
- **Search terms:** UI review, UI consult, page review, confirmation, empty state, unlabeled input, focus trap, raw JSON, ProfilesPage, ProfileDetailPage, RunListPage, NewRunPage, ModelsPage, ModelDetailPage, EvalFormPage, EvalResultPage, PublishPage
- **Relates to:** [workflow review](2026-12-09-workflow-review.md), [navigation gaps](2026-12-09-train-workflow-navigation-gaps.md)

## Summary

The owner said: "Our UI still has a lot of problems, we'll need UI expert
consults to design a better UI". This record lists the trainer's problems
page by page, as input to the consult (`pdomain:ac-ui-consult`). The
problems that break a workflow have their own records, linked below. The
rest are listed here. The source is a read-only review of
`frontend/src/` on 2026-12-09; the app was not run. Items marked inferred
were reasoned from code, not read directly.

## Impact

- Destructive actions without confirmation, unlabeled inputs and raw JSON make
  the app risky and hard to read, even where each workflow step works.

## Environment / versions

```text
frontend/src/pages/*.tsx, frontend/src/shell/, frontend/src/components/ at master 6c2d012
```

## Evidence

### Problems with their own records

- No link to `/runs/new`, the typeface board or eval results: [navigation gaps](2026-12-09-train-workflow-navigation-gaps.md).
- Dataset board loses staged moves: [kanban staged moves](2026-12-09-kanban-staged-moves-lost.md).
- Raw and swallowed errors: [raw errors](2026-12-09-raw-and-swallowed-errors.md).
- Run detail hides failures: [run detail](2026-12-09-run-detail-missing-failure-info.md).
- Dock rows: [jobs dock](2026-12-09-jobs-dock-row-mapping.md). Toasts: [Jobs surfaces](2026-07-21-gh-025-unify-jobs-surfaces.md).
- Banner links: [banner links](2026-12-09-banner-links-not-routes.md).
- Eval validation source and comparison: [eval comparison](2026-12-09-eval-model-comparison.md).
- Typeface scoring and class metrics: [M12](2026-07-21-gh-014-m12-typeface-classifier.md).
- Publish always fails: [publish](2026-12-09-publish-upload-missing.md).

### Shell

- `TrainerRail.tsx:4-5`: "Profiles" and "Datasets" both go to `/profiles`. Inferred: both highlight together.
- `HotkeyHelpDialog.tsx` is unused, and `?` help lists none of the board keys.
- `ComputePanelContent.tsx:37` links `/docs/runbooks/cuda-setup.md`, which the app likely does not serve (inferred) and which does not exist in `docs/runbooks/`.

### ProfilesPage (`/profiles`)

- `:29-32`, `:116-124`: Delete has no confirmation. Delete removes the profile directory recursively.
- `:43`: "Migrate Legacy" moves folders with no confirmation; its rejection is unhandled.
- `:84`: the profile link is not URL-encoded and reloads the page. No empty state for zero profiles.
- `ProfileEditDialog.tsx:275-281`: Escape closes mid-submit; no focus trap or autofocus.

### ProfileDetailPage (`/profiles/:name`)

- `:32`: no name falls back to `all`; the page fetches no profile, so a bad name still renders.
- `:77-79`: switching tab or task discards edited defaults without warning.
- `:96-109`: "Reset to seed" has no confirmation.
- `:117-130`: tabs are `aria-pressed` buttons, not a tab list. The status message stays after switching task.

### DatasetsPage and TypefaceKanbanPage

- `DatasetsPage.tsx:144-178`: the filter input has no label. Detection and recognition toggles also show on the typeface board. The count always says "pages". No empty-board message.

### RunListPage (`/runs`)

- No "New run" button and no delete; `deleteRun` in `api/runs.ts:106` is unused. No polling, so a running run's status is stale.
- `:15-16`: succeeded and running share a badge colour.
- `:81-88`: filters have placeholders and no labels.
- `:149`: "No runs yet." shows when filters hide every row, or next to an error.

### NewRunPage (`/runs/new`)

- `:16`: offers `typeface-classification`, but `runArgsEditorConfig.ts:55` shows recognition fields for it.
- `:39-52`: changing profile or task wipes edited arguments.
- `RunArgsEditor.tsx`: number fields accept empty or negative values; the qualifier field (`:120-126`) is not validated.

### RunDetailPage (`/runs/:runId`)

- Cancel has no confirmation and shows only for `running`, not `pending`. No back link to `/runs`.
- "Open Eval" shows for every run, including failed, eval and publish runs (`:31-39`).
- "Open Model" uses `window.location.href`, a full reload, and assumes the registry name equals `run.model_name` (inferred).

### ModelsPage (`/models`)

- `:155-160`: "Rename" is only a link to the detail page.
- `:86-88`: the task filter lacks typeface-classification; filter inputs are unlabeled.
- `:172`: "No models yet." shows when filters hide everything.
- No link to the run that produced a model, and no publish action.

### ModelDetailPage (`/models/:name`)

- `:150-172`: rename is an inline card with no validation; the unchanged name can be submitted.
- `:176-178`, `:190`: the sidecar and Best Eval show as raw JSON.
- No link to the producing run, no publish action, no back link.

### EvalFormPage (`/eval`)

- `?model=` carries no profile or task; a preselected detection model is filtered out of the list but still submitted (inferred).
- `:170-175`: the custom path input has no label.

### EvalResultPage (`/eval/:runId/result`)

- `:25-31`: a 404 shows "has not finished yet" forever, so a failed eval looks pending. With the eval worker raising, every result page shows this.
- No link to the run, its log or the model.
- `:82`: `duration_seconds.toFixed` would throw on null (inferred).

### PublishPage (`/publish`) and PublishDialog

- `PublishPage.tsx:186-189`: the default repo is `/<name>`, with an empty owner.
- `:104-128`: every profile is listed with all four tasks, whether or not it has data.
- `:43-45`: success shows run and job ids as plain text for 6 seconds, with no link.
- `:48-50`: Refresh replaces the page with "Loading…". `:72`, `:82`: hard-coded red and green.
- `PublishDialog.tsx:97-106`: `aria-modal` without focus trap, Escape or autofocus. `:142-149`: no owner/name pattern on the repo field. `:75-80`: model mode has no license field.

## Root-cause hypotheses

1. **(Most likely)** Pages were built per milestone against specs that were
   later superseded, with no cross-page design pass.

## Defects to fix

1. Run the UI consult with the `design-a-user-flow` skill over the train and check workflows.
2. Fix the cross-cutting rules once: confirmation for destructive actions,
   labelled inputs, empty and error states, and readable results.

## Next steps

1. Give this record and the [workflow review](2026-12-09-workflow-review.md) to the UI consult.

## What is NOT broken (to scope the fix)

- No `TODO` or `FIXME` comments exist in `frontend/src`.
- Model delete does confirm (`ModelsPage.tsx:48`).

## Work graph

```yaml
- id: trainer:req-ui-page-review
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-train-walkthrough]
```

## Resolution

_Open._
