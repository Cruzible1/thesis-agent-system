# Risks

## RISK-001 - Proposal-defense readiness and logistics

```yaml
status: closed
probability: medium
impact: high
owner: Fuad Mahamed
created: 2026-08-24
review_by: 2026-08-26
originating_task: TASK-001
originating_run: RUN-001
```

**Risk:** The oral defense is in two days, while exact logistics and successful deck upload are not recorded; a preventable administrative or rehearsal failure could jeopardize the presentation.

**Indicators/triggers:** Missing time/location/link, no upload receipt, delivery exceeds 12 minutes, or weak answers to the four supervisor comments.

**Mitigation:** Complete TASK-002; verify logistics and file, rehearse with the defense guide, and keep answers concise.

**Contingency:** Contact the supervisor/course team immediately and keep the authoritative PPTX plus a PDF fallback available.

**Related records:** SOURCE-003, SOURCE-005, SOURCE-007, SOURCE-011, SOURCE-013, DECISION-003, TASK-002, FINDING-006.

**Outcome:** Closed on 2026-08-31 after Fuad confirmed that the proposal defense passed.

## RISK-002 - Target leakage or mislabelling

```yaml
status: open
probability: high
impact: high
owner: Fuad Mahamed
created: 2026-08-24
review_by: Before Sprint 1 EDA and model fitting
originating_task: TASK-001
originating_run: RUN-001
```

**Risk:** Using raw `status_label` directly may label all historical rows of eventually failed firms as positive, producing scientifically invalid performance and explanations.

**Indicators/triggers:** No company has mixed status in the raw CSV; event counts greatly exceed failed-company counts; target construction cannot be traced to source code.

**Mitigation:** Complete TASK-003 and enforce DECISION-004 before modelling.

**Contingency:** Reconstruct the target from authoritative filing/event timing or seek supervisor guidance if source documentation is insufficient.

**Related records:** FINDING-003, ASSUMPTION-003, DECISION-004, SOURCE-008, TASK-003.

## RISK-003 - Dataset-version and duplicate-feature integrity

```yaml
status: open
probability: high
impact: high
owner: Fuad Mahamed
created: 2026-08-24
review_by: Before feature selection or interpretability analysis
originating_task: TASK-001
originating_run: RUN-001
```

**Risk:** The 8,262-versus-8,971 company discrepancy and exact X14/X17 duplication may make the analysis irreproducible and distort coefficients, feature selection, permutation importance, and SHAP rankings.

**Indicators/triggers:** Counts differ from the paper/README or duplicate predictors persist after the canonical version is established.

**Mitigation:** TASK-003 must record provenance/hash, reconcile counts, and pre-specify correction, removal, or grouped interpretation of duplicate variables.

**Contingency:** Report the discrepancy transparently and use a documented defensible feature treatment approved during refined-methodology review.

**Related records:** FINDING-004, DECISION-004, SOURCE-008, TASK-003, TASK-005.

## RISK-004 - Experimental scope exceeds the available schedule

```yaml
status: monitoring
probability: medium
impact: high
owner: Fuad Mahamed
created: 2026-08-24
review_by: Sprint 2 refined methodology, 2026-10-05
originating_task: TASK-001
originating_run: RUN-001
```

**Risk:** Crossing six models with all preprocessing, imbalance, feature, threshold, calibration, seed, and explanation options could produce hundreds of pipelines and weaken the scientific story.

**Indicators/triggers:** Unbounded grids, repeated protocol changes, missed sprint dates, or results organized as a leaderboard rather than robustness evidence.

**Mitigation:** Freeze a staged set of scientifically compatible pipelines in TASK-005; cut optional feature selection, ad hoc ratios, broad SMOTE, extra algorithms, deep learning, or a second dataset first.

**Contingency:** Preserve target validity, leakage prevention, chronological evaluation, uncertainty, and the common stability analysis; reduce breadth elsewhere.

**Related records:** DECISION-002, DECISION-003, SOURCE-010, TASK-005.

## RISK-005 - Repeated-company dependence and overstated uncertainty

```yaml
status: open
probability: high
impact: medium
owner: Fuad Mahamed
created: 2026-08-24
review_by: Before final evaluation protocol is frozen
originating_task: TASK-001
originating_run: RUN-001
```

**Risk:** Treating firm-year rows as independent may produce confidence intervals and comparisons that are too certain.

**Indicators/triggers:** Ordinary row bootstrap, no firm clustering, or claims of external validation from a temporal split in the same company population.

**Mitigation:** Evaluate company-clustered resampling or another defensible dependence-aware method in TASK-005 and label the design temporal internal validation.

**Contingency:** Narrow claims and report dependence as a limitation if event counts do not support the planned uncertainty analysis.

**Related records:** FINDING-005, SOURCE-003, SOURCE-010, TASK-005.

## RISK-006 - Deadline slippage across dependent sprints

```yaml
status: monitoring
probability: medium
impact: high
owner: Fuad Mahamed
created: 2026-08-24
review_by: At every sprint checkpoint
originating_task: TASK-001
originating_run: RUN-001
```

**Risk:** Delays in target reconstruction or methodology freezing could cascade through modelling, ethics, codebase, interpretation, and final submission deadlines.

**Indicators/triggers:** TASK-003 incomplete near 2026-09-07, missed sprint delivery, or protocol changes after test evaluation.

**Mitigation:** Track TASK-004 through TASK-011 as hard dependencies, refresh state at each sprint, and preserve a limited pipeline matrix.

**Contingency:** Cut optional analyses according to RISK-004 while protecting thesis validity and the first-submission deadline.

**Related records:** SOURCE-009, ASSUMPTION-001, TASK-003 through TASK-011.

## RISK-007 - Authority drift from generated or superseded evidence

```yaml
status: mitigated
probability: low
impact: medium
owner: recorder
created: 2026-08-24
review_by: At each material decision
originating_task: TASK-001
originating_run: RUN-001
```

**Risk:** Generated critiques, older drafts, alternative-dataset reports, or chat summaries could be mistaken for approved research decisions.

**Indicators/triggers:** A control record cites only generated material for an approval claim or contradicts the approved proposal without supersession.

**Mitigation:** Apply DECISION-001 and the project-specific memory policy; record authority and limitations for every material source.

**Contingency:** Reclassify unsupported records as proposals, retrieve primary evidence, and create a superseding decision rather than rewriting history.

**Related records:** DECISION-001, SOURCE-006, SOURCE-010, SOURCE-012, control/memory_policy.md.
