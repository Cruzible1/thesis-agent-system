# Project Manifest

```yaml
project_id: PROJECT-001
project_name: MSc Thesis - Corporate Bankruptcy Prediction Robustness
project_status: active
current_phase: target_and_dataset_validation

agent_system:
  path: C:\\Users\\fuad1\\Desktop\\Workspace_agentsystem&Vault\\Agent_system_project\\Agent_System
  version: 1.0.0
  schema_version: 1

entry_points:
  general: project_instructions.md
  chatgpt_project: CHATGPT_PROJECT_INSTRUCTIONS.md
  claude_project_or_code: CLAUDE.md
  codex: AGENTS.md

control:
  config: control/project_config.md
  state: control/state.md
  working_set: control/working_set.md
  memory_policy: control/memory_policy.md

history_index: history/history_index.md
last_reviewed: 2026-08-31
owner: Fuad Mahamed
```

## Routing notes

- `C:\\Users\\fuad1\\Desktop\\Thesis_Main` is the authoritative thesis source.
- `C:\\Users\\fuad1\\Desktop\\Thesis` contains generated or temporary work unless a stronger source establishes otherwise.
- `C:\\Users\\fuad1\\Desktop\\bankruptcy-thesis-capstone` is the active reproducible code and course workspace. Its GitLab remote is authoritative and its GitHub remote is a passive mirror. It supersedes `bankruptcy-thesis-eda` for active implementation; generated outputs remain diagnostic until the relevant thesis decision is approved.
- The shared Agent System defines generic behavior; this project stores compact thesis-specific memory and provenance.
- Default to Economy mode after initialization. Use Balanced mode for the proposal defense and other material academic deliverables.

## Active specialists

- None.

## Active overrides

- None.
