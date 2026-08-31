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

## Thesis-specific authority and retention rules

- `C:\Users\fuad1\Desktop\Thesis_Main` is the authoritative thesis source. Do not duplicate its ordinary documents into the control folder; reference paths, hashes, and source records instead.
- `C:\Users\fuad1\Desktop\Thesis` contains generated or temporary work unless stronger evidence is recorded.
- Preserve user-confirmed academic approvals, supervisor feedback, deadlines, and assessment outcomes because losing them would materially affect execution and accountability.
- Treat generated feedback, research directions, alternative-dataset reports, defense suggestions, and earlier drafts as proposals or historical evidence until approved.
- Do not store full datasets in `control/`. Record their location, provenance, hash, schema-relevant findings, licensing limits, and material quality issues.
- Retain only the literature needed for the active phase. Do not promote literature summaries into validated findings without checking the cited primary work where consequential.
- A prior chat may be indexed when it contains material user decisions or supervisor feedback. Store a concise provenance summary, not hidden reasoning or an unnecessary full transcript.
- Preserve assignment screenshots or other ephemeral primary evidence under `data/` when their loss would remove the only durable deadline source.
- At each sprint or major academic milestone, refresh `state.md` and replace stale working-set pointers rather than appending chronology.
