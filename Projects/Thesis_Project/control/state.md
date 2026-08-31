# Current State

Keep this file compact. It is a current snapshot, not a chronological log.

```yaml
as_of: 2026-08-31
phase: target_and_dataset_validation
status: active
current_objective: Freeze the estimand, reconstruct the one-year-ahead bankruptcy target, and establish an auditable analysis-ready sample before modelling.

active_tasks:
  - TASK-003
  - TASK-004
active_findings:
  - FINDING-001
  - FINDING-003
  - FINDING-004
  - FINDING-005
  - FINDING-006
active_decisions:
  - DECISION-001
  - DECISION-002
  - DECISION-003
  - DECISION-004
critical_assumptions:
  - ASSUMPTION-001
  - ASSUMPTION-003
critical_risks:
  - RISK-002
  - RISK-003
  - RISK-004
  - RISK-005
  - RISK-006
material_unknowns:
  - Operational definition and source of the bankruptcy declaration year.
  - Final inclusion, exclusion, censoring, and endpoint-selection rules.
  - Recomputed endpoint and rolling-sample counts after target reconstruction.
  - Final resolution of the 8,262-versus-8,971 company discrepancy, feature mapping, scaling, and X14/X17 duplication.

next_checkpoint: Complete TASK-003 before official Sprint 1 EDA or any model fitting.
last_material_run: RUN-003
```

## Current summary

The proposal defense passed. The active implementation and course repository is now `C:\Users\fuad1\Desktop\bankruptcy-thesis-capstone`, with Tilburg GitLab as `origin` and GitHub as a passive mirror. Its week-one course checker passes all active gates, and it contains the reusable diagnostic EDA, notebook, tests, documentation, and GenAI record.

The diagnostic audit supports target and dataset investigation but does not validate the canonical one-year-ahead target or constitute locked thesis results. DECISION-004 remains the pre-modelling gate. The immediate scientific priority is to define the estimand and eligibility rules, reconstruct the target, recompute sample counts, and freeze the feature and scaling treatment.

## Immediate next actions

1. Write the final estimand and prediction-setting paragraph.
2. Establish and document the bankruptcy-year reconstruction rule plus inclusion, exclusion, and censoring rules.
3. Generate and audit `bankruptcy_next_year`; recompute company, row, positive-case, and chronological split counts.
4. Complete the feature dictionary, resolve scaling, and implement the approved primary exclusion of X17 with an 18-feature sensitivity specification.
5. Freeze the preprocessing, robustness, metric, threshold, XAI, and explanation-stability protocol before viewing final test results.

## Blockers

- Pre-modelling blocker: the raw CSV's `status_label` does not directly implement the approved one-year-ahead firm-year target.
- Official Sprint 1 EDA remains dependent on the validated dataset representation from TASK-003.
