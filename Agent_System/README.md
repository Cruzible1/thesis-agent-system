# Agent System

This directory is the single reusable operating layer shared by projects.

## Runtime path

Start with:

1. `core/START_HERE.md`
2. `core/usage_policy.md`
3. the project manifest and active control files
4. one relevant file from `core/agents/`

Use `core/initialization_prompt.md` only for new-project initialization or deliberate reconstruction.

## Directory map

```text
Agent_System/
├── core/
│   ├── START_HERE.md
│   ├── usage_policy.md
│   ├── model_selection.md
│   ├── initialization_prompt.md
│   └── agents/
├── templates/
├── docs/
├── VERSION.md
└── CHANGELOG.md
```

## Change rules

- Change a global file only when the rule should apply across projects.
- Put project-only role changes in that project's `overrides/` directory.
- Put project-only domain roles in that project's `specialists/` directory.
- Update `VERSION.md` and `CHANGELOG.md` when behavior changes.
- Do not store live project state or outputs in this directory.
