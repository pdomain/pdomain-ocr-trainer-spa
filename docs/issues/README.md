---
Status: active
Owner: CT
Created: 2026-07-21
Last verified: 2026-11-13
Kind: process
Level: I1
---

# Issues

## Agent Index

- **Kind:** process
- **Status:** active
- **Level:** I1
- **Last verified:** 2026-11-13
- **Read when:** filing a bug / defect / investigation report, or looking up an
  open issue's status, evidence, or resolution.
- **Search terms:** issues folder, bug report, defect report, issue template,
  issue lifecycle, kind issue.

## Purpose

`docs/issues/` holds **governed, evidence-bearing issue reports** — bugs, silent
failures, regressions, and investigations that need a durable, citable record
(not a throwaway chat summary). Each report is a agent-practice-docs node so it is
retrievable, linkable from specs/plans/context, and carried in the repo rather
than in per-machine harness memory.

## Convention

- **Location:** `docs/issues/`
- **Filename:** `YYYY-MM-DD-short-slug.md` (creation date + a terse kebab slug).
- **Metadata:** YAML frontmatter **and** a matching `## Agent Index` block. Keep
  frontmatter `Status:` and Agent Index `Status:` identical — a mismatch trips a
  `field_conflict` (→ `status-reconciler`).
  - `Kind: issue`
  - `Level:` informational scope — `I1` repo-wide, `I2` narrow/local.
  - `Status:` governed lifecycle, **not** the issue's open/closed state (see below).
- **Issue state vs governed status:** the agent-practice-docs lifecycle is
  `draft → active → implemented → retired`. Express the *issue's* resolution state
  as a separate **`Resolution:`** line in the Agent Index (`Open` / `Resolved` /
  `Won't fix` / `Duplicate`) and a final `## Resolution` section. Map the governed
  `Status:`:
  - **Open** → `Status: active`.
  - **Resolved / Won't fix / Duplicate** → route through `doc-retirer`, which
    **deletes** the report. Promote any specific a reader still needs into the
    architecture or process doc that owns it, repoint inbound references at the
    resolving commit, drop the pointer below, and append a tombstone to
    `docs/context/decisions.md`. Git history keeps the report, so no resolved
    file stays in the tree and there is no resolved index to maintain.
- **Link it (no orphans):** reference every new issue from a governed doc — by
  default an **Open issues** bullet in
  [`docs/context/intent-map.md`](../context/intent-map.md), a Risk in
  [`docs/context/current-state.md`](../context/current-state.md), or the standing
  backlog in [`docs/roadmap.md`](../roadmap.md). This `README` also lists live
  governed issues below, which satisfies the no-orphan rule.
- **Stage + reindex:** under `mode = "git"` a new doc is invisible until
  `git add`ed; stage it, then `agent-practice-docs reindex` and `agent-practice-docs check --strict` the
  same turn (a new `dangling` blocks completion).
- **Template:** copy `TEMPLATE.md` in this folder. It is index-excluded (a
  top-of-file `<!-- agent-practice-docs: ignore -->` marker), so **do not markdown-link to
  it** from a governed doc — the link would dangle. Refer to it by path / inline
  code.

The remaining-work list lives in [`docs/roadmap.md`](../roadmap.md).

The 2026-07-21 cutover decision is
[`docs/decisions/2026-07-21-github-issues-cutover.md`](../decisions/2026-07-21-github-issues-cutover.md).

## Recommended structure

Summary · Impact · Environment/versions · Evidence (reproduction & diagnosis,
with commands/output) · Root-cause hypotheses (ranked) · Defects to fix ·
Recommended next steps · What is NOT broken (scopes the fix) · Resolution.

Lead with the **smallest decisive evidence**, separate **observation** from
**hypothesis**, and always include a **What is NOT broken** section.

## Open issues

- Production typeface training builds a local `TypefaceConfig` and calls `train_typeface` through a cast. `FakeTrainingRunner` covers tests only. [M12 Typeface classifier](2026-07-21-gh-014-m12-typeface-classifier.md). Plan: [M12 plan](../plans/2026-06-10-m12-typeface-classifier.md).
- [M13 Glyph eval slicing](2026-07-21-gh-015-m13-glyph-eval-slicing.md) tracks feature-level slices once [production eval](2026-12-09-eval-worker-never-scores.md) can write results. The trainer locks `pdomain-ocr-training` 0.4.2.
- Glyph-classifier kanban still returns `dataset.task_unsupported`. [M14 Glyph classifier](2026-07-21-gh-016-m14-glyph-classifier.md).
- The milestone umbrella stays open until M12–M14 close. [M0–M14 umbrella](2026-07-21-gh-001-milestone-roadmap.md).
- The toast hook is not mounted. The dock polls `GET /api/jobs`. [Jobs surfaces](2026-07-21-gh-025-unify-jobs-surfaces.md).
- `NewRunPage` does not send `device`. The string-to-index mapping is undecided. Plan: [2026-07-14 review fixes](../plans/2026-07-14-review-fixes.md). Record: [run form device](2026-12-09-run-form-device.md).

### Issue log of 2026-12-09

The December issue-log run walked the train and check workflows, recorded
gaps in the agent interface, and filed the reports below. Each record links
the parent request `intake:req-pdomain-ocr-toolkit`.
Start with the [workflow review](2026-12-09-workflow-review.md) and the
[owner decisions](2026-12-09-owner-decisions.md).

