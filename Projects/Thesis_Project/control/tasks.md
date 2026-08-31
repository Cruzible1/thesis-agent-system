# Tasks

## Active

### TASK-003 - Validate target construction and dataset integrity

```yaml
status: in_progress
priority: critical
owner: Fuad Mahamed
parent_task: null
depends_on:
  - TASK-002
created: 2026-08-24
updated: 2026-08-31
due: before TASK-004
originating_run: RUN-001
```

**Objective:** Reproduce the approved one-year-ahead firm-year target and establish an analysis-ready canonical dataset before EDA or modelling.

**Acceptance criteria:**

- [ ] Dataset repository/version, download provenance, hash, row count, company count, and feature schema recorded.
- [ ] Feature year, outcome year, censoring, observation eligibility, and chronological splits documented.
- [ ] Positive event counts independently verified for each split.
- [ ] The 8,262-versus-8,971 company discrepancy reconciled or transparently bounded.
- [ ] X14/X17 duplication investigated and a defensible treatment pre-specified.
- [ ] No model uses raw `status_label` without validated target construction.

**Result:** A reproducible diagnostic audit now exists in `C:\Users\fuad1\Desktop\bankruptcy-thesis-capstone` and confirms the recorded label, company-count, overlap, and duplicate-feature issues. The canonical target, eligibility rules, provenance reconciliation, scaling treatment, and final feature dictionary remain pending. Pre-modelling blocker.

### TASK-004 - Sprint 1: Exploratory Data Analysis

```yaml
status: planned
priority: high
owner: Fuad Mahamed
parent_task: null
depends_on:
  - TASK-003
created: 2026-08-24
updated: 2026-08-25
due: 2026-09-07T08:00:00+02:00
originating_run: RUN-001
```

**Objective:** Complete the official Sprint 1 EDA on the validated dataset representation.

**Acceptance criteria:** Dataset structure, class prevalence, temporal distribution, feature distributions, questionable values, correlations/duplicates, industry variables, and leakage risks are documented reproducibly.

**Result:** A reusable pre-validation audit, guided exploration notebook, tests, and course-ready code workspace exist in `bankruptcy-thesis-capstone`, but official Sprint 1 EDA remains pending the validated dataset representation from TASK-003.

### TASK-005 - Sprint 2: Refined methodology

```yaml
status: planned
priority: high
owner: Fuad Mahamed
parent_task: null
depends_on:
  - TASK-004
created: 2026-08-24
updated: 2026-08-24
due: 2026-10-05T08:00:00+02:00
originating_run: RUN-001
```

**Objective:** Freeze a leakage-safe, feasible, reproducible methodology that operationalizes the approved proposal.

**Acceptance criteria:** Pipeline matrix, tuning budgets, seeds, validation metric, threshold rule, calibration plan, uncertainty method, top-k values, interpretability protocol, and final-test gate are pre-specified.

**Result:** Pending.

### TASK-006 - Sprint 3: Interim modelling pipeline

```yaml
status: planned
priority: high
owner: Fuad Mahamed
parent_task: null
depends_on:
  - TASK-005
created: 2026-08-24
updated: 2026-08-24
due: 2026-10-19T08:00:00+02:00
originating_run: RUN-001
```

**Objective:** Implement reproducible baseline and selected interim modelling pipelines without using final test outcomes for selection.

**Acceptance criteria:** Pipelines run end to end, preprocessing/resampling is training-only, configurations are versioned, and baseline validation outputs are reproducible.

**Result:** Pending.

### TASK-007 - Sprint 4: Refined modelling pipeline

```yaml
status: planned
priority: high
owner: Fuad Mahamed
parent_task: null
depends_on:
  - TASK-006
created: 2026-08-24
updated: 2026-08-24
due: 2026-11-02T08:00:00+01:00
originating_run: RUN-001
```

**Objective:** Finalize the approved model comparisons, calibration/threshold procedure, and locked evaluation workflow.

