# Project Configuration

```yaml
project_id: PROJECT-001
name: MSc Thesis - Corporate Bankruptcy Prediction Robustness
purpose: Evaluate whether corporate-bankruptcy model performance, calibration, error behaviour, and feature-importance conclusions remain stable under defensible modelling choices.
owner: Fuad Mahamed
status: active
default_usage_mode: economy
current_material_usage_mode: balanced
```

## Desired outcome

Produce and successfully defend a reproducible MSc Data Science and Society thesis that answers the approved research questions for U.S. publicly traded companies, satisfies all university requirements, and reports predictive and interpretability trade-offs without overstating causality or generalisability.

## In scope

- The supervisor-approved American Bankruptcy Dataset and the firm-year, next-period bankruptcy design described in the approved proposal.
- Regularized Logistic Regression, Decision Tree, Explainable Boosting Machine, Random Forest, XGBoost, and Balanced Random Forest.
- Leakage-safe chronological evaluation using training, validation, and untouched later-period test data.
- Relevant scaling, class weighting, SMOTE, random undersampling, and model-integrated imbalance handling.
- F1, precision, recall, false negatives, PR-AUC, ROC-AUC, confusion matrices, Brier score, calibration, and error analysis.
- Intrinsic explanations, permutation importance, SHAP where appropriate, and feature-ranking stability using Spearman correlation and top-k overlap.
- Robustness across defensible preprocessing, imbalance, seed, and pipeline choices within the available schedule.

## Out of scope unless explicitly approved

- A new prediction algorithm.
- Causal claims about drivers of bankruptcy.
- Universal generalisation to private companies, other countries, or post-2019 regimes.
- Sequence deep-learning models, which require a different unit of analysis, tuning protocol, and explanation framework.
- A second dataset or a full Cartesian product of every model and preprocessing option.
- Promoting generated recommendations or alternative-dataset reports into approved methodology without review.

## Success criteria

- [x] Oral proposal defense completed successfully.
- [ ] Canonical dataset version, target construction, observation eligibility, and feature definitions are reproducible before modelling.
- [ ] Data transformations and resampling are fitted on training data only.
- [ ] At least two models are robustly contrasted on held-out data; the approved six-model design is implemented within a frozen, feasible protocol.
- [ ] Each research question is answered with appropriate uncertainty, calibration, error, and stability evidence.
- [ ] Final thesis contains 7,200-8,800 counted words, with the count reported on page 2.
- [ ] Final thesis contains the required abstract, DSECT statement, methodology flowchart, results, error analysis, discussion, conclusion, references, and technology disclosure.
- [ ] Final deliverables meet the sprint and submission deadlines recorded in `control/tasks.md`.

## Constraints

- Do not modify, rename, move, or delete source evidence in `Thesis_Main` or generated work in `Thesis` during control-layer maintenance unless the user explicitly requests it.
- Treat `Thesis_Main` as authoritative and `Thesis` as generated/temporary unless stronger evidence is recorded.
- Do not use raw `status_label` as the proposed one-year-ahead row target until target construction is reproduced and validated.
- Preserve chronological evaluation and protect final test outcomes from preprocessing, tuning, threshold selection, and model selection.
- Keep facts, findings, decisions, assumptions, risks, proposals, and unknowns distinct.
- Prefer primary academic and official sources for consequential methodological claims.
- Use Europe/Amsterdam for project deadlines unless an official source specifies otherwise.

## Stakeholders and authority

| Stakeholder | Role | Decision authority |
|---|---|---|
| Fuad Mahamed | Student, researcher, and project owner | Day-to-day scope, implementation, records, and acceptance of control-layer updates |
| Samaneh Khoshrou | Thesis supervisor | Research direction, dataset, substantive methodology changes, and academic supervision |
| P. Mavromoustakos Blom | Technical second reader | Proposal-defense and technical review within the academic process |
| DSS evaluating staff / two examiners | Assessment authorities | Proposal pass/fail and final thesis assessment under the official rubric |

## Evidence and data boundaries

- Authoritative thesis sources: `C:\Users\fuad1\Desktop\Thesis_Main`
- Generated/temporary sources: `C:\Users\fuad1\Desktop\Thesis`
- Active reproducible code and course workspace: `C:\Users\fuad1\Desktop\bankruptcy-thesis-capstone`; GitLab `origin` is authoritative and GitHub `github` is a passive mirror. Code is project work, while generated EDA remains diagnostic evidence until the canonical target and dataset representation are validated.
- Durable control records: this `Thesis_Project` folder.
- Selected dataset: anonymized American Bankruptcy Dataset; the local package includes a CC BY 4.0 license, while a non-anonymized version is unavailable under the source-data license.
- Restricted data: do not seek, reconstruct, or disclose non-anonymized company identifiers.
- External research allowed: conditionally, when relevant; record provenance and prefer primary papers, official documentation, or institutional requirements.
- Raw chats are supporting context. User-confirmed statements and designated chats may support records, but do not override primary academic or empirical evidence silently.

## Conventions

```yaml
id_width: 3
id_types:
  task: TASK
  finding: FINDING
  decision: DECISION
  source: SOURCE
  assumption: ASSUMPTION
  risk: RISK
  run: RUN
date_format: YYYY-MM-DD
timezone: Europe/Amsterdam
```

## Acceptance and review

- Material research decisions approved by: Fuad Mahamed and, where academically substantive, Samaneh Khoshrou.
- Proposal defense reviewed by: Samaneh Khoshrou and P. Mavromoustakos Blom under the program process.
- External academic deliverables reviewed according to the DSS rubric and Canvas requirements.
- Definition of done: the requested artifact or milestone is complete, evidence-backed, reproducible in proportion to risk, reviewed by the appropriate authority, and reflected in the compact control state when material.
