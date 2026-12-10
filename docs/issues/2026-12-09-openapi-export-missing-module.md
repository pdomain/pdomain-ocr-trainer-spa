---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I2
---

# just openapi-export calls a module that does not exist

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I2
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Bug
- **Request state:** Proposed
- **Workflow:** repo-health
- **Severity:** Low — a listed recipe always fails
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** exporting the OpenAPI schema, or building the control CLI's operation table.
- **Search terms:** openapi-export, export_openapi, pdomain_ocr_trainer_spa.scripts, openapi.json
- **Relates to:** [roadmap](../roadmap.md), [agent control](2026-12-09-agent-control-interface.md)

## Summary

The `openapi-export` recipe at `justfile:339-343` runs
`uv run python -m pdomain_ocr_trainer_spa.scripts.export_openapi`. The
`scripts` package is not in `src/pdomain_ocr_trainer_spa/`. The roadmap says
not to treat the target as a gate. It had no issue file.

## Impact

- Prep's agent-control design lists routes from `openapi.json`. The trainer
  cannot produce one with its own recipe. FastAPI still serves `/openapi.json`
  at run time.

## Environment / versions

```text
justfile:339-343
ls src/pdomain_ocr_trainer_spa/scripts -> No such file or directory (2026-12-09)
```

## Evidence

1. `ls src/pdomain_ocr_trainer_spa/scripts` fails on 2026-12-09. The recipe was not run.

## Root-cause hypotheses

1. **(Most likely)** The module was removed with the dropped generated-client
   plan, and the recipe stayed.

## Defects to fix

1. Restore a small export module, or delete the recipe.

## Next steps

1. Decide during the control-CLI work whether an exported schema is useful.

## What is NOT broken (to scope the fix)

- The live `/openapi.json` route.

## Work graph

```yaml
- id: trainer:bug-openapi-export
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-agent-walkthrough]
```

## Resolution

_Open._
