---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I2
---

# Two banner action links point at routes that do not exist

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I2
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Bug
- **Request state:** Proposed
- **Workflow:** train
- **Severity:** Low — a banner's only action leads nowhere
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** changing `domain/banners.py` or `BannerStack`.
- **Search terms:** banner, Open settings, Open Datasets, /settings, /datasets, hf-token-missing, fresh labeled pages
- **Relates to:** [roadmap](../roadmap.md), [shell, jobs, and the client contract](../architecture/shell-and-jobs.md)

## Summary

The missing-token banner's "Open settings" goes to `/settings`. The
fresh-labeled-pages banner's "Open Datasets" goes to `/datasets`. Neither is
a route. The roadmap says a broken href is not a reason to build either page.

## Impact

- The fresh-labels banner is the trainer's signal that labeler work is ready
  to train on. Its action is the natural next step, and it fails.

## Environment / versions

```text
code: src/pdomain_ocr_trainer_spa/domain/banners.py:83 (href="/settings")
      src/pdomain_ocr_trainer_spa/domain/banners.py:133 (href="/datasets")
routes: frontend/src/App.tsx:70-85 (no /settings, no /datasets)
```

## Evidence

1. `domain/banners.py:83` and `:133` read on 2026-12-09.
2. `App.tsx:70-85` declares no `/settings` or `/datasets` route.

## Root-cause hypotheses

1. **(Most likely)** The banners were written against the old spec's pages,
   which were dropped. The roadmap's "Dropped from the old root specs" lists the `/settings` page.

## Defects to fix

1. The token banner should open the dock's settings or say where the token goes.
2. The fresh-labels banner should open the profile's dataset board for the fresh project.

## Next steps

1. Pick the targets in the UI consult, since both depend on the redesigned navigation.

## What is NOT broken (to scope the fix)

- Banner detection, dismissal and freshness acknowledgement.

## Work graph

```yaml
- id: trainer:bug-banner-links
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-train-walkthrough]
```

## Resolution

_Open._
