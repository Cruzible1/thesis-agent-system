# Project Manifest

```yaml
project_id: PROJECT-001
project_name: <replace with project name>
project_status: planned
current_phase: initialization

agent_system:
  path: <path to shared Agent_System>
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
last_reviewed: YYYY-MM-DD
owner: <owner>
```

## Routing notes

- Replace placeholder paths before initialization.
- The shared Agent System defines generic behavior; this project stores project-specific memory and artifacts.

## Active specialists

- None.

## Active overrides

- None.
