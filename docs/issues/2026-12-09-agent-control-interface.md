---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I1
---

# An agent has no supported way to drive the trainer

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I1
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Feature request
- **Request state:** Proposed
- **Workflow:** agent-interface
- **Severity:** High — the owner's goal needs every workflow drivable by an agent
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`; `pdomain-ops` 0.12.6 locked
- **Read when:** adding `pdomain-ocr-trainer-control`, `/api/automation` routes, `If-Match` revisions, request IDs, or `docs/usage/agent-control.md`.
- **Search terms:** agent control, control CLI, pdomain-ocr-trainer-control, automation router, viewer, If-Match, stale_revision, request ID, agent guide, driver contract
- **Relates to:** [workflow review](2026-12-09-workflow-review.md), [openapi export](2026-12-09-openapi-export-missing-module.md)

## Summary

The owner wants every workflow "with APIs to support LLM-driven/assisted work
as well". The approved agent-control design of 2026-12-02 names the trainer
second, after prep, and fixes its script name as `pdomain-ocr-trainer-control`.
The trainer has none of it. Its only console script is the launcher
`pdomain-ocr-trainer-ui`. It has no `/api/automation` routes, no event journal,
no revisions or `If-Match` on edits, no replay-safe write IDs, and no agent guide. An
agent can call the HTTP API directly, but nothing documents a task-level
sequence, protects a person's concurrent edit, or makes a retried write safe.

## Impact

- An agent cannot train or check a model through a supported interface. See
  the [workflow review](2026-12-09-workflow-review.md).
- A person's open tab cannot follow what an agent does.
- A retried `POST /api/runs` after a lost reply can start a second run attempt.
  The server answers the second with 409 `run.already_running` only while the first is active.

## Environment / versions

```text
pyproject.toml:35-36          only pdomain-ocr-trainer-ui
src/pdomain_ocr_trainer_spa/api/ no automation module or If-Match revision guard
docs/usage/                   empty
design: pdomain-prep-for-pgdp branch feat/agent-control,
        docs/specs/2026-12-02-agent-control-design.md (not on prep master)
shared code: pdomain-ops branch feat/agent-control (20c3ed5) has pdomain_ops/automation/ and pdomain_ops/control/;
             pdomain-ops master has neither; the trainer locks pdomain-ops 0.12.6
reference: pdomain-ocr-labeler-spa api/automation.py, core/automation/, pdomain-ocr-labeler-control
```

## Evidence

Read on 2026-12-09.

1. `pyproject.toml:35-36` lists one script.
2. `grep -rn -i 'automation\|if-match\|idempot' src frontend/src` finds no control code.
3. The design's trainer section: "Operations cover profiles, dataset scan,
   toggles and apply, training defaults, models, eval runs and publishing. Its
   SSE today covers jobs only, so its writes must start publishing events.
   Profile and training-default edits need `--expect`."
4. `git ls-tree` on pdomain-ops shows `pdomain_ops/automation/` and
   `pdomain_ops/control/` on `feat/agent-control` only. The Ops release is an
   owner gate in `OWNER-DIGEST.md`.
5. `bootstrap.py:169` installs `RequestIdMiddleware`, which echoes
   `X-Request-ID`. That header correlates requests and responses. The
   approved design also requires write outcome lookup and replay handling.
6. `specs/13-driver-contract.md` and `tests/e2e/test_driver_contract.py`
   define a Playwright-style driver contract. The design retires the labeler's
   equivalent; it does not say what happens to the trainer's.

## Root-cause hypotheses

1. **(Most likely)** Planned work: the design sequences the trainer after
   prep, and prep's phase 1 and the shared releases are not done.

## Defects to fix

These are the trainer's steps from the design, each tracked as a task below.

1. Mount `automation_router` and publish an event after each committed write.
2. Add revisions with `If-Match` to profile and training-default edits, and
   request IDs to run, eval, profile-create and publish writes.
3. Declare the operation table, ship `pdomain-ocr-trainer-control`, and write
   `docs/usage/agent-control.md` with a test that compares it with `ops`.
4. Add a viewer adapter so a tab follows `view` commands.

## Next steps

1. Wait for the pdomain-ops and pdomain-ui minor releases that carry the shared modules.
2. Raise the trainer's `pdomain-ops` and `@pdomain/pdomain-ui` constraints, as prep's first task does.
3. Prove it with the design's acceptance shape: an agent trains on a fake
   runner through the CLI while a tab follows.

## What is NOT broken (to scope the fix)

- The existing JSON API, which the CLI will call.
- The jobs SSE stream, which stays for run progress.

## Work graph

```yaml
- id: trainer:req-agent-control
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-agent-walkthrough]
- id: trainer:task-pin-ops-automation
  kind: task
  state: open
  check: The trainer resolves an approved released pdomain-ops package exposing the shared automation and control modules.
  links:
    part_of: trainer:req-agent-control
