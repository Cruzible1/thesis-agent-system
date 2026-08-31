# Project Initialization Prompt

Copy the block below into the working environment after creating a project from `Project_Template/`.

---

Initialize this project using the shared Agent System and the project's existing evidence.

## Paths

- Agent system: `<AGENT_SYSTEM_PATH>`
- Project folder: `<PROJECT_PATH>`

## Objective

Build a trustworthy initial project state without inventing missing history and without loading irrelevant material into routine active context.

## Required process

1. Read the global `core/START_HERE.md`, `core/usage_policy.md`, and `core/agents/agent_rules.md`.
2. Read the project `project_manifest.md`, `control/project_config.md`, and `control/memory_policy.md`.
3. Inventory the available project files and evidence before changing control records.
4. Reconstruct the current phase, objectives, scope, constraints, stakeholders, tasks, findings, decisions, assumptions, risks, sources, and unresolved questions.
5. Distinguish confirmed facts from findings, decisions, assumptions, risks, and unknowns.
6. Reconcile contradictions. Prefer newer or stronger evidence only when the basis is documented.
7. Assign stable IDs using the project's declared conventions. Never reuse an ID.
8. Populate `control/state.md` with a compact current snapshot, not a history narrative.
9. Populate `control/working_set.md` with only the context needed for the current phase.
10. Create `history/history_index.md` entries and run logs only for material events that can be reconstructed reliably.
11. Link decisions and findings to evidence, assumptions, tasks, and originating runs where known.
12. Put temporary material in `working/`, retained detailed reasoning in `analysis/`, and deliverables in `outputs/` or `report/`.
13. Use a Critic pass to challenge unsupported statements, missing constraints, stale assumptions, and contradictions.
14. Present a proposed initialization summary before persisting uncertain or high-impact conclusions.

## Constraints

- Do not treat raw chat history as automatically authoritative.
- Do not invent rationale that cannot be recovered.
- Mark uncertain reconstructions explicitly and include confidence.
- Do not overwrite superseded decisions; link the old and new records.
- Do not copy global agent definitions into the project.
- Put project-only agent differences in `overrides/` and unique domain roles in `specialists/`.
- Preserve addressable history while keeping default active context small.

## Completion output

Return:

- initialized files;
- evidence used;
- reconstructed records and confidence;
- contradictions resolved or still open;
- assumptions requiring user confirmation;
- gaps that could not be reconstructed;
- recommended default usage mode;
- the proposed first working set;
- verification performed.

---

Initialization is exceptional. After it is accepted, return to Direct or Economy mode for routine work.
