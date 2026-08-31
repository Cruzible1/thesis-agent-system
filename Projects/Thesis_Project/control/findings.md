# Findings

Add only proposed or validated conclusions that materially affect future work.

## FINDING-001 - Latest written proposal is identified and approved

```yaml
status: validated
date: 2026-08-24
confidence: high
originating_agent: orchestrator
originating_task: TASK-001
originating_run: RUN-001
supersedes: []
superseded_by: null
```

**Finding:** `Thesis Proposal Draft v5.docx` and the byte-identical final PDF copies represent the latest written proposal, and the proposal has passed/been approved.

**Evidence/basis:** SOURCE-001, SOURCE-002, SOURCE-007, SOURCE-011.

**Assumptions:** None.

**Reasoning summary:** The v5 DOCX was modified immediately before the PDF was created, normalized content matches at 99.91%, the two final PDFs have the same hash, and the owner confirmed approval both in the designated defense task and during initialization.

**Contradictions/limitations:** No formal university approval document is stored locally; the approval fact rests on repeated direct owner confirmation.

**Implications:** Earlier proposal drafts and orientation documents are superseded evidence. The defense should clarify the approved design rather than reopen it without a recorded decision.

## FINDING-002 - Current phase is oral proposal defense

```yaml
status: superseded
date: 2026-08-24
confidence: high
originating_agent: orchestrator
originating_task: TASK-001
originating_run: RUN-001
supersedes: []
superseded_by: FINDING-006
```

**Finding:** The project is in proposal-defense preparation. The oral defense is due on 2026-08-26, while empirical thesis modelling is not evidenced in the inventoried locations.

**Evidence/basis:** SOURCE-003, SOURCE-007, SOURCE-010, SOURCE-011.

**Assumptions:** ASSUMPTION-002.

**Reasoning summary:** The owner stated that the defense is in two days on 2026-08-24. The designated task records the completed proposal critique, 10-slide deck, speaker notes, defense guide, and submission-readiness review. Existing analysis scripts only load CSV files and contain no modelling results.

**Contradictions/limitations:** Exact defense time, location, and deck-upload status remain unknown.

**Implications:** TASK-002 is the immediate priority. Dataset reconstruction follows immediately after the defense.

**Supersession:** FINDING-006 replaces this phase snapshot after Fuad confirmed that the proposal defense passed.

## FINDING-003 - Raw CSV label does not directly implement the approved target

```yaml
status: validated
date: 2026-08-24
confidence: high
originating_agent: analyst
originating_task: TASK-001
originating_run: RUN-001
supersedes: []
superseded_by: null
```

**Finding:** The raw public CSV cannot safely be treated as an analysis-ready one-year-ahead firm-year target using `status_label` directly.

**Evidence/basis:** SOURCE-001, SOURCE-008.

**Assumptions:** ASSUMPTION-003.

**Reasoning summary:** The approved proposal defines a firm-year observation predicting bankruptcy in the following period. In the CSV, all 5,220 historical rows belonging to 609 failed companies carry `failed`, and no company has both alive and failed rows. The packaged paper data uses another company-level multi-year representation.

**Contradictions/limitations:** The README says the fiscal year before filing is labelled for next-year bankruptcy, so the intended construction may exist in unavailable code or documentation.

**Implications:** TASK-003 is a pre-modelling blocker. Using the raw label directly risks target leakage and invalid conclusions.

## FINDING-004 - Local dataset version has material integrity discrepancies

```yaml
status: validated
date: 2026-08-24
confidence: high
originating_agent: analyst
originating_task: TASK-001
originating_run: RUN-001
supersedes: []
superseded_by: null
```

**Finding:** The selected local CSV contains 78,682 rows and 8,971 unique companies rather than the documented 8,262, and X14 equals X17 in every row despite different feature definitions.

**Evidence/basis:** SOURCE-001, SOURCE-008.

**Assumptions:** None.

**Reasoning summary:** A selected-column audit independently verified row/company counts, class labels, and exact X14/X17 equality. The CSV and generated copy share the same hash, so the discrepancy is not caused by a copy error between thesis folders.

**Contradictions/limitations:** The cause is unknown; it may reflect dataset versioning, anonymization, documentation, or construction differences.

**Implications:** Record exact provenance, reconcile the company count, and resolve or group/remove the duplicate feature before feature selection or interpretability analysis.

## FINDING-005 - Defense materials operationalize but do not automatically amend the proposal

```yaml
status: validated
date: 2026-08-24
confidence: high
originating_agent: integrator
originating_task: TASK-001
originating_run: RUN-001
supersedes: []
superseded_by: null
```

**Finding:** The current deck responds to all four post-approval supervisor comments and adds useful operational detail, but some refinements exceed what is explicit in the written proposal.

**Evidence/basis:** SOURCE-001, SOURCE-003, SOURCE-007, SOURCE-010, SOURCE-011.

**Assumptions:** ASSUMPTION-002.

**Reasoning summary:** The deck clarifies scientific contribution, the reliability test set and measures, interpretability rationale, and deep-learning exclusion. It also adds clustered intervals, calibration slope/intercept, prevalence-relative Brier evaluation, common permutation importance, fixed top-k values, and staged pipelines.

**Contradictions/limitations:** The supervisor feedback is confirmed, but each added implementation detail is not separately evidenced as supervisor-approved.

**Implications:** Use the refinements for defense and as candidates for Sprint 2 protocol freezing; do not silently treat every detail as a final approved method.

## FINDING-006 - Proposal defense passed and implementation phase began

```yaml
status: validated
date: 2026-08-31
confidence: high
originating_agent: recorder
originating_task: TASK-003
originating_run: RUN-003
supersedes:
  - FINDING-002
superseded_by: null
```

**Finding:** The proposal defense passed. The active phase is now target and dataset validation, with `TASK-003` as the pre-modelling priority and `TASK-004` dependent on its completion.

**Evidence/basis:** SOURCE-013 and Fuad's maintained thesis context in `C:\Users\fuad1\Desktop\Thesis_Main\AGENTS.md`.

**Assumptions:** None.

**Reasoning summary:** Fuad directly confirmed the defense result and established `bankruptcy-thesis-capstone` as the active course and implementation repository. The current diagnostic EDA is reproducible, but the target, eligibility, censoring, scaling, and final feature definitions are not yet frozen.

**Contradictions/limitations:** No formal defense-result document is stored in the control folder; the pass result rests on direct owner confirmation. Existing EDA output remains diagnostic rather than locked thesis evidence.

**Implications:** Close TASK-002 and RISK-001, make TASK-003 active, refresh the working set, and prevent modelling until DECISION-004 is satisfied.
