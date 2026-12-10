---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I2
---

# The trainer’s unmerged branches contain the active issue-log work

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I2
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Investigation
- **Request state:** Proposed
- **Workflow:** repo-health
- **Severity:** Low — unmerged commits belong to the active issue-log run
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** answering `intake:q-pdomain-unmerged-branches` for the trainer, or cleaning its worktrees.
- **Search terms:** unmerged branches, git-cleanup, worktrees, dispatch branches, reap, module-boundaries worktree
- **Relates to:** [docs drift](2026-12-09-docs-drift-after-december-rollout.md)

## Summary

At the start of grooming, four branches had commits outside master
`9601af2`. All four carry the same issue-log intake change or its merge
commits. The split-domain branch had no commits outside master. Keep the
unmerged branches until the integration decision and retain the historical
intake snapshot below.

### Intake snapshot

`git_cleanup.py --base master status` on 2026-12-09 recorded no pre-existing
unmerged trainer branches among the 58 in `intake:q-pdomain-unmerged-branches`.
Its own intake branch still had a pending commit, as shown in the table.
At that snapshot, `.worktrees/` held no unregistered folders.

## Impact

- Keep the issue-log changes available for integration. The three clean,
  merged worktrees in the groom snapshot still use disk.

## Environment / versions

```text
command: python3 .../git-cleanup/scripts/git_cleanup.py --base master status (read-only)
base: master @ 6c2d012
```

## Evidence

| Branch | Tip | Commits not on master | Worktree | Recommendation |
| --- | --- | --- | --- | --- |
| `dispatch/d-20261210-0140-d0c7` | `4eaf52d` | 0 | `.worktrees/dispatch-d-20261210-0140-d0c7`, clean | Drop after this run ends |
| `dispatch/d-20261210-0201-b54d` | `6c2d012` | 0 | `.worktrees/dispatch-d-20261210-0201-b54d`, clean | Drop after this run ends |
| `run/r-20261209-2101-e3b6/integration` | `6c2d012` | 0 | none | Keep until the run's merge; agent-ops owns it |
| `run/r-20261209-2101-e3b6/issue-log` | this run's branch | this record's commit | this worktree | Keep; agent-ops merges it |
| `master` | `6c2d012` | base | primary checkout | Keep |

`OWNER-DIGEST.md` links a trainer close-up handoff in
`.worktrees/module-boundaries/`. That worktree no longer exists, and its
branch is not listed, so it was merged and reaped. The handoff
`docs/handoff/2026-12-06-124755-trainer-close-up.md` reached master and was
retired with three other handoffs in commit `67c0fb2`.

### Groom snapshot before this commit

| Unmerged branch | Commits outside master | Equivalent work | Recommendation |
| --- | --- | --- | --- |
| `run/r-20261209-2101-e3b6/issue-log` | `d339120` | Already in the current run integration via `713a1fa` and `9ed49ee` | Keep until the integration decision. No separate merge needed. |
| `run/r-20261209-2222-ca2c/issue-log-land` | `713a1fa`, `d339120` | Already in the current run integration via `9ed49ee` | Keep until the integration decision. No separate merge needed. |
| `run/r-20261209-2222-ca2c/integration` | `9ed49ee`, `713a1fa`, `d339120` | Holds the landed intake for the active run | Keep for the run’s integration decision. |
| `run/r-20261209-2222-ca2c/groom` | `9ed49ee`, `713a1fa`, `d339120` before grooming | Started at the integration tip. This report is part of the grooming change. | Keep for the unit check and run integration. |

The read-only cleanup status also found three merged, clean worktrees:
`dispatch/d-20261210-0414-d456`, `run/r-20261209-2101-e3b6/integration` and
`run/r-20261209-2222-ca2c/split-domain`. Recheck their use after the run
before considering cleanup.

## Root-cause hypotheses

1. The earlier cleanup integrated the pre-run trainer work. This run has local intake and grooming commits still moving through integration.

## Defects to fix

1. Report the current branch recommendations to `intake:q-pdomain-unmerged-branches`.

## Next steps

1. Keep the listed run branches for integration. Recheck ancestry and worktree use after the run.

## What is NOT broken (to scope the fix)

- At the groom snapshot, the remaining non-run branches were already merged.

## Work graph

```yaml
- id: trainer:req-unmerged-branches
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [intake:obs-pdomain-toolkit-goal]
```

## Resolution

_Open._
