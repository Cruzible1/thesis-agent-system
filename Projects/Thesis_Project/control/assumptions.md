# Assumptions

## ASSUMPTION-001 - Canvas dates belong to the Fall 2026 academic cycle

```yaml
statement: Dates shown without a year in the Canvas screenshot fall in 2026, except the January second-submission deadline, which falls in 2027.
status: active
impact_if_false: high
confidence: high
owner: Fuad Mahamed
created: 2026-08-24
review_by: Verify against the live Canvas assignment pages before each milestone.
originating_task: TASK-001
originating_run: RUN-001
```

**Basis:** The course and presentation materials are explicitly Fall 2026, the screenshot was supplied on 2026-08-24, and the displayed deadlines progress from September through January.

**Used by:** TASK-004 through TASK-012.

**Validation plan:** Open the individual Canvas assignment pages or calendar export and record the full timestamp if any discrepancy appears.

**Outcome:** Pending live-Canvas confirmation.

## ASSUMPTION-002 - Current Thesis_Main deck is the oral-defense artifact

```yaml
statement: The proposal-defense PPTX in Thesis_Main is the current deck intended for the 2026-08-26 oral defense.
status: resolved
impact_if_false: high
confidence: high
owner: Fuad Mahamed
created: 2026-08-24
review_by: Before rehearsal or upload.
originating_task: TASK-001
originating_run: RUN-001
```

**Basis:** It is the newest relevant authoritative artifact, its content matches the reviewed generated deck, it was resaved by Fuad, and the owner directed the initialization to use the other defense-preparation task.

**Used by:** FINDING-002, FINDING-005, DECISION-003, TASK-002.

**Validation plan:** Confirm the filename and upload receipt before the defense.

**Outcome:** Resolved on 2026-08-31 when Fuad confirmed that the proposal defense passed. The assumption no longer affects active work.

## ASSUMPTION-003 - Approved one-year-ahead target can be reproduced

```yaml
statement: The approved firm-year, next-period bankruptcy target can be reconstructed reproducibly from the selected dataset package or its authoritative source documentation without changing the approved dataset decision.
status: active
impact_if_false: high
confidence: medium
owner: Fuad Mahamed
created: 2026-08-24
review_by: Before Sprint 1 EDA and any model fitting.
originating_task: TASK-001
originating_run: RUN-001
```

**Basis:** The dataset README describes the desired next-period target, but the raw CSV label and packaged samples use representations that require reconciliation.

**Used by:** FINDING-003, DECISION-002, DECISION-004, TASK-003.

**Validation plan:** Reproduce the source paper's sample construction or obtain authoritative author code/documentation; document eligibility, censoring, feature year, outcome year, splits, and event counts.

**Outcome:** Pending TASK-003.
