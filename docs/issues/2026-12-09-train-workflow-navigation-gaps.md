---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I1
---

# The UI has no link to start a run, open the typeface board, or open an eval result

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I1
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Bug
- **Request state:** Proposed
- **Workflow:** train
- **Severity:** High — a person must type URLs to finish the train and check workflows
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** changing the rail, `ProfileDetailPage`, `RunListPage`, `EvalFormPage`, or planning the UI consult.
- **Search terms:** navigation, /runs/new, New run button, typeface board link, eval result link, TrainerRail, Datasets rail entry, later milestone
- **Relates to:** [workflow review](2026-12-09-workflow-review.md), [UI page review](2026-12-09-ui-page-review.md)

## Summary

Several pages of the train and check workflows are reachable only by typing
a URL. No page links to `/runs/new`. No page links to the typeface board. No
page links to `/eval/:runId/result` after an eval is submitted. The rail's
"Datasets" entry opens `/profiles`. The profile page still says runs and
models "land in a later milestone", although both pages exist.

## Impact

- A new person cannot find how to start training. Typing `/runs/new` is the only way.
- Typeface curation is hidden.
- After submitting an eval, the person lands on `/runs/:id` and has no link to the result.

## Environment / versions

```text
frontend/src/App.tsx:79                route /runs/new, linked from nowhere
frontend/src/shell/TrainerRail.tsx:5   "Datasets" -> /profiles
frontend/src/pages/ProfileDetailPage.tsx:134-139, 144, 149
frontend/src/pages/EvalFormPage.tsx:66 navigate(`/runs/${resp.run_id}`)
```

## Evidence

Read from source on 2026-12-09 by an Explore review and spot-checked by grep.

1. `grep -rn '/runs/new' frontend/src --include=*.tsx` finds only the route
   in `App.tsx:79` and a comment in `NewRunPage.tsx:1`.
2. `TrainerRail.tsx:4-5` gives "Profiles" and "Datasets" the same target, `/profiles`.
3. `ProfileDetailPage.tsx:144` reads "Training runs land in a later milestone."
   and `:149` reads "The model registry lands in a later milestone."
4. `ProfileDetailPage.tsx:134-139` links its Datasets tab to the recognition
   board only. Nothing links to `/profiles/:name/datasets/typeface-classification`
   or to the detection board.
5. `EvalFormPage.tsx:66` sends the person to `/runs/:id`. The only link to an
   eval result is "Best Eval" on the model page (`ModelDetailPage.tsx:186`).

## Root-cause hypotheses

1. **(Most likely)** Pages shipped milestone by milestone, and the links
   between them were never added once all pages existed.

## Defects to fix

1. A "New run" action on `/runs`, on the profile page and on each dataset board.
2. Links to every task's board, including typeface, from the profile page.
3. A result link on eval runs, on run detail and after submit.
4. Replace the "later milestone" placeholders with links.
5. Give the rail's Datasets entry a real target, or remove it.

## Next steps

1. Settle the navigation in the UI consult (`pdomain:ac-ui-consult`), then fix the links.

## What is NOT broken (to scope the fix)

- The pages themselves load at their URLs.
- Run detail's "Open Model" and "Open Eval" links (`RunDetailPage.tsx:20-39`).

## Work graph

```yaml
- id: trainer:bug-train-navigation-gaps
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-train-walkthrough, trainer:obs-check-walkthrough]
```

## Resolution

_Open._
