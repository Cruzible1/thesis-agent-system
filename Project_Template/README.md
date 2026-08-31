# Project Template

Copy this entire directory for each project. Rename the copy, then configure it; do not edit this master template with live project data.

## Setup checklist

- [ ] Set project identity, status, paths, and active phase in `project_manifest.md`.
- [ ] Complete `control/project_config.md`.
- [ ] Customize the retention fields in `control/memory_policy.md`.
- [ ] Confirm the shared Agent System version and path.
- [ ] Configure the platform entry point: `CHATGPT_PROJECT_INSTRUCTIONS.md`, `CLAUDE.md`, `AGENTS.md`, or the general `project_instructions.md`.
- [ ] Add project-only role differences to `overrides/`.
- [ ] Add genuinely project-specific roles to `specialists/`.
- [ ] Run the shared `core/initialization_prompt.md` once.
- [ ] Review proposed facts, findings, assumptions, risks, and decisions.
- [ ] Establish the first `control/state.md` and `control/working_set.md`.

## Default read path

```text
project_manifest.md
-> control/project_config.md
-> control/state.md
-> control/working_set.md
-> one relevant global role
-> referenced durable records/evidence/history only
```

## Platform entry points

| Platform | Entry point | Setup |
|---|---|---|
| General chat or workspace | `project_instructions.md` | Use as the platform's project instructions. |
| ChatGPT Project | `CHATGPT_PROJECT_INSTRUCTIONS.md` | Paste into the ChatGPT Project instructions field. |
| Claude Project | `CLAUDE.md` | Paste into **Set project instructions**. |
| Claude Code | `CLAUDE.md` | Keep at the project root for automatic loading. |
| Codex or repository-native environment | `AGENTS.md` | Keep at the project root. |

Platform entry points adapt file loading, memory, tools, and agent availability. Shared behavior remains canonical in the Agent System and the platform-neutral project instructions.

## Directory map

| Directory | Purpose |
|---|---|
| `control/` | Current state and durable project records |
| `history/` | Indexed material runs and superseded history |
| `context_packets/` | Bounded subagent tasks and structured returns |
| `overrides/` | Delta-only changes to global roles |
| `specialists/` | Unique project domain roles |
| `working/` | Disposable intermediate work |
| `analysis/` | Detailed reasoning worth retaining |
| `data/` | Source inputs and datasets |
| `outputs/` | Generated deliverables |
| `report/` | Report drafts and final reports |
| `archive/` | Inactive non-reasoning artifacts |

`history/` is not forgotten material. It is preserved material that is retrieved when a task needs rationale, chronology, provenance, or conflict resolution.
