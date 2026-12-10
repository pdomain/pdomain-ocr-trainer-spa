---
kind: handoff
status: "active"
created: "2026-12-06T01:49:50Z"
created_at: "2026-12-06T01:49:50Z"
owner: CT
branch: refactor/module-boundaries
scope: trainer-owner-decisions
worktree: /mnt/work/projects/pdomain/pdomain-ocr-trainer-spa/.worktrees/module-boundaries
base_commit: e8cc5f30dceb0cf1d731967424ab46f3facbcd5f
supersedes: ""
handoff_reason: user_requested
host: codex
---

# Trainer owner decisions

## Goal

Give the owner the charter and exception decisions for the merged trainer redesign.

## Done

Verified master at 370e693. The older branch tip added only the December 3 handoff. Drafted three decisions with editable PlantUML diagrams and SVG previews.

## Not yet done

The owner must decide on the frontend charter keys, the eleven public-entry exceptions and the ten empty ownership statements.

## Failed approaches

None.

## Key decisions

The proposals describe the current code. The owner controls changes to the charters and exception baseline.

## Current state

The decision packet and status are in the workspace coordination directory for the December 5 resume. Application code is at the merged redesign. Agent control is a later phase.

## Pointers

- `docs/plans/2026-12-02-module-boundary-redesign.md`
- `agent-practice-sprawl.toml`

Decision packet: /mnt/work/projects/pdomain/docs/coordination/2026-12-05-resume/decisions/rs-trainer.md

## Resume steps

Read the owner's choices in the coordination record. After authorized charter and baseline changes, check available memory, then run the full repository gate.

## Setup & warnings

The full gate requires at least 12 GB available. The previous gate at 370e693 reported 324 pytest and 143 Vitest tests passing.

Owner pause. The first gate stopped at mktemp after lint and type checks passed. The queued retry was canceled. Wait for explicit owner resume. Then confirm gate clearance and retry just ci in the module-boundaries worktree with workspace TMPDIR under the shared flock after free -g shows at least 12 GB available. Finalize the handoff.
