# Project Instructions

This is the canonical platform-neutral project entry point. Platform adapters may add environment-specific loading and tool guidance, but they must not weaken these rules or the shared Agent System.

Use the shared Agent System identified in `project_manifest.md`.

Before ordinary project work:

1. Read the shared `core/START_HERE.md`.
2. Read `project_manifest.md`.
3. Read `control/project_config.md`, `control/state.md`, and `control/working_set.md`.
4. Follow `control/memory_policy.md` before persisting any result.
5. Load only the relevant shared role, project override, specialist, evidence, and history.

Default to Economy mode. Direct-route obvious tasks. Use Orchestrator for real dependencies or ambiguous routing, Critic for material risk, Integrator for interacting outputs, and Recorder only when durable state changes.

Do not load all project history by default. When rationale or chronology matters, inspect `history/history_index.md`, open the smallest relevant run, and follow its analysis/source references.

Use stable IDs. Keep facts, findings, decisions, assumptions, risks, and unknowns distinct. Preserve concise reasoning summaries and provenance; do not invent missing history.

Project-specific role differences belong in `overrides/`. Unique domain roles belong in `specialists/`. Do not copy or silently modify global role definitions.
