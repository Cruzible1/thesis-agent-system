# Operating Guide

## Starting a new project

1. Copy `Project_Template/` to a new project folder.
2. Assign a unique project ID and name.
3. Set the global Agent System path and version in `project_manifest.md`.
4. Complete `control/project_config.md` and project-specific retention fields in `control/memory_policy.md`.
5. Add only required overrides and specialists.
6. Run the global initialization prompt.
7. Review uncertain reconstructed records before accepting them.
8. Set the first `state.md` and `working_set.md`.

## Normal task

```text
Read manifest
-> config + state + working set
-> choose Direct/Economy by default
-> load one relevant role
-> retrieve referenced evidence/history if triggered
-> perform and verify work
-> Recorder only if material state changed
```

## Complex task

1. Orchestrator creates a task graph.
2. Each delegated task receives a context packet.
3. Independent tasks may run in parallel.
4. Each result uses the subagent result structure.
5. Integrator reconciles only where outputs interact.
6. Critic reviews the material integrated result.
7. Recorder persists approved changes at one checkpoint.
8. A run log and history-index entry are created if the work meets the significance threshold.

## Resuming after a pause

1. Check dates in manifest, state, and working set.
2. Read the newest relevant history-index entries.
3. Open the last material run and unresolved tasks/risks.
4. Revalidate time-sensitive sources and assumptions.
5. Refresh the state and working set before new work.

## Closing a project phase

- Complete or reclassify active tasks.
- Confirm findings and decisions have provenance.
- Review assumptions and risks.
- Create a phase-closing run log.
- Move disposable work out of `working/`.
- Move replaced non-record artifacts to `archive/`.
- Create the next phase's working set.

## Naming and IDs

- Use zero-padded sequential IDs within a project: `TASK-001`, `RUN-001`.
- Never reuse an ID, even after cancellation or supersession.
- Use short, descriptive Markdown headings after each ID.
- Use dates in `YYYY-MM-DD` format.
- Prefer stable paths; update references if files move.
