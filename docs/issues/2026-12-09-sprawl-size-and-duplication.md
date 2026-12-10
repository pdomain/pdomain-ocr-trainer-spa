---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I1
---

# Sprawl findings: domain and test modules over size, copied request helpers, and script gaps

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I1
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Feature request
- **Request state:** Proposed
- **Workflow:** repo-health
- **Severity:** Low — observe mode, but two modules are near their budget
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** splitting `domain/`, the frontend `api/` helpers, or the large test modules, or working the trainer's Sprawl report.
- **Search terms:** large-module, module-budget, clones, request helper, domain 2112 lines, tests.frontend, do-release.sh shellcheck source, graph-coverage
- **Relates to:** [Sprawl accepted edges](2026-12-09-sprawl-accepted-edges-still-warn.md), [raw errors](2026-12-09-raw-and-swallowed-errors.md), [test gaps](2026-12-09-test-gaps.md)

## Summary

`just agent-practice-sprawl --format json` on 2026-12-09 reported 18
warnings and no fails. Apart from the 11 accepted edges, seven need work.
The largest are `pdomain_ocr_trainer_spa.domain` at 2112 lines, over the
2000-line warning, and five copies of the frontend `request()` helper.

## Impact

- New work in `domain/` or `frontend/src/api/` will cross the budget soon.
- Five request helpers must each be fixed for the raw-error bug.

## Environment / versions

```text
agent-practice-sprawl.toml, observe mode; baseline .agent-practice-sprawl/baseline.json
```

## Evidence

Findings, each a warning:

| Kind | Identity | Detail |
| --- | --- | --- |
| large-module | `pdomain_ocr_trainer_spa.domain` | 2112 source lines (warn above 2000) |
| large-module | `tests` | 2297 test lines |
| large-module | `tests.frontend` | 3086 test lines |
| module-budget | `frontend.api` | 903 lines of budget 973 |
| module-budget | `tests` | 2297 lines of budget 2405 |
| boundary | `scripts/do-release.sh:6` | unresolved source of `release-common.sh`; add a `# shellcheck source=` directive |
| graph-coverage | `python` | 1 Python file not in any package |

Measurements worth acting on:

- Clones: `frontend/src/api/eval.ts` shares 24–25 lines with each of
  `models.ts`, `profiles.ts` and `runs.ts`; `EvalFormPage.tsx` and
  `NewRunPage.tsx` share 15; `scripts/local-run.sh` and
  `local-upgrade-deps.sh` share 19.
- File complexity: `DatasetsPage.tsx`, `domain/datasets.py`, `domain/models.py`,
  `domain/profiles.py`, `domain/runs.py`.
- Swallowed exceptions: `huggingface.py::preview`, `ui_prefs.py::_load`,
  `bootstrap.py::_warmup_device_info`, `bootstrap.py::build_app`, and
  `run_worker` in both `worker/evaluate.py` and `worker/train.py`.
- Hand-written JSON reading and writing in 14 places across `domain/` and `api/ui_prefs.py`.

## Root-cause hypotheses

1. **(Most likely)** Growth since the July milestones without a module split in `domain/`.

## Defects to fix

1. Split `domain/` by area, starting with `datasets.py`.
2. One frontend request helper.
3. Add the shellcheck source directive and place the stray Python file in a package.

## Next steps

1. Plan the `domain/` split with the `design-module-boundaries` skill, since it changes charters the owner approved.

## What is NOT broken (to scope the fix)

- No fails; Sprawl is in observe mode.

## Work graph

```yaml
- id: trainer:req-sprawl-size-duplication
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [intake:obs-pdomain-toolkit-goal]
```

## Resolution

_Open._
