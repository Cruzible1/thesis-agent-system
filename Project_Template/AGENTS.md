# Repository Instructions

This is the compact repository entry point for Codex-style environments.

Use the shared Agent System path and version in `project_manifest.md`.

Before changing repository files:

1. Read the shared `core/START_HERE.md` and agent rules.
2. Read `project_manifest.md`.
3. Read `control/project_config.md`, `control/state.md`, and `control/working_set.md`.
4. Inspect repository-specific files and tests relevant to the task.
5. Follow `control/memory_policy.md` for durable updates.

Direct-route routine implementation to Executor behavior. Use broader orchestration only for dependent, ambiguous, or cross-system work. Run relevant checks after changes. Preserve unrelated work.

Do not load all agents, project records, history, or source files by default. Retrieve history through `history/history_index.md` when decisions, assumptions, contradictions, or chronology require it.

If a subtree needs code-specific instructions, add a short nested `AGENTS.md` there. Do not duplicate the complete global system.
