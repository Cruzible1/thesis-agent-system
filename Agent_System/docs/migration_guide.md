# Migration Guide

## Goal

Convert a copied per-project agent system into one shared global system plus a project workspace without losing unique rules or historical rationale.

## Before changing files

- Make a recoverable copy of the existing project.
- Inventory every generic agent file and compare duplicates.
- Identify which Orchestrator and shared policy copies are authoritative.
- Separate genuine project-specific content from generic content.
- Do not delete legacy history until migration has been verified.

## Mapping

| Old location | New location |
|---|---|
| `START_HERE.md` | `Agent_System/core/START_HERE.md` |
| `usage_policy.md` | `Agent_System/core/usage_policy.md` |
| `model_selection.md` | `Agent_System/core/model_selection.md` |
| `agents/*.md` | `Agent_System/core/agents/*.md` |
| project-specific agent differences | `Project/overrides/*.override.md` |
| project-specific agent roles | `Project/specialists/*.md` |
| `project_config.md`, `state.md`, etc. | `Project/control/` |
| important old workflow history | `Project/history/runs/` + index |
| temporary scratch files | `Project/working/` |
| retained detailed reasoning | `Project/analysis/` |
| input datasets/source files | `Project/data/` |
| generated deliverables | `Project/outputs/` |
| report drafts/finals | `Project/report/` |

## Migration procedure

1. Install and version the shared `Agent_System/`.
2. Create a project from `Project_Template/`.
3. Copy project facts into `control/project_config.md`.
4. Build a compact current snapshot in `control/state.md`.
5. Migrate active tasks and assign stable IDs.
6. Classify old conclusions into findings, decisions, assumptions, and risks.
7. Register source metadata and locations.
8. Reconstruct only important run history that the evidence supports.
9. Build the history index and supersession links.
10. Convert role differences into delta-only overrides.
11. Set the current working set.
12. Run initialization/reconciliation and an independent Critic review.
13. Test a normal task, a history lookup, and a Recorder checkpoint.
14. Retire old generic copies only after the new project reproduces required behavior.

## Verification checklist

- [ ] The project locates the shared system and records its version.
- [ ] No required project-only agent rule was lost.
- [ ] One authoritative global file exists for each generic role.
- [ ] Current state is compact and accurate.
- [ ] Active decisions and findings include provenance.
- [ ] Important prior decisions can be traced through a run to evidence.
- [ ] Old and new records use valid supersession links.
- [ ] A subagent can complete a bounded task from a context packet.
- [ ] Minor edits do not create durable memory.
- [ ] A material checkpoint updates the correct control and history files.

## Do not

- Bulk-delete the old system before comparison.
- Pretend missing historical rationale is known.
- Copy every legacy conversation into active context.
- Turn every past message into a durable record.
- Keep full project copies of global roles after migration unless a platform absolutely requires them and their synchronization policy is documented.
