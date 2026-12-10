---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I2
---

# Jobs dock rows open the wrong page and show wrong progress

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I2
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Bug
- **Request state:** Proposed
- **Workflow:** train
- **Severity:** Medium — the main progress surface misleads during every run
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`; `@pdomain/pdomain-ui` ^0.13.0
- **Read when:** changing `useTrainerJobs`, `makeJobsProps`, or the dock's `onJobOpen`.
- **Search terms:** jobs dock, JobRow, pct, progress, run_id, job id, cancelled, pausable, onJobOpen
- **Relates to:** [roadmap](../roadmap.md), [shell, jobs, and the client contract](../architecture/shell-and-jobs.md), [Jobs surfaces](2026-07-21-gh-025-unify-jobs-surfaces.md)

## Summary

The dock row mapping in `frontend/src/shell/useTrainerJobs.ts` has four
defects. Clicking a row opens `/runs/<job id>`, which is not a run. Progress
0.42 shows as 0.42%. A cancelled job shows as failed. Pause and Resume show
on every row, but nothing handles them. The roadmap lists these under "Dock
rows open the job id, not `run_id`"; they had no issue file.

## Impact

- During a training run, the dock shows almost no progress and its row opens a
  missing run page. The person must go to `/runs` by hand.
- Cancelled work looks like a crash.

## Environment / versions

```text
code: frontend/src/shell/useTrainerJobs.ts:39,66-76
      frontend/src/App.tsx:95  makeJobsProps(dock, (id) => navigate(`/runs/${id}`))
api:  GET /api/jobs (each row has id, run_id, progress 0-1)
```

## Evidence

Read from source on 2026-12-09.

1. `useTrainerJobs.ts:66` and `:73` set `id: j.id`; `App.tsx:95` navigates to `/runs/${id}`.
2. `useTrainerJobs.ts:69` and `:76` set `pct: j.progress`, and line 21
   documents `progress` as 0.0–1.0. pdomain-ui `JobRow` reads `pct` as 0–100,
   per [shell and jobs](../architecture/shell-and-jobs.md).
3. `useTrainerJobs.ts:39`: "cancelled has no pdomain-ui JobStatus equivalent — map to failed".
4. `pausable` is not set and `makeJobsProps` passes no pause handler.

## Root-cause hypotheses

1. **(Most likely)** The adapter was written against an earlier JobRow shape
   and not rechecked when pdomain-ui fixed `pct` as a percentage.

## Defects to fix

1. Open `/runs/<run_id>`, and fall back to nothing when `run_id` is null.
2. Scale progress to 0–100.
3. Show cancelled as cancelled. This may need a pdomain-ui status value.
4. Set `pausable: false`.

## Next steps

1. Add failing tests in `useTrainerJobs.test.ts` for each of the four mappings.

## What is NOT broken (to scope the fix)

- `GET /api/jobs` returns correct `run_id` and `progress`.
- The run-detail SSE stream.

## Work graph

```yaml
- id: trainer:bug-jobs-dock-rows
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-train-walkthrough]
```

## Resolution

_Open._
