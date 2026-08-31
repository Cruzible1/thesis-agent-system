# Project Workspace

This folder is designed for a Claude Cowork project using reusable subagents and persistent project files.

## Core Principle

Keep reusable agent behavior separate from project-specific information.

```text
agents/
= how the system works

project_config.md
= what this project is and the rules it follows

state.md
= what is currently true

tasks.md
= what needs to happen

findings.md
= validated conclusions

decisions.md
= approved choices

sources.md
= evidence provenance
```

## Recommended Workflow

1. Connect this whole folder to Claude Cowork.
2. Add the contents of `project_instructions.md` to the Claude Project Instructions.
3. Fill in `project_config.md`.
4. Fill in the initial `state.md`.
5. Use `tasks.md` for current work.
6. Let the Recorder maintain durable project memory.
7. Use project-specific specialists only when needed.
8. Keep detailed working material in `analysis/`.
9. Keep final or client-facing material in `report/`.
10. Keep generated artifacts in `outputs/`.

Do not use the final report as project memory.
