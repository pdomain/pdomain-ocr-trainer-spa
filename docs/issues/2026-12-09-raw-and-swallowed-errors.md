---
Status: active
Owner: CT
Created: 2026-12-09
Last verified: 2026-12-09
Kind: issue
Level: I1
---

# Pages show raw error text or swallow errors, and the error-message table is never used

## Agent Index

- **Kind:** issue
- **Status:** active
- **Level:** I1
- **Last verified:** 2026-12-09
- **Resolution:** Open
- **Request type:** Bug
- **Request state:** Proposed
- **Workflow:** train
- **Severity:** Medium — failures are either unreadable or invisible
- **Affected version:** pdomain-ocr-trainer-spa master `6c2d012`
- **Read when:** changing the frontend `api/*.ts` request helpers, `lib/errorMessages.ts`, or page error states.
- **Search terms:** errorMessages, ApiError, resp.json before resp.ok, SyntaxError, swallowed fetch error, raw err.message
- **Relates to:** [UI page review](2026-12-09-ui-page-review.md), [Sprawl size and duplication](2026-12-09-sprawl-size-and-duplication.md)

## Summary

`frontend/src/lib/errorMessages.ts` maps every backend error code to a
readable toast, but no page imports it. Pages print `err.message` as is. The
`request()` helpers parse JSON before checking `resp.ok`, so a non-JSON 5xx
shows as a `SyntaxError`. Some fetches have no error handling at all, so the
page sits empty.

## Impact

- A person sees codes such as `model.in_use` or a JSON parse error instead of what to do.
- On `NewRunPage` a failed defaults fetch sets args to `{}` and still allows
  submit. On `EvalFormPage` a failed model list leaves an empty picker.

## Environment / versions

```text
frontend/src/lib/errorMessages.ts        no importer outside tests
frontend/src/api/runs.ts:71              resp.json() before resp.ok (same shape in datasets, eval, models, profiles)
frontend/src/pages/NewRunPage.tsx:30-35,45-47
frontend/src/pages/EvalFormPage.tsx:31-38,45-47
```

## Evidence

1. `grep -rn errorMessages frontend/src` finds only the module itself and a comment in `api/errors.ts:3`.
2. `api/runs.ts:71` calls `await resp.json()` and checks `resp.ok` afterwards.
3. Sprawl reports the five `request` helpers as clones and as suppression
   sites (`frontend/src/api/{datasets,eval,models,profiles,runs}.ts`).
4. The page-level swallowed errors are listed in the [UI page review](2026-12-09-ui-page-review.md).

## Root-cause hypotheses

1. **(Most likely)** The error table was built for the toast path that was
   never mounted. See [Jobs surfaces](2026-07-21-gh-025-unify-jobs-surfaces.md).

## Defects to fix

1. One shared request helper that checks status before parsing.
2. Use the error-message table in page error states.
3. Give every fetch an error state.

## Next steps

1. Merge the five request helpers first. That also clears a Sprawl clone finding.

## What is NOT broken (to scope the fix)

- The backend error envelope and its codes.

## Work graph

```yaml
- id: trainer:bug-raw-errors
  kind: request
  links:
    part_of: intake:req-pdomain-ocr-toolkit
    originates_from: [trainer:obs-train-walkthrough]
```

## Resolution

_Open._
