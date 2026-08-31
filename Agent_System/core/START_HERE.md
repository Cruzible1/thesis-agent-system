# Start Here

Use the smallest sufficient context and agent set that can reliably complete the task.

## 1. Locate the project

Read the project's `project_manifest.md`. It identifies the global system version, control files, active phase, and platform entry points.

If no project exists and the user wants durable project work, use `initialization_prompt.md` with a copy of `Project_Template/`.

## 2. Load the active context

For normal work, read:

1. `project_manifest.md`
2. `control/project_config.md`
3. `control/state.md`
4. `control/working_set.md`

Then read only the relevant durable records, agent definition, sources, analysis, or historical run.

Do not load all agents, all control files, all sources, all analyses, or all history by default.

## 3. Classify the request

```text
Obvious, isolated task
-> route directly to one role

Several dependent tasks, unclear routing, or parallel work
-> use Orchestrator

Material recommendation or high-consequence output
-> add Critic

Multiple independent outputs that must agree
-> add Integrator

Durable project state changed
-> Recorder checkpoint
```

The user sets objectives, priorities, constraints, and acceptance criteria. The Orchestrator decides the internal sequence only when coordination adds value.

## 4. Choose a usage mode

Default to `economy`. Escalate according to `usage_policy.md`.

- `direct`: one obvious, isolated task.
- `economy`: routine work; prefer one role.
- `balanced`: meaningful analysis or recommendation.
- `thorough`: high-impact, ambiguous, or externally consequential work.
- `initialization`: reconstruct or establish the project memory system.

## 5. Retrieve history only when triggered

Inspect `history/history_index.md` when the task depends on why something happened, when an assumption may have changed, when records conflict, when resuming after a gap, or when an active record cites an originating run.

Follow the narrowest path:

```text
active ID -> history index -> run log -> analysis/source -> transcript if essential
```

Do not infer missing history. Record an unknown or ask for the missing evidence.

## 6. Persist selectively

Follow the project's `control/memory_policy.md`.

Persist only material changes to future work: validated findings, approved decisions, important assumptions, material risks, resolved unknowns, major task/phase changes, and important provenance.

Do not store routine activity, formatting edits, drafts, or disposable intermediate work as durable memory.

## 7. Finish with traceability

For material work, report:

- result;
- evidence used;
- assumptions;
- confidence;
- contradictions or unresolved questions;
- files or durable records changed;
- verification performed;
- recommended next action.

Record a concise reasoning summary, not private chain-of-thought or a transcript of every internal step.