- Check: [eval worker never scores](2026-12-09-eval-worker-never-scores.md), [eval cannot compare models](2026-12-09-eval-model-comparison.md).
- Train, data: [typeface apply writes the wrong file](2026-12-09-typeface-apply-writes-wrong-file.md), [Hub dataset import unreachable](2026-12-09-hf-dataset-import-unreachable.md), [no synthetic or source datasets](2026-12-09-synthetic-and-source-datasets.md).
- Train, UI: [navigation gaps](2026-12-09-train-workflow-navigation-gaps.md), [kanban staged moves lost](2026-12-09-kanban-staged-moves-lost.md), [jobs dock rows](2026-12-09-jobs-dock-row-mapping.md), [run detail hides failures](2026-12-09-run-detail-missing-failure-info.md), [raw and swallowed errors](2026-12-09-raw-and-swallowed-errors.md), [banner links](2026-12-09-banner-links-not-routes.md), [UI page review](2026-12-09-ui-page-review.md).
- Train, other: [publish upload missing](2026-12-09-publish-upload-missing.md), [env flags unread](2026-12-09-env-flags-unread.md), [user guide missing](2026-12-09-user-guide-missing.md).
- Agent interface: [agent control](2026-12-09-agent-control-interface.md), [openapi export](2026-12-09-openapi-export-missing-module.md).
- Repo health: [docs drift](2026-12-09-docs-drift-after-december-rollout.md), [Sprawl accepted edges still warn](2026-12-09-sprawl-accepted-edges-still-warn.md), [Sprawl size and duplication](2026-12-09-sprawl-size-and-duplication.md), [test gaps](2026-12-09-test-gaps.md), [unmerged branches](2026-12-09-unmerged-branches.md).

### Which records own each outcome

- The eval worker record owns basic detection and recognition scoring and its
  runner-construction regression test. M13 owns feature slices. M12 owns
  typeface scoring and per-class results. The eval comparison record owns
  validation-source selection and the comparison entry point.
- The jobs dock record owns links, progress and status in the polling dock.
  Former GH #25 owns terminal toasts. The navigation record owns missing
  links between valid pages. The banner record owns existing links to
  invalid routes.
- The typeface apply record owns the reload-and-read regression check. The
  test-gaps record owns workflow coverage and links the CLI training proof
  where it covers the same steps.
- The workflow and UI reviews supply evidence to the linked issues and the
  UI consult. Use the issue that owns the outcome to track its fix.

### Backlog readiness

Candidates for separately authorized work include eval runner construction
with offline tests, validation-source checks, navigation, dock mapping,
typeface apply and the docs-drift corrections. The UI consult can use the
walkthrough and page review now. UI rework awaits the reviewed user-flow design
required by `pdomain:ac-ui-consult` in the parent request.

| Waiting work | What releases it |
| --- | --- |
| [Production eval proof](2026-12-09-eval-worker-never-scores.md), then [M13 glyph slicing](2026-07-21-gh-015-m13-glyph-eval-slicing.md) | Runner construction passes offline checks and the owner approves the proof inputs. M13 then needs a readable production recognition result. |
| [M14 glyph classifier](2026-07-21-gh-016-m14-glyph-classifier.md) and [M12 typeface classifier](2026-07-21-gh-014-m12-typeface-classifier.md) | The owner confirms scope and package ownership. M14 also needs verified M13 slices. The M12 round-trip needs the actual runner, persisted typeface splits, working evaluation, and its publish acceptance and run approvals. |
| [Run device](2026-12-09-run-form-device.md) and [terminal toasts](2026-07-21-gh-025-unify-jobs-surfaces.md) | The owner records the CPU/GPU mapping and the mount-or-remove decision, respectively. |
| [Mixed datasets](2026-12-09-synthetic-and-source-datasets.md) and [Hub import](2026-12-09-hf-dataset-import-unreachable.md) | The owner names who builds or imports the datasets and how they reach a profile. |
| [Model comparison](2026-12-09-eval-model-comparison.md) and [Hub upload](2026-12-09-publish-upload-missing.md) | The owner confirms the comparison boundary and upload scope, respectively. Verify comparison through the chosen app. Publication itself requires approval. |
| [Agent control](2026-12-09-agent-control-interface.md) | Approved Ops and UI releases supply the shared modules. Verify pin resolution, then the router, write guards, CLI, viewer acknowledgement and fake-runner workflow. |

The [owner record](2026-12-09-owner-decisions.md) lists seven open decisions
and the three Sprawl decisions already applied. Sprawl’s remaining warnings
are a [tool investigation](2026-12-09-sprawl-accepted-edges-still-warn.md).
The [agent-control record](2026-12-09-agent-control-interface.md) retains the
provisional driver-contract assumption for review when the CLI lands.

The walkthrough provides source-based evidence for
`pdomain:ac-workflow-review` and `pdomain:ac-agent-interface`. Those labels
live in the parent request prose. Runtime release checks and the UI design
review remain open. The [branch inventory](2026-12-09-unmerged-branches.md)
records the active issue-log commits outside master for
`intake:q-pdomain-unmerged-branches`.

Resolved reports are deleted.

Tombstones live in [`docs/context/decisions.md`](../context/decisions.md).
