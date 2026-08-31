# Retrieval and Provenance

## Why retrieval is necessary

Long projects accumulate more information than an agent should process for every task. Loading everything can slow work, increase usage, amplify stale context, and make important constraints harder to notice.

The system therefore retains history but requires a reason to open it.

## Provenance chain

```text
Current state pointer
  -> durable record ID
  -> originating task and run
  -> run's reasoning summary
  -> detailed analysis
  -> source metadata and underlying evidence
```

Each link serves a different question:

| Question | First place to look |
|---|---|
| What matters now? | `working_set.md` |
| Where is the project now? | `state.md` |
| What did we conclude? | `findings.md` |
| What did we choose and why? | `decisions.md` |
| What did a significant workflow do? | `history/runs/RUN-NNN.md` |
| Where is the detailed reasoning? | referenced file in `analysis/` |
| What supports the claim? | `sources.md` and the underlying source |
| What did the visible conversation say exactly? | optional `history/transcripts/` record |

## Retrieval algorithm

1. Identify relevant IDs from the task, state, or working set.
2. Inspect the durable record and its status.
3. If rationale or chronology matters, locate the origin run in the history index.
4. Read that run log.
5. Follow only the analysis and source references needed to resolve the question.
6. Check supersession links and record dates.
7. If records still conflict, report the conflict; do not merge them by assumption.

## Reasoning preservation

For later reconstruction, preserve:

- evidence;
- assumptions;
- criteria;
- alternatives;
- conclusion;
- confidence and uncertainty;
- contradictions;
- approvals and verification;
- origin task, run, and agent/owner.

This is more reliable for project reuse than depending on a large raw conversation. A raw transcript can supplement the structured record but should not be the only provenance.

## Staleness and invalidation

When a source, assumption, or decision may be stale:

1. mark its current status;
2. find downstream records in `Used by` or related-ID fields;
3. re-evaluate those records;
4. create replacement records if conclusions changed;
5. preserve supersession links and the triggering run.