- id: trainer:task-pin-ui-automation
  kind: task
  state: open
  check: The trainer resolves an approved released pdomain-ui package exporting the shared viewer client.
  links:
    part_of: trainer:req-agent-control
- id: trainer:task-automation-router
  kind: task
  state: open
  check: GET /api/automation/state answers, and a profile edit publishes an event a tab receives over /api/automation/events.
  links:
    part_of: trainer:req-agent-control
    blocked_by:
      - target: trainer:task-pin-ops-automation
        release_check: The pinned pdomain-ops package exports automation_router and the event journal.
- id: trainer:task-write-guards
  kind: task
  state: open
  check: A stale If-Match on a profile or training-default edit returns 409 stale_revision and changes nothing; a repeated POST /api/runs with the same request ID returns the first result.
  links:
    part_of: trainer:req-agent-control
    blocked_by:
      - target: trainer:task-pin-ops-automation
        release_check: The pinned pdomain-ops package provides the shared revision and request-ID guard shapes.
- id: trainer:task-control-cli
  kind: task
  state: open
  check: pdomain-ocr-trainer-control ops lists every operation, and a test fails when docs/usage/agent-control.md and ops disagree.
  links:
    part_of: trainer:req-agent-control
    blocked_by:
      - target: trainer:task-automation-router
        release_check: The automation router is mounted and the state operation can read it.
- id: trainer:task-automation-viewer
  kind: task
  state: open
  check: A view command moves the open trainer tab and the tab acknowledges that exact command.
  links:
    part_of: trainer:req-agent-control
    blocked_by:
      - target: trainer:task-automation-router
        release_check: The trainer serves viewer registration, events and acknowledgements on the mounted router.
      - target: trainer:task-pin-ui-automation
        release_check: The trainer resolves the shared viewer client from pdomain-ui.
- id: trainer:task-prove-agent-control
  kind: task
  state: open
  check: An agent trains on a fake runner through the documented trainer CLI while a tab follows.
  links:
    part_of: trainer:req-agent-control
    blocked_by:
      - target: trainer:task-control-cli
        release_check: The installed CLI can drive the documented trainer run operations.
      - target: trainer:task-write-guards
        release_check: Stale writes are rejected and retried run submissions return the first outcome.
      - target: trainer:task-automation-viewer
        release_check: A trainer tab acknowledges a CLI view command.
- id: trainer:q-driver-contract-future
  kind: question
  question:
    prompt: When the trainer control CLI lands, does specs/13-driver-contract.md and its test retire, as the labeler's driver contract does?
    route: assume_pending_override
    status: open
    affects: [trainer:req-agent-control]
    assumption: Yes. The control CLI's guide test replaces the driver-contract test, matching the design's treatment of the labeler.
    escalate_when: The owner wants the Playwright test ids kept for end-to-end tests, or another consumer of specs/13 appears.
  links:
    originates_from: [trainer:obs-agent-walkthrough]
```

## Resolution

_Open._
