---
kind: handoff
status: "active"
created: "2026-12-03T13:10:10Z"
created_at: "2026-12-03T13:10:10Z"
owner: CT
branch: refactor/module-boundaries
scope: frontend-module-boundaries
worktree: /mnt/work/projects/pdomain/pdomain-ocr-trainer-spa/.worktrees/module-boundaries
base_commit: 370e6934cd8cec78fd9e819413b574e5c7b5e5be
supersedes: ""
handoff_reason: user_requested
host: claude-code
---

# Handoff: frontend module-boundary redesign

## Goal

Carry out the owner-approved plan
`docs/plans/2026-12-02-module-boundary-redesign.md`. Each frontend module gets one
public `index.ts`, and imports from another module go through it. This retires the
43 dated Sprawl exceptions from the directory split. No behavior changes.

## Done

All agent steps of the plan are committed on `refactor/module-boundaries` and not
pushed. Master `581ad26` is an ancestor, so the branch can fast-forward.

- `3040e04` adds `frontend/src/api/index.ts` and retires 12 exceptions.
- `6122cfd` moves `useNotificationStream` from `hooks/` into `lib/`, adds
  `lib/index.ts`, removes the `frontend.hooks` charter, sets the `frontend.lib`
  budget to 608, and retires 3 exceptions.
- `74c3223` adds `stores/index.ts` and retires 2.
- `dfe3a0a` adds `components/index.ts` and retires 9.
- `b746e85` adds `shell/index.ts` and `pages/index.ts` and retires the last 17.
- `370e693` appends the 11 module-level exceptions printed by
  `agent-practice-sprawl exceptions --propose`, which are not yet accepted. It
  also drops the dead `frontend/src/hooks/**` test glob.

Each task passed its own review. The final whole-branch review on Opus found no
critical or important issues. The report went to the coordinator
`collie-gch61a/wDY:p2#q2u1` on 2026-12-03.

## Not yet done

These two steps belong to the owner:

- Plan step 2: set `may_import` and `public` on each frontend charter, then run
  `agent-practice-sprawl rules generate`.
- Plan step 8: run `agent-practice-sprawl accept exceptions --reason '<reason>'`.
  This clears the 11 Sprawl fails that say "new [[exception]], not yet accepted".

Other open work:

- The coordinator has not yet done the local fast-forward merge into master.
- Optional cleanup: about 12 files import from `../api` on several lines, for
  example `frontend/src/pages/EvalFormPage.tsx`. Merging them is cosmetic and
  lint already passes.

## Failed approaches

None in this session. Twice, `just ci` exited 1 only because the Sprawl graph
source timed out under heavy machine load, with the load average between 60 and
110. Rerunning the Sprawl step passed each time, and then a full `just ci` passed.

## Key decisions

- `may_import`, `public` and the accept step are left to the owner, as the plan's
  Global Constraints say.
- Test `vi.mock` paths still point at the concrete files. Only import statements
  moved to the entry files.
- The agent set the `frontend.lib` budget from 480 to 608, using the number in
  plan step 4.
- The progress ledger stayed in the session scratchpad, not in the repo.

## Current state

- HEAD is `370e693`, and the working tree is clean before this handoff commit.
- At HEAD, `just ci` exits 0, with pytest 324 passed and vitest 143 passed in 34
  files.
- Sprawl runs in observe mode and reports 12 fails. Eleven are the unaccepted
  exceptions. The other is the existing "pytest has no timeout" hygiene item.
- No background jobs or subagents are running.

## Pointers

- `docs/plans/2026-12-02-module-boundary-redesign.md`
- `agent-practice-sprawl.toml`
- `frontend/src/api/index.ts`
- `frontend/src/lib/index.ts`
- `frontend/src/stores/index.ts`
- `frontend/src/components/index.ts`
- `frontend/src/shell/index.ts`
- `frontend/src/pages/index.ts`

## Resume steps

1. `cd /mnt/work/projects/pdomain/pdomain-ocr-trainer-spa/.worktrees/module-boundaries`
   and check that `git status --short` prints nothing.
2. Wait for the coordinator or the owner. Do not merge or push without their
   say-so.
3. When the owner has run steps 2 and 8, check that available memory in
   `free -g` is at least 12 GB. Then run `just ci` and expect exit 0, with
   pytest 324 and vitest 143.
4. If the owner asks, merge the duplicate `../api` imports in one commit, then
   run the gate again.

## Setup & warnings

- Before a full `just ci`, check that available memory in `free -g` is at least
  12 GB.
- Under high load, Sprawl's `--strict` can time out and make `just ci` exit 1. If
  so, rerun `just --quiet agent-practice-sprawl --strict` on its own.
- `frontend/tsconfig.tsbuildinfo` is tracked and was already stale before this
  work. Leave it alone.
- Commit locally only. Never push.
