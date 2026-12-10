---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I2
---

# Sprawl still warns on the 11 frontend edges the owner accepted

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I2
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Investigation
- **Request state:** Proposed
- **Workflow:** repo-health
- **Severity:** Low — warnings in observe mode, but they hide real new edges
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** reading the trainer's Sprawl report, or changing `agent-practice-sprawl.toml` or `.agent-practice-sprawl/baseline.json`.
- **Search terms:** boundary-edges, baseline none, accept exceptions, frontend edges, agent-practice-sprawl, observe mode
- **Relates to:** [module-boundary plan](../plans/2026-12-02-module-boundary-redesign.md), [owner decisions](2026-12-09-owner-decisions.md)

## Summary

Commit `671222c` accepted the 11 public-entry exceptions into the baseline.
`just agent-practice-sprawl --format json` on 2026-12-09 still reports 11
`boundary-edges` warnings, one per accepted module pair, each with detail
"(baseline none)". The module-boundary plan's test evidence says that after
step 8 there should be no `edges` fails. Warnings are not fails, so the plan
may be met; but a report that always lists the same 11 edges will hide a new one.

## Impact

- Every Sprawl report for the trainer opens with 11 warnings nobody needs to act on.

## Environment / versions

```text
agent-practice-sprawl.toml:263-313   11 [[exception]] entries
.agent-practice-sprawl/baseline.json changed in 671222c
command: just agent-practice-sprawl --format json (check --no-update)
```

## Evidence

1. Findings include `frontend.pages->frontend.api` "9 (baseline none)",
   `frontend.pages->frontend.components` "7 (baseline none)" and nine more pairs.
2. `measurement.extra.exceptions` lists the same 11 edges, so the exceptions are loaded.

## Root-cause hypotheses

1. **(Most likely)** Accepting exceptions records the edges, but the baseline
   has no `boundary-edges` counts, which are recorded by a baseline update.
2. The `boundary-edges` count measures import lines per pair, which an
   exception for an entry file does not cover.

## Defects to fix

1. Find which baseline field holds `boundary-edges` counts and whether an owner-approved update would set it.

## Next steps

1. Read the `agent-practice-sprawl` docs for `boundary-edges`. Do not update the
   baseline without the owner, since that records the counts as accepted.

## What is NOT broken (to scope the fix)

- The 11 edges match the owner-approved picture in `rs-trainer.md`.

## Work graph

```yaml
- id: trainer:bug-sprawl-accepted-edges-warn
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [intake:obs-pdomain-toolkit-goal]
```

## Resolution

_Open._
