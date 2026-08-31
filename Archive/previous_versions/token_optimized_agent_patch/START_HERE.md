# Start Here

version: 1.0
purpose: minimal-load entry point

## Default

Do not load every agent file, project file, or Notion page at task start.

## Minimal Loading Order

1. `project_config.md` — stable rules and constraints
2. `state.md` — current authoritative snapshot
3. `usage_policy.md` — workflow depth
4. `working_set.md` — active context, when relevant
5. One relevant agent file
6. Task-specific evidence only

Load `findings.md`, `decisions.md`, `tasks.md`, `sources.md`, `analysis/`, Notion, data, outputs, or report files only when the task requires them.

## Direct Routing

| Task | Agent |
|---|---|
| Find/verify information | Researcher |
| Interpret/compare | Analyst |
| Build/calculate/transform | Executor |
| Review important output | Critic |
| Update persistent memory | Recorder |
| Produce audience-facing prose | Writer |
| Recurring domain expertise | Specialist |

Skip the Orchestrator when routing is obvious.

## Use the Orchestrator When

- several task types are mixed;
- dependencies or sequencing matter;
- there are many tasks;
- routing is unclear;
- parallel workstreams may help.

## Use the Integrator When

Only when two or more independent outputs require consolidation.

## Persistence

Batch Recorder updates after a meaningful work unit. Do not invoke Recorder after every small action.

## Accuracy Floor

Save tokens by removing redundancy, not required evidence.

Escalate when evidence conflicts, consequences are high, project direction may change, or an important external deliverable is being finalized.
