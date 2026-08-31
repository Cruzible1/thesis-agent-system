# One-Way Repository Synchronization Policy

## Purpose

This repository is the reviewed history copy of the agent system. The active working source remains:

```text
C:\Users\fuad1\Desktop\Workspace_agentsystem&Vault\Agent_system_project
```

The local Git clone is:

```text
C:\Users\fuad1\Desktop\Workspace_agentsystem&Vault\towards-per-agent-system
```

Synchronization is one-way: working source to history repository.

## Mandatory trigger

Synchronize during the same work session whenever a material change affects any core principle, including:

- agent roles, responsibilities, routing, or execution boundaries;
- architecture or platform-adapter behavior;
- initialization or context-loading behavior;
- usage, memory, evidence, provenance, or model-selection policy;
- approval, safety, persistence, or stop conditions;
- canonical templates or project structure;
- the approved Thesis Project control records.

Minor spelling or formatting-only changes may be synchronized with the next material update.

## Approved scope

Only these paths may be synchronized:

```text
Agent_System
Project_Template
Archive
Projects/Thesis_Project
```

All other projects are outside the repository's approved scope.

## Required procedure

From the repository root, preview the proposed synchronization:

```powershell
.\tools\sync-from-source.ps1
```

Review the preview. If it contains only intended changes, apply it:

```powershell
.\tools\sync-from-source.ps1 -Apply
```

Then review the Git changes before committing:

```powershell
git status
git diff --stat
git diff
```

For a material core change, also update `Agent_System/CHANGELOG.md` and update `Agent_System/VERSION.md` when the change warrants a new version.

Commit and push only after review. The synchronization helper must never commit or push automatically.

## Safety boundaries

- The helper never writes to or deletes from the working source.
- Applying synchronization may remove stale files only inside the four approved destination paths so the history copy matches the working source.
- Secrets, credentials, private keys, local environment files, caches, and nested Git metadata are excluded.
- Other project folders must never be added merely because they exist in the working source.
- If either root path changes, update and review the helper before running it.
