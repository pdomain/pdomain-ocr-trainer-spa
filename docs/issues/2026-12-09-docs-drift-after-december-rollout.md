---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I1
---

# Roadmap, context and plan docs still describe the state before 2026-12-09

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I1
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Bug
- **Request state:** Proposed
- **Workflow:** repo-health
- **Severity:** Medium — agents will re-ask decisions the owner already made
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** updating `docs/roadmap.md`, `docs/context/`, the module-boundary plan, or the architecture pages.
- **Search terms:** stale docs, roadmap drift, intent map, owner charters applied, pdomain-ocr-training 0.4.2, useNotificationStream path, module-boundary plan status
- **Relates to:** [roadmap](../roadmap.md), [intent map](../context/intent-map.md), [current state](../context/current-state.md), [owner decisions](2026-12-09-owner-decisions.md)

## Summary

Commit `671222c` applied the owner's three Sprawl decisions on 2026-12-09, but
the roadmap and intent map still say they "wait on the owner" and that
"Agents must not write these approvals". Several docs name the locked
`pdomain-ocr-training` as 0.3.0; the lock now resolves 0.4.2. Paths moved in
the module-boundary refactor are still cited at their old place. This run may
write only under `docs/issues/`, so it records the drift and does not fix it.

## Impact

- An agent that reads the roadmap first will ask the owner again for decisions already applied.
- Version and path claims fail when an agent checks them.

## Environment / versions

```text
master 6c2d012; uv.lock:1924-1925 pdomain-ocr-training 0.4.2
```

## Evidence

Each statement was read on 2026-12-09.

| Doc | Stale statement | Current fact |
| --- | --- | --- |
| `docs/roadmap.md`, "Frontend module charters wait on the owner" | Three decisions remain, and only the owner makes them | Applied in `671222c` on 2026-12-09 |
| `docs/context/intent-map.md`, "Needs owner decision" | Frontend module charters wait on the owner | Same |
| `docs/plans/2026-12-02-module-boundary-redesign.md` | `Status: proposed` | Code on master; steps 2 and 8 applied in `671222c` |
| `docs/roadmap.md`, `docs/architecture/runs-and-evaluation.md`, `docs/architecture/trainer-workflows.md`, `docs/issues/2026-07-21-gh-015-m13-glyph-eval-slicing.md` | The lock resolves `pdomain-ocr-training` 0.3.0 | 0.4.2 |
| `docs/issues/2026-07-21-gh-025-unify-jobs-surfaces.md`, `docs/architecture/shell-and-jobs.md` | `frontend/src/hooks/useNotificationStream.ts` | `frontend/src/lib/useNotificationStream.ts` after commit `6122cfd` merged hooks into lib |
| `docs/roadmap.md`, "Work that belongs in other repositories" | `pdomain-ocr-training` 0.2.1 has the glyph fields | True, and 0.4.2 also has them |
| `src/pdomain_ocr_trainer_spa/worker/evaluate.py:31` comment | `GlyphAnnotations` lives in `pdomain-book-tools` | It lives in `pdomain-book-contracts` (roadmap) |
| `docs/plans/2026-06-10-m12-typeface-classifier.md` | `<profile>/typeface/` | `typeface-classification/` (already noted in the roadmap) |
| `OWNER-DIGEST.md` in `pdomain/docs/coordination/2026-12-05-resume/` | Trainer awaits approval; links the close-up handoff in `.worktrees/module-boundaries` | Approved; that worktree no longer exists |

## Root-cause hypotheses

1. **(Most likely)** The 2026-12-09 approval commit changed only Sprawl
   files, and no doc pass followed it.

## Defects to fix

1. Update the roadmap and intent map to record the applied decisions, and retire the plan.
2. Correct the version and path statements in the table.

## Next steps

1. A docs unit, outside this issue-log run, applies the table.
   The M13 and jobs-surface issue files in this folder were corrected in this run.

## What is NOT broken (to scope the fix)

- The architecture pages' behavior claims checked by this run: eval raise,
  publish raise, dock mapping, banner links and unread flags.

## Work graph

```yaml
- id: trainer:bug-docs-drift
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [intake:obs-pdomain-toolkit-goal]
```

## Resolution

_Open._
