---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I2
---

# The trainer has no unmerged branches; three merged ones can go after this run

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I2
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Investigation
- **Request state:** Proposed
- **Workflow:** repo-health
- **Severity:** Low — nothing would be lost
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** answering `intake:q-pdomain-unmerged-branches` for the trainer, or cleaning its worktrees.
- **Search terms:** unmerged branches, git-cleanup, worktrees, dispatch branches, reap, module-boundaries worktree
- **Relates to:** [docs drift](2026-12-09-docs-drift-after-december-rollout.md)

## Summary

`git_cleanup.py --base master status` on 2026-12-09 found five branches, all
merged into master. No commit would be lost by deleting any of them. The
trainer contributes zero branches to the 58 in `intake:q-pdomain-unmerged-branches`.
The `.worktrees/` folder holds no unregistered folders.

## Impact

- None for data. Three merged worktrees use disk until reaped.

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

## Root-cause hypotheses

1. The 2026-12-07 cleanup and this run's merges already integrated all trainer work.

## Defects to fix

1. None. Reap the two dispatch worktrees once this run no longer needs them.

## Next steps

1. Owner or agent-ops runs `git_cleanup.py reap` after the run closes. This run did not reap.

## What is NOT broken (to scope the fix)

- Master has every branch's work.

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
