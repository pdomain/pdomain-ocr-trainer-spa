---
Status: proposed
Owner: CT
Created: 2026-12-02
Last verified: 2026-12-02
Kind: plan
---

# Frontend module-boundary redesign

## Agent Index

- **Kind:** plan
- **Status:** proposed
- **Read when:** retiring the frontend Sprawl exceptions, adding a frontend
  module, or deciding which frontend module may import another.
- **Search terms:** Sprawl exceptions, frontend modules, public entry point,
  index.ts, may_import, module boundaries.

Give each frontend module one public entry file, `index.ts`, and route every
import from another module through it. This retires all 43 Sprawl exceptions
that the directory split exposed. Eleven module-level imports remain, one for
each allowed dependency, and each is declared in its module's charter. No
behavior changes, and only one file moves.

This plan needs the owner's approval before any code changes. The owner sets
the `may_import` and `public` charter keys.

## Goal

Retire the 43 `[[exception]]` entries in `agent-practice-sprawl.toml` dated
2026-12-02. Each one names a single imported file, such as
`frontend.pages -> frontend.api : frontend/src/api/runs.ts`. After the
redesign, each pair of modules crosses at most once, through the target's
`index.ts`, and the charters record which pairs are allowed.

The work keeps `just ci` green with the same counts at every step: pytest 324
passed and vitest 143 passed, as measured on 2026-12-02 at commit `65a1ead`.

## Architecture

### Who owns what

Each module keeps the directory and the job it has today. The only change in
ownership is that `frontend.hooks` joins `frontend.lib`.

| Module | Owns | Public entry |
|---|---|---|
| `frontend.api` | Typed fetch clients and error types for the backend HTTP API | `frontend/src/api/index.ts` |
| `frontend.lib` | Environment, hotkey registry, toasts, error messages, and the notification-stream hook | `frontend/src/lib/index.ts` |
| `frontend.stores` | Client-side state for profiles and datasets | `frontend/src/stores/index.ts` |
| `frontend.components` | Reusable UI components and dialogs | `frontend/src/components/index.ts` |
| `frontend.pages` | Route-level pages, one per screen | `frontend/src/pages/index.ts` |
| `frontend.shell` | Trainer header, rail, settings panels and shortcuts | `frontend/src/shell/index.ts` |
| `frontend` | App entry, routing, and build and test configuration | none; nothing imports it |

`frontend.hooks` holds one file, `useNotificationStream.ts` at 111 lines. Its
only importer is its own test. It imports `frontend.api` and `frontend.lib`.
As a separate module it costs one crossing and a charter for one hook, so it
moves to `frontend/src/lib/useNotificationStream.ts`.

### Allowed dependency direction

Imports point from the app entry down toward `frontend.api`, which imports no
other frontend module. The graph has no cycles today, and the charters keep it
that way.

| Module | `may_import` | Distinct imported files today |
|---|---|---|
| `frontend` | components, lib, pages, shell | 20 |
| `frontend.pages` | api, components, stores | 14 |
| `frontend.components` | api, lib | 5 |
| `frontend.stores` | api | 2 |
| `frontend.lib` | api | 1 |
| `frontend.shell` | none | 0 |
| `frontend.api` | none | 0 |
| `frontend.hooks` | retired | 1 |

Each module's `public` key lists its `index.ts`. Leave `external` unset, so
third-party packages stay open as they are now.

### Imports that move behind a public entry

Every import of another module's file changes to an import of that module's
`index.ts`. The `index.ts` re-exports the names other modules use today, and
nothing else.

| Crossing | Exceptions today | After |
|---|---|---|
| `frontend -> frontend.pages` | 12 | 1 |
| `frontend -> frontend.shell` | 5 | 1 |
| `frontend -> frontend.components` | 2 | 1 |
| `frontend -> frontend.lib` | 1 | 1 |
| `frontend.pages -> frontend.api` | 5 | 1 |
| `frontend.pages -> frontend.components` | 7 | 1 |
| `frontend.pages -> frontend.stores` | 2 | 1 |
| `frontend.components -> frontend.api` | 3 | 1 |
| `frontend.components -> frontend.lib` | 2 | 1 |
| `frontend.stores -> frontend.api` | 2 | 1 |
| `frontend.lib -> frontend.api` | 1 | 1 |
| `frontend.hooks -> frontend.api` | 1 | 0, joins `frontend.lib -> frontend.api` |
| **Total** | **43** | **11** |

The 11 crossings that remain are the dependencies the table above allows. They
are new edges to Sprawl, because each names an `index.ts` it has not seen.
Until the owner accepts them in step 8, Sprawl reports each one as an `edges`
fail. Sprawl runs in observe mode, so these fails do not stop `just ci`.

The owner records the 11 crossings as module-level `[[exception]]` entries
with the reason "declared public entry point of the target module". This is
the same mechanism used for the 43 today.

Files inside a module keep importing their siblings directly. A module never
imports its own `index.ts`, which would risk a circular import.

### Code that only tests use

Four files have no importer outside their own tests:
`components/HotkeyHelpDialog.tsx`, `lib/hotkeyRegistry.ts`,
`lib/errorMessages.ts` and `hooks/useNotificationStream.ts`. Knip does not
report them, most likely because its Vitest plugin treats test files as entry
points. They may be work in
progress. A comment in `api/errors.ts` ties `errorMessages` to spec 11.

