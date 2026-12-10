---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I2
---

# Run detail cannot explain a failed run

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I2
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Bug
- **Request state:** Proposed
- **Workflow:** train
- **Severity:** Medium — a failed run gives the person nothing to act on
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** changing `RunDetailPage`, `LogViewer` use, or run progress replay.
- **Search terms:** run detail, stderr, LogViewer, exit code, failure reason, val_cer label, log replay, cancel
- **Relates to:** [UI page review](2026-12-09-ui-page-review.md), [runs and evaluation](../architecture/runs-and-evaluation.md)

## Summary

`RunDetailPage` passes `stderr={[]}` to `LogViewer`, so the stderr tab is
always empty. It replays only metrics and progress, so a reloaded or finished
run shows an empty log. It does not show the exit code, the failure reason,
the profile or the task. The loss chart is labelled `val_cer` even for
detection. A failed Cancel replaces the whole page with an error string.

## Impact

- When training fails, which every eval run does today, the person cannot see why.
- An agent has the same gap: the run record is the only source, and no page or route shows stderr.

## Environment / versions

```text
frontend/src/pages/RunDetailPage.tsx:33-52 (replay), :100-117 (cancel), :179 (chart label), :182 (stderr={[]})
```

## Evidence

1. `RunDetailPage.tsx:182`: `<LogViewer stdout={stdout} stderr={[]} />`, read on 2026-12-09.
2. The other points come from the 2026-12-09 Explore review.
   `domain/runs.py:404` writes a synthetic `stderr.log` line for a lost
   worker, so stderr exists on disk.

## Root-cause hypotheses

1. **(Most likely)** The page was built for the happy path while the stderr
   route was left for later. Inference: no run route serves `stderr.log` today.

## Defects to fix

1. Serve and show stderr and the exit code for a finished run.
2. Replay the stored log for a finished run.
3. Label the chart by the metric the task reports.
4. Keep the page when Cancel fails, and show the error inline.

## Next steps

1. Confirm which run files exist on disk and add a read route for the log.

## What is NOT broken (to scope the fix)

- Live progress over SSE while a run is active.

## Work graph

```yaml
- id: trainer:bug-run-detail-failure-info
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-train-walkthrough, trainer:obs-check-walkthrough]
```

## Resolution

_Open._
