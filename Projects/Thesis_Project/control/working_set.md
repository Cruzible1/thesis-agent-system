# Working Set

This file defines the smallest context subset needed for the current objective.

```yaml
as_of: 2026-08-31
owner: Fuad Mahamed
current_phase: target_and_dataset_validation
current_objective: Complete TASK-003 and establish the validated dataset representation required for official EDA and modelling.
usage_mode: balanced
expires_or_review_on: Completion of TASK-003 or the next material target-construction decision.
```

## Active records

```yaml
tasks:
  - TASK-003
  - TASK-004
findings:
  - FINDING-003
  - FINDING-004
  - FINDING-005
  - FINDING-006
decisions:
  - DECISION-002
  - DECISION-004
assumptions:
  - ASSUMPTION-003
risks:
  - RISK-002
  - RISK-003
  - RISK-004
  - RISK-005
  - RISK-006
sources:
  - SOURCE-001
  - SOURCE-008
  - SOURCE-009
  - SOURCE-013
runs:
  - RUN-002
  - RUN-003
```

## Active files and external locations

- `project_manifest.md` - system and project routing.
- `control/project_config.md` - approved scope, authority, and project rules.
- `control/state.md` - current phase and immediate priorities.
- `C:\Users\fuad1\Desktop\Thesis_Main\AGENTS.md` - living thesis context and approved/current methodology state.
- `C:\Users\fuad1\Desktop\Thesis_Main\Thesis Proposal.pdf` - approved written proposal.
- `C:\Users\fuad1\Desktop\bankruptcy-thesis-capstone\README.md` - reproducible setup and execution guide.
- `C:\Users\fuad1\Desktop\bankruptcy-thesis-capstone\src\exploratory_analysis.py` - reusable diagnostic audit implementation.
- `C:\Users\fuad1\Desktop\bankruptcy-thesis-capstone\notebooks\01_exploratory_analysis.ipynb` - guided exploration notebook.
- `C:\Users\fuad1\Desktop\bankruptcy-thesis-capstone\docs\methodology_decisions.md` - repository-level provisional and approved boundaries.
- `C:\Users\fuad1\Desktop\bankruptcy-thesis-capstone\docs\evidence_conflicts.md` - active dataset and feature conflicts.
- `C:\Users\fuad1\Desktop\bankruptcy-thesis-capstone\reports\checks\week01.json` - course-check evidence.

## Required constraints

- Preserve the approved one-year-ahead prediction question and six-model set unless a superseding decision is explicitly approved.
- Do not use raw `status_label` as the final row-level target or begin modelling before TASK-003 is complete.
- Keep raw and processed data, local paths, generated outputs, models, credentials, and private keys outside Git.
- Treat GitLab `origin` as authoritative; use GitHub `github` only as a passive mirror.
- Keep diagnostic EDA separate from locked thesis results.
- Preserve chronological validation, training-only preprocessing, and the untouched final-test gate.
- Describe feature importance as model behaviour and predictive association, not causality.
- Keep approved evidence, provisional choices, findings, risks, and generated suggestions explicitly separated.

## Known unknowns

- Bankruptcy-year reconstruction and operational declaration definition.
- Exact endpoint-selection, rolling-risk-set, censoring, and eligibility rules.
- Recomputed primary and rolling sample counts.
- Final mapping and scaling treatment for X1-X18 and the primary exclusion of X17.
- Frozen chronological split periods and robustness-grid bounds.

## Explicitly excluded context

- Complete literature collection; open only papers required for the active decision.
- Defense rehearsal files and temporary presentation renders unless the defense chronology is questioned.
- Full raw datasets during ordinary control-layer work.
- Alternative datasets, deep-learning extensions, and superseded orientation drafts unless scope is explicitly reopened.
- Unrelated chats, complete agent catalogues, and full project history.

## History retrieval triggers

- Open `RUN-001` when approved scope, authority, or original dataset selection is questioned.
- Open `RUN-002` when EDA authority, diagnostic boundaries, or the earlier Agent System alignment is questioned.
- Open `RUN-003` when the defense phase transition or capstone-repository routing is questioned.
- Open raw transcripts only when structured records cannot answer a material question.

## Refresh rule

Replace this working set when TASK-003 is completed, a material target rule is approved, or the official EDA phase begins. Keep only the smallest evidence required for the next checkpoint.
