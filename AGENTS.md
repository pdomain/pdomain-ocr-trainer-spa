---
Status: active
Owner: CT
Created: 2026-07-14
Last verified: 2026-12-02
Kind: process
---

# Agent guidance

## Agent Index

- **Kind:** process
- **Status:** active
- **Read when:** starting any repository task.
- **Search terms:** agent guidance, workflow, conventions.

Codex and other AI coding assistants: read [CLAUDE.md](CLAUDE.md) and
[CONVENTIONS.md](CONVENTIONS.md) in this directory for all agent guidance,
workspace conventions, and workflow. For Codex-specific and
documentation-governance rules, also read [CODEX.md](CODEX.md) and
[AGENT-PRACTICE-DOCS.md](AGENT-PRACTICE-DOCS.md).

The full gate is `just ci`; `just check` runs the same gate. Run it before reporting work done.

<!-- >>> repo-setup:repo-facts sha256:8d14789084a21ed702ef8a3a581101b7643055fc18931912c7d53e0c340452c2 -->
## Repo facts

- Python 3.13 FastAPI package `pdomain_ocr_trainer_spa` in `src/` (src layout), tests in `tests/`.
- React and TypeScript frontend in `frontend/`, built by Vite with pnpm into the package's static bundle.
- uv with a tracked `uv.lock`; hatch builds the wheel and sdist into `dist/`.
- Docs governed by Agent Practice Docs (`agent-practice-docs.toml`, base `master`).
- Growth limits in `agent-practice-sprawl.toml`, baseline in `.agent-practice-sprawl/`, observe mode.
- Optional build scratch: `BUILD_SCRATCH_ROOT` in the ignored `.env.just`, used by
  `scripts/with-build-scratch` and `scripts/clean-build-scratch`.
<!-- <<< repo-setup:repo-facts -->

<!-- >>> repo-setup:commands-and-gates sha256:ed87c52dbcd30e31875b0c606c86b8e9c0800fa27596d651067ca96b77daec4e -->
## Commands and gates

- `just test` (forwards pytest options, for example `just test -k 'one or two'`)
- `just lint`
- `uv run pytest`, `uv run ruff check`, `uv run ruff format`, `uv run basedpyright`
- Scripts: `scripts/with-build-scratch`, `scripts/clean-build-scratch`, `scripts/do-release.sh`
<!-- <<< repo-setup:commands-and-gates -->

<!-- >>> repo-setup:writing-and-review sha256:a0f70e6a118c37bddb62bb7a6870d29a3ca45d34bf6518615422d2742ef0a552 -->
## Writing and review

- New durable reader-facing docs: the `write-readably` skill.
- Edits of existing prose: the `edit-for-readability` skill.
- Adversarial review follows the consuming plugin's review policy.
- Python changes follow the writing-python mandatory gate.
<!-- <<< repo-setup:writing-and-review -->