**Acceptance criteria:** Hyperparameters and threshold are selected without test leakage; the final protocol is frozen before test evaluation.

**Result:** Pending.

### TASK-008 - Sprint 5: Ethics

```yaml
status: planned
priority: high
owner: Fuad Mahamed
parent_task: null
depends_on:
  - TASK-007
created: 2026-08-24
updated: 2026-08-24
due: 2026-11-16T08:00:00+01:00
available_from: 2026-09-14T00:00:00+02:00
originating_run: RUN-001
```

**Objective:** Complete the ethics, societal-impact, dataset-bias, and DSECT-related work required for the thesis.

**Acceptance criteria:** Data ownership/licensing, representation limits, ethical risks, technology/AI use, code provenance, and non-causal interpretation are documented.

**Result:** Pending.

### TASK-009 - Sprint 6: Codebase

```yaml
status: planned
priority: high
owner: Fuad Mahamed
parent_task: null
depends_on:
  - TASK-007
created: 2026-08-24
updated: 2026-08-24
due: 2026-11-30T08:00:00+01:00
available_from: 2026-10-26T00:00:00+01:00
originating_run: RUN-001
```

**Objective:** Deliver a documented, reproducible thesis codebase.

**Acceptance criteria:** Environment, dependencies, configuration, data boundaries, pipeline execution, tests/checks, random seeds, and output reproduction are documented.

**Result:** Pending.

### TASK-010 - Sprint 7: Results interpretation and oral check

```yaml
status: planned
priority: high
owner: Fuad Mahamed
parent_task: null
depends_on:
  - TASK-007
  - TASK-008
  - TASK-009
created: 2026-08-24
updated: 2026-08-24
due: 2026-12-04T08:00:00+01:00
available_from: 2026-11-16T00:00:00+01:00
originating_run: RUN-001
```

**Objective:** Interpret final results against the RQs, literature, uncertainty, limitations, and societal relevance; complete the oral check.

**Acceptance criteria:** Results answer all RQs, avoid causal or universal claims, include error and stability analysis, and are defensible orally.

**Result:** Pending.

### TASK-011 - First thesis submission opportunity

```yaml
status: planned
priority: critical
owner: Fuad Mahamed
parent_task: null
depends_on:
  - TASK-010
created: 2026-08-24
updated: 2026-08-24
due: 2026-12-07T08:00:00+01:00
available_from: 2026-11-30T00:00:00+01:00
originating_run: RUN-001
```

**Objective:** Submit the complete first-opportunity thesis deliverable.

**Acceptance criteria:** Thesis meets the 7,200-8,800 word range, page-2 count, abstract, DSECT, flowchart, model comparison, error analysis, discussion, citations, formatting, and submission checks.

**Result:** Pending.

### TASK-012 - Second thesis submission opportunity

```yaml
status: planned
priority: conditional
owner: Fuad Mahamed
parent_task: null
depends_on:
  - TASK-011
created: 2026-08-24
updated: 2026-08-24
due: 2027-01-11T08:00:00+01:00
available_from: 2026-12-23T00:00:00+01:00
originating_run: RUN-001
```

**Objective:** Use the second submission opportunity only if required or deliberately chosen under university rules.

**Acceptance criteria:** Any resubmission decision accounts for the rule that the latest grade stands and addresses all examiner feedback.

**Result:** Conditional; not currently active work.

## Completed index

| Task | Completed | Result | Run/artifacts |
|---|---|---|---|
| TASK-001 - Initialize project baseline | 2026-08-24 | Approved baseline reconstructed, criticized, confirmed, and persisted | RUN-001; project manifest; control records; Canvas screenshot source |
| TASK-002 - Complete oral proposal defense | 2026-08-31 | Proposal defense passed; follow-up priorities are proper XAI, scientific contribution, and a precisely defined experimental setting | RUN-003; SOURCE-013; FINDING-006 |