This plan keeps all four. If the owner retires or wires them in a separate
change, the `frontend.lib -> frontend.api` crossing disappears with
`errorMessages.ts`, leaving 10.

### Options considered and rejected

Slicing the frontend by feature, such as runs, profiles, models, eval, publish
and datasets, was rejected. It moves about 35 source files and their tests, and
still leaves an estimated 14 crossings between features, such as eval importing models and
profiles. Sprawl also reports every moved TypeScript file's imports as new.

Leaving the 43 exceptions in place was rejected. Each new import of a
module's file would need another exception, so the list would only grow.

## Tech Stack

- React 19 and TypeScript 6, built by Vite 8 with pnpm.
- Vitest for frontend tests, ESLint, Prettier and knip for checks, all run by
  `just ci`.
- Agent Practice Sprawl in observe mode, with charters in
  `agent-practice-sprawl.toml` and the baseline in `.agent-practice-sprawl/`.

## Global Constraints

- No behavior change. Each `index.ts` only re-exports existing names.
- Work in dependency order, from `frontend.api` up to `frontend`, so each step
  changes only importers of a module that already has its entry.
- Run `just ci` after each step. The counts must stay at pytest 324 and
  vitest 143. Sprawl stays in observe mode, so its fails are reported but do
  not fail the gate. Between steps 3 and 8, the expected Sprawl fails are the
  new `index.ts` edges and nothing else.
- Remove each `[[exception]]` entry in the same commit as the change that
  retires it. Add no new per-file exception. The only new entries are the 11
  module-level ones in step 8.
- Only the owner sets `may_import`, `public` and accepts new edges. Never
  write those approvals in an agent commit.
- Commit locally and do not push.

## Migration order

1. **Check how Sprawl counts an entry file.** In a scratch branch, add
   `frontend/src/api/index.ts` and switch one importer in `frontend.stores` to
   it. Expect `agent-practice-sprawl check --no-update` to report one new
   edge, `frontend.stores -> frontend.api : frontend/src/api/index.ts`, and a
   warning that the old exception's import no longer exists. If Sprawl reports
   the re-exported files instead, stop and revise this plan.
2. **Owner sets the charters.** Add `may_import` and `public` from the tables
   above to each module, then run `agent-practice-sprawl rules generate`.
3. **`frontend.api`.** Add its `index.ts`. Switch importers in stores, lib,
   hooks, components and pages. Retire 12 exceptions.
4. **`frontend.lib` and `frontend.hooks`.** Move `useNotificationStream.ts`
   and its test into `frontend/src/lib/`. Add `lib/index.ts` and switch
   importers in components and the app entry. Remove the `frontend.hooks`
   charter, and remove `frontend.hooks` from the `consumers` of
   `frontend.api` and `frontend.lib`. `frontend.lib` grows from 417 to about
   540 lines, which is over its budget of 480. The owner moves the 128-line
   `frontend.hooks` budget into it, for a new budget of 608. Retire 3 more
   exceptions.
5. **`frontend.stores`.** Add its `index.ts` and switch pages. Retire 2.
6. **`frontend.components`.** Add its `index.ts` and switch pages and the app
   entry. Retire 9.
7. **`frontend.shell` and `frontend.pages`.** Add both entries and switch the
   app entry. Retire 17.
8. **Accept the 11 module-level edges.** Run this command and append the 11
   entries it prints:

   ```sh
   agent-practice-sprawl exceptions --propose --reason 'declared public entry point of the target module'
   ```

   The owner then accepts them once:

   ```sh
   agent-practice-sprawl accept exceptions --reason 'Owner approved the module-level edges of the redesign'
   ```

## Test evidence

| Check | Command | Expected result |
|---|---|---|
| Behavior unchanged | `just ci` | Exit 0, pytest 324 passed, vitest 143 passed |
| Types and imports resolve | `just frontend-typecheck` | Exit 0 |
| No unused re-exports | `just frontend-knip` | Exit 0. Knip ignores `src/api/**`, so check each `api/index.ts` export by hand with `rg` for an importer |
| Bundle still builds | `just frontend-build` | Exit 0, bundle in the package's static directory |
| Exceptions retired | `agent-practice-sprawl check --no-update` | No `exception` warning for a stale entry. Before step 8, the only `edges` fails are the new `index.ts` edges; after it, none |
| Exception count | `grep -c '^\[\[exception\]\]' agent-practice-sprawl.toml` | 11 after step 8 |
| Charters hold | `agent-practice-sprawl check --full --no-update` | No `boundary` or `charter-mismatch` finding for frontend modules |

## Complexity budget

| Item | Budget | Planned | Over by | Reason |
|---|---|---|---|---|
| New modules or packages | 0 | 0 | 0 | |
| New external services or daemons | 0 | 0 | 0 | |
| New protocols or wire formats | 0 | 0 | 0 | |
| New abstraction layers or wrappers around a framework | 0 | 0 | 0 | |
| New lines, estimated | 100 | 70 | 0 | |

The 70 new lines are six `index.ts` files of re-exports. About 80 import lines
change in place. One module, `frontend.hooks`, is retired.

Each new `index.ts` fits its module's budget, except in `frontend.lib`, which
step 4 covers. The largest margin used is `frontend.pages`: 1953 lines today,
about 15 more for its entry, against a budget of 2246.

## Library search

not needed: the plan only adds re-export files and changes import paths
