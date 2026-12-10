---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I2
---

# Dataset board loses staged moves without warning, and its single-key shortcuts act without confirmation

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I2
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Bug
- **Request state:** Proposed
- **Workflow:** train
- **Severity:** Medium — curation work disappears on a stray key or click
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** changing `DatasetsPage`, `datasetsStore`, or `KanbanBoard`.
- **Search terms:** kanban, staged moves, discard, rescan, apply hotkey, beforeunload, drag and drop, aria-keyshortcuts
- **Relates to:** [UI page review](2026-12-09-ui-page-review.md), [profiles, datasets, and models](../architecture/profiles-datasets-and-models.md)

## Summary

The dataset board stages moves in the browser until Apply. Three bare keys
act at once with no confirmation: `d` discards staged moves, `r` rescans and
also drops them, and `a` applies. Leaving the page drops staged moves with no
warning. A mouse user has no drag and no on-screen move buttons, so moving a
crop needs the `t`, `v` and `u` keys.

## Impact

- An hour of split curation can vanish from one key press or one rail click.
- The board is hard to use without learning its keys. The keys do not appear
  in the `?` help.

## Environment / versions

```text
frontend/src/pages/DatasetsPage.tsx   key listener; guard at :132-133 skips only INPUT and TEXTAREA
frontend/src/stores/datasetsStore.ts:77,93,148
frontend/src/components/kanban/KanbanBoard.tsx:175,208
```

## Evidence

From the 2026-12-09 Explore review of the source:

1. The page's key listener handles `r`, `a`, `d`, `t`, `v`, `u` and Escape.
   Its guard skips only `INPUT` and `TEXTAREA` targets (`DatasetsPage.tsx:132-133`).
2. `datasetsStore.ts:77` resets staged moves on load and `:93` on rescan.
   No `beforeunload` handler or router blocker exists.
3. `datasetsStore.ts:148` rethrows from `apply()`, and callers use `void apply()`,
   so a failed apply is an unhandled rejection.
4. `KanbanBoard.tsx:175` advertises `aria-keyshortcuts="j k h l"`, which are
   not handled. `:208` uses `all: unset`, which removes the focus outline.
5. `useTrainerShortcuts.ts` registers only `?`, so the board keys are absent from help.

## Root-cause hypotheses

1. **(Most likely)** The board was built keyboard-first for speed, without
   the guards a mouse user or a mistaken key needs.

## Defects to fix

1. Confirm or undo discard and rescan when moves are staged.
2. Warn before leaving with staged moves.
3. Add pointer drag or visible move buttons.
4. Surface failed apply in the page and list the board keys in help.
5. Fix the false `aria-keyshortcuts` and restore a focus outline.

## Next steps

1. Fold the interaction design into the UI consult (`pdomain:ac-ui-consult`).

## What is NOT broken (to scope the fix)

- Server-side apply for detection and recognition.

## Work graph

```yaml
- id: trainer:bug-kanban-staged-moves
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-train-walkthrough]
```

## Resolution

_Open._
