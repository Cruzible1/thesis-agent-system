# Decisions

Record approved or explicitly proposed choices with their rationale and provenance.

## DECISION-001 - Use Thesis_Project and preserve thesis source boundaries

```yaml
status: approved
date: 2026-08-24
decision_owner: Fuad Mahamed
confidence: high
originating_task: TASK-001
originating_run: RUN-001
supersedes: []
superseded_by: null
review_trigger: none
```

**Decision:** Use `Projects\Thesis_Project` as the durable control folder. Treat `Thesis_Main` as the authoritative thesis source and `Thesis` as generated/temporary unless stronger evidence is recorded.

**Rationale:** The owner explicitly confirmed the destination and source hierarchy during initialization.

**Evidence and findings:** SOURCE-011.

**Assumptions:** None.

**Alternatives considered:**

| Alternative | Why not selected |
|---|---|
| `Thesis_Project_Control` | The supplied path did not exist, and the owner confirmed `Thesis_Project`. |
| Treat both thesis folders as equally authoritative | Rejected by the owner's explicit evidence boundary. |

**Consequences and risks:** RISK-007.

**Verification/review:** Confirmed directly by Fuad Mahamed after the initialization brief.

## DECISION-002 - Approved thesis research design

```yaml
status: approved
date: 2026-08-24
decision_owner: Fuad Mahamed and Samaneh Khoshrou
confidence: high
originating_task: TASK-001
originating_run: RUN-001
supersedes: []
superseded_by: null
review_trigger: material evidence that requires a substantive scope or dataset change
```

**Decision:** Use the American Bankruptcy Dataset in the firm-year, next-period design described by the approved proposal to answer the three approved research questions with the six proposed models.

**Rationale:** The written proposal clearly commits to this design; the owner confirmed that the proposal passed and that the dataset/design was approved by the supervisor.

**Evidence and findings:** SOURCE-001, SOURCE-007, SOURCE-008, SOURCE-011, FINDING-001.

**Assumptions:** ASSUMPTION-003.

**Alternatives considered:**

| Alternative | Why not selected |
|---|---|
| Consumer-credit default or Bank Marketing | Superseded earlier topics with weaker alignment to firm-level bankruptcy. |
| Taiwanese Bankruptcy Prediction | Retained only as a possible future replication; not selected in the approved proposal. |
| Polish Companies Bankruptcy | Retained only as an alternative; not selected in the approved proposal. |
| Raw SEC/EDGAR, ECL/WRDS-Compustat, Orbis | Higher access or data-engineering burden and not adopted in the approved proposal. |

**Consequences and risks:** RISK-002, RISK-003, RISK-004, RISK-005.

**Verification/review:** Independent Critic accepted the decision authority after the owner's confirmation but required target and version validation before modelling.

## DECISION-003 - Use post-approval feedback to strengthen the defense

```yaml
status: approved
date: 2026-08-24
decision_owner: Fuad Mahamed
confidence: high
originating_task: TASK-001
originating_run: RUN-001
supersedes: []
superseded_by: null
review_trigger: after oral defense and during Sprint 2 methodology freeze
```

**Decision:** Preserve the approved proposal while using the four post-approval supervisor comments to clarify the scientific contribution, reliability dataset/measures, interpretability choices, and literature-based exclusion of sequence deep learning.

**Rationale:** The comments were made after proposal approval and were explicitly supplied for the defense. The current deck and guide address each comment without replacing the approved RQs.

**Evidence and findings:** SOURCE-003, SOURCE-007, SOURCE-010, SOURCE-011, FINDING-005.

**Assumptions:** ASSUMPTION-002.

**Alternatives considered:**

| Alternative | Why not selected |
|---|---|
| Rewrite the approved proposal before defense | Unnecessary and too risky given the two-day deadline. |
| Ignore the comments because the proposal passed | Would weaken the oral defense and fail to address known reviewer concerns. |

**Consequences and risks:** RISK-001, RISK-004.

**Verification/review:** The designated defense task reviewed all proposal pages, the presentation rubric, every slide, notes, and rendering; it concluded that the deck was ready to submit.

## DECISION-004 - Validate data construction before modelling

```yaml
status: approved
date: 2026-08-24
decision_owner: Fuad Mahamed
confidence: high
originating_task: TASK-001
originating_run: RUN-001
supersedes: []
superseded_by: null
review_trigger: completion of TASK-003
```

**Decision:** Do not fit thesis models using the raw CSV label until the canonical one-year-ahead target, sample eligibility, dataset version, and duplicate-feature handling are documented and validated.

**Rationale:** The selected dataset is approved, but its local raw representation conflicts with the approved prediction task and source documentation. Validation protects the approved design rather than changing it.

**Evidence and findings:** SOURCE-001, SOURCE-008, FINDING-003, FINDING-004.

**Assumptions:** ASSUMPTION-003.

**Alternatives considered:**

| Alternative | Why not selected |
|---|---|
| Use `status_label` directly | Creates a severe risk of learning eventual company failure from all historical rows. |
| Switch datasets immediately | Would reopen the supervisor-approved design before exhausting reconciliation with source documentation. |

**Consequences and risks:** RISK-002, RISK-003.

**Verification/review:** Required by the initialization Critic and accepted as a pre-modelling gate.

Never overwrite a changed decision. Create a replacement and preserve supersession links.
