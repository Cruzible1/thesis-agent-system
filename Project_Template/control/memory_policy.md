# Memory Policy

## Persistence test

Persist an item only if losing it tomorrow would materially affect future reasoning, execution, scope, risk, accountability, or reconstruction.

Persist when the item:

- changes current state, phase, scope, constraints, priority, or acceptance criteria;
- is a validated finding or approved/rejected/reversed decision;
- is a material assumption, risk, or resolved unknown;
- changes a major task or dependency;
- provides important provenance for a conclusion or deliverable.

Usually do not persist:

- grammar, formatting, or minor wording edits;
- routine activity and tool-call logs;
- disposable intermediate calculations;
- exploratory ideas not adopted;
- duplicated summaries;
- drafts or failed attempts with no diagnostic value;
- tiny completed tasks that do not change future work.

## Storage zones

| Zone | Content | Retention |
|---|---|---|
| `control/` | Compact state and durable records | Active and maintained |
| `working/` | Scratch and temporary outputs | Clean at checkpoints |
| `analysis/` | Detailed reasoning worth retaining | Retain while relevant |
| `history/runs/` | Significant workflow summaries | Durable |
| `history/transcripts/` | Optional raw visible sessions | Audit-driven only |
| `history/superseded/` | Replaced records with historical value | Durable |
| `data/` | Inputs | Per data policy |
| `outputs/`, `report/` | Deliverables | Per project needs |
| `archive/` | Inactive artifacts | Periodic review |

## Significant-run threshold

Create a run log only when work changes a material finding, decision, assumption, risk, phase, scope, significant deliverable, multi-agent synthesis, or costly-to-reconstruct result.

## Recorder checkpoint

Batch related memory candidates, remove temporary/duplicate/unapproved items, update only affected records, link evidence and origin IDs, and report what was and was not persisted.

## Supersession

Never silently replace a material record. Mark status, link old and new records in both directions, and record the triggering evidence/run.

## Project-specific retention

```yaml
working_review_frequency: at each material checkpoint
transcript_retention: material_sessions
archive_review_frequency: at each phase close
regulated_retention_rules: none
```
