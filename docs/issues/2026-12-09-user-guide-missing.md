---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I1
---

# No guide tells a person how to train or check a model with the trainer

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I1
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Feature request
- **Request state:** Proposed
- **Workflow:** train
- **Severity:** Low — the docs describe code, not tasks
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** writing user docs for the trainer, or the agent guide.
- **Search terms:** user guide, how to train, docs/usage, getting started, ml-training folder layout, labeler export root
- **Relates to:** [workflow review](2026-12-09-workflow-review.md), [agent control](2026-12-09-agent-control-interface.md)

## Summary

`docs/usage/` is empty. `README.md` describes scope and links architecture
pages. `DEVELOPMENT.md` covers developer commands. No page tells a person,
step by step, how to go from labeler export to a trained and checked model:
which folders the trainer reads, how a profile maps to them, and what each
page is for.

## Impact

- With the navigation gaps, a new person cannot find the workflow at all.
- The agent guide in the control-CLI design needs task recipes; none exist to adapt.

## Environment / versions

```text
docs/usage/ (empty, 2026-12-09)
```

## Evidence

1. `ls docs/usage` returns nothing.
2. Folder rules are spread across [profiles, datasets, and models](../architecture/profiles-datasets-and-models.md)
   and [labeler import and freshness](../architecture/labeler-import-and-freshness.md).

## Root-cause hypotheses

1. **(Most likely)** Docs were written for agents maintaining code.

## Defects to fix

1. A short task guide in `docs/usage/`, written after the UI consult fixes the navigation.

## Next steps

1. Write it from the [workflow review](2026-12-09-workflow-review.md) steps once the broken steps are fixed.

## What is NOT broken (to scope the fix)

- Architecture and development docs.

## Work graph

```yaml
- id: trainer:req-user-guide
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-train-walkthrough]
```

## Resolution

_Open._
