# Memory Policy

## Purpose

Keep durable project memory useful by recording material state changes rather than every activity.

## Persistence test

Persist an item only if losing it tomorrow would materially affect future reasoning, execution, scope, risk, accountability, or reconstruction.

Persist when the item:

- changes current project state or phase;
- changes scope, constraints, priorities, or acceptance criteria;
- is a validated finding or confirmed fact needed later;
- is an approved, rejected, reversed, or superseded decision;
- is a material assumption, risk, or resolved unknown;
- changes a major task or dependency;
- supplies provenance for an important conclusion or deliverable.

Usually do not persist:

- grammar, formatting, or minor wording edits;
- routine tool calls and status chatter;
- disposable intermediate calculations;
- exploratory ideas not adopted;
- duplicated summaries;
- drafts and failed attempts with no future diagnostic value;
- tiny completed tasks that do not change future work.

## Storage zones

| Zone | Content | Retention |
|---|---|---|
| `control/` | Compact current state and durable records | Active and maintained |
| `working/` | Scratch work and temporary outputs | Clean at checkpoints |
| `analysis/` | Detailed reasoning worth retaining | Retain while relevant |
| `history/runs/` | Material workflow summaries and provenance | Durable |
| `history/transcripts/` | Optional raw user-visible sessions | Only when audit value justifies |
| `history/superseded/` | Replaced records with historical value | Durable |
| `data/` | Source inputs | Per data policy |
| `outputs/` and `report/` | Deliverables | Per project needs |
| `archive/` | Inactive non-reasoning artifacts | Periodic review |

## Recorder checkpoint

At a meaningful checkpoint:

1. collect candidate changes;
2. remove temporary, duplicate, and unapproved items;
3. update only affected durable records;
4. link origins and evidence;
5. update state and working set if the current snapshot changed;
6. create a run log only if the run meets the significance threshold;
7. report persisted and rejected candidates.

## Significant-run threshold

Create a run log when the work creates or changes a material finding, decision, assumption, risk, phase, scope, significant deliverable, multi-agent synthesis, or costly-to-reconstruct result.

## Supersession

- Never silently replace a material historical record.
- Mark the old record superseded/reversed/invalidated.
- Link old and new IDs in both directions.
- State the trigger and evidence for the change.

## Project-specific retention

```yaml
working_review_frequency: <checkpoint, weekly, or milestone>
transcript_retention: <none|material_sessions|all_required_by_policy>
archive_review_frequency: <monthly, milestone, or project close>
regulated_retention_rules: <none or description>
```
