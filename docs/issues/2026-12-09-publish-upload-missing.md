---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I1
---

# The /publish page validates a request and then always fails

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I1
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Feature request
- **Request state:** Proposed
- **Workflow:** train
- **Severity:** Medium — the last step of the train workflow does not exist
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** building dataset or model publish, the HF model registry, or the `/publish` page.
- **Search terms:** publish, AdapterNotImplementedError, submit_publish_dataset_job, submit_publish_model_job, HuggingFaceHubModelRegistry, enable_hf_publish
- **Relates to:** [roadmap](../roadmap.md), [Hugging Face read and publish](../architecture/huggingface.md), [workflow review](2026-12-09-workflow-review.md)

## Summary

The `/publish` page and `POST /api/publish/dataset` and `/model` exist. The
routes check the token, license and model name, then call domain helpers that
raise `AdapterNotImplementedError`. The filesystem registry's `publish` and
every `HuggingFaceHubModelRegistry` method raise too. The roadmap lists this
as "`/publish` is not a working upload"; it had no issue file.

## Impact

- A person cannot share a trained model or dataset from the app. Each attempt
  ends in an error after the form passes validation.
- The deferred HF items on the roadmap (default owner, retention, LFS quota
  messages) wait on this.

## Environment / versions

```text
code: src/pdomain_ocr_trainer_spa/domain/publish.py:39-85
      src/pdomain_ocr_trainer_spa/adapters/model_registry/filesystem.py:101
      src/pdomain_ocr_trainer_spa/adapters/model_registry/huggingface_hub.py:29-43
setting: enable_hf_publish = False (settings.py:60), read by nothing
```

## Evidence

Read from source on 2026-12-09.

1. `domain/publish.py:63` and `:85` raise `AdapterNotImplementedError` in
   `submit_publish_dataset_job` and `submit_publish_model_job`.
2. `adapters/model_registry/huggingface_hub.py` says "every method raises
   AdapterNotImplementedError on call".
3. `enable_hf_publish` does not gate the routes or the page. See the
   [env flags record](2026-12-09-env-flags-unread.md).

## Root-cause hypotheses

1. **(Most likely)** Publish was specified and its routes built, but the
   upload worker was deferred and never scheduled.

## Defects to fix

1. A publish job that uploads a dataset or model to the Hub through `pdomain-ops` jobs.
2. A clear disabled state on `/publish` until that exists, so the page does not invite a failing action.

## Next steps

1. Decide whether publish is in scope for the toolkit's first usable version.
   Inference: the parent request lists label, train, check and prep; it does not name publish.
2. If yes, write the worker against a fake Hub client first.

## What is NOT broken (to scope the fix)

- Token, license and legacy-name validation.
- Dataset preview, which is a separate router.

## Work graph

```yaml
- id: trainer:req-publish-upload
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-train-walkthrough]
- id: trainer:task-publish-upload
  kind: task
  state: open
  check: >-
    After separate authorization for publication, the validated model or dataset request uploads to the selected Hub destination and reports the outcome.
  links:
    part_of: trainer:req-publish-upload
    blocked_by:
      - target: trainer:q-publish-in-scope
        release_check: >-
          The owner confirms Hub upload belongs in the first usable toolkit and assigns the trainer side of the work.
```

## Resolution

_Open._
