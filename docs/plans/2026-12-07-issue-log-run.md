---
kind: plan
status: active
date: 2026-12-07
last_verified: 2026-12-07
---
# Issue-log run: pdomain-ocr-trainer-spa (pilot)

Repo: `/mnt/work/projects/pdomain/pdomain-ocr-trainer-spa`, base `master`.
Owner decisions file: `/mnt/work/projects/pdomain/docs/coordination/2026-12-05-resume/decisions/rs-trainer.md`.
Worker brief: `/mnt/work/projects/pdomain/docs/coordination/2026-12-07-issue-log/BRIEF.md`.

Workflows this repo serves: train, check, agent-interface. The trainer UI is in scope for the UI consult, so record UI problems page by page.

## Run policy

- backlog_paths: docs/issues
- allow_proposed_research: yes
- allow_proposed_up_to_rev: none
- max_workers: 1
- hard_stops: push, release, publish, merge to master, GPU or training jobs, product code edits

## Units

| id | title | modules | depends_on | skeleton | check |
| --- | --- | --- | --- | --- | --- |
| issue-log | Build the trainer issue log per /mnt/work/projects/pdomain/pdomain-ocr-trainer-spa/docs/plans/2026-12-07-issue-log-run.md and /mnt/work/projects/pdomain/docs/coordination/2026-12-07-issue-log/BRIEF.md | unassigned | - | yes | `just docs` |
| groom | Groom the trainer issue log (dedupe, links, work graph) per groom-backlog, /mnt/work/projects/pdomain/pdomain-ocr-trainer-spa/docs/plans/2026-12-07-issue-log-run.md and /mnt/work/projects/pdomain/docs/coordination/2026-12-07-issue-log/BRIEF.md | unassigned | issue-log | no | `just docs` |

## Unit run settings

| id | tier | mode | irreversibility |
| --- | --- | --- | --- |
| issue-log | T2-light | intake | 1 |
| groom | T2-light | intake | 1 |

## Complexity budget

| Item | Budget | Planned | Over by | Reason |
|---|---|---|---|---|
| New modules or packages | 0 | 0 | 0 | |
| New external services or daemons | 0 | 0 | 0 | |
| New protocols or wire formats | 0 | 0 | 0 | |
| New abstraction layers or wrappers around a framework | 0 | 0 | 0 | |
| New lines, estimated | 0 | 0 | 0 | |

The run writes issue reports under `docs/issues` only. It changes no product code.

## Library search

not needed: the run writes and grooms issue reports and adds no code
