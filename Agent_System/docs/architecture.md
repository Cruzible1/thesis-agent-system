# Architecture

## Layers

```text
Global operating layer
Agent_System/core + templates + docs
                 |
                 v
Project routing layer
project_manifest + platform entry point
                 |
                 v
Active project layer
config + state + working_set
                 |
                 v
Durable record layer
tasks + findings + decisions + assumptions + risks + sources
                 |
                 v
Retrievable history layer
history_index + run logs + superseded records + optional transcripts
                 |
                 v
Artifact layer
working + analysis + data + outputs + report + archive
```

## Responsibilities

### Global operating layer

Defines how tasks are routed, how roles behave, when context is loaded, when work is reviewed, what is persisted, and how templates are structured. It must not contain project state.

### Project routing layer

Identifies the project, shared system version/path, current phase, entry points, control locations, active overrides, and specialists. Agents should be able to locate the project without scanning its entire directory.

### Active project layer

Contains the minimum context normally needed to work correctly:

- project rules and scope;
- present state;
- current working subset.

It is deliberately compact and rewritten as the present changes.

### Durable record layer

Contains addressable facts and project commitments. Records use stable IDs, status, dates, evidence, provenance, and supersession links.

### Retrievable history layer

Preserves significant workflow history without forcing it into normal context. The history index routes an agent to a run log; the run log routes to detailed analysis, sources, and optional transcripts.

### Artifact layer

Separates disposable work, retained reasoning, raw inputs, deliverables, reports, and inactive artifacts. Presence in the project does not imply default loading.

## Invariants

1. One authoritative global definition exists for each generic role.
2. A project records the system version it uses.
3. `state.md` represents now; run logs represent what happened.
4. `working_set.md` points to current relevance; it does not duplicate the referenced content.
5. Findings and decisions expose evidence and assumptions.
6. Material changes are superseded, never silently erased.
7. Every subagent task is bounded and every material result is traceable.
8. History is retained by value and addressability, not loaded by default.
