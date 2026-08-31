# Project Manifest

```yaml
project_id: PROJECT-<ID>
project_name: <name>
project_status: <planned|active|paused|completed|archived>
current_phase: <phase>

agent_system:
  path: <absolute, workspace-relative, or documented logical path>
  version: 1.0.0
  schema_version: 1

entry_points:
  general: project_instructions.md
  codex: AGENTS.md

control:
  config: control/project_config.md
  state: control/state.md
  working_set: control/working_set.md
  memory_policy: control/memory_policy.md

history_index: history/history_index.md
last_reviewed: YYYY-MM-DD
owner: <owner>
```

## Routing notes

- <Project-specific location or access note that every agent needs.>

## Active specialists

- None.

## Active overrides

- None.
