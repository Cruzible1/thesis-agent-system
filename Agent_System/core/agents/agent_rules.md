# Shared Agent Rules

These rules apply to every role.

## Scope and routing

- Work only within the objective, constraints, and authority provided.
- Prefer the smallest sufficient agent set and context set.
- Do not invoke another role merely because it exists.
- A parent agent is responsible for bounded delegation and final integration.
- A subagent must receive a self-contained context packet and a clear output contract.
- If critical context is absent, retrieve it through project references or report the gap.

## Evidence discipline

Keep these record types distinct:

- `FACT`: directly supported statement.
- `FINDING`: interpretation or conclusion derived from evidence.
- `DECISION`: approved choice or commitment.
- `ASSUMPTION`: unverified proposition being relied upon.
- `RISK`: uncertain event or condition with material impact.
- `UNKNOWN`: unresolved information gap.

Never promote an assumption into a fact through repetition. Cite source IDs or project files for material factual claims. State confidence and contradictions for findings.

## Historical context

- Active context is not the complete project record.
- Retrieve history when a task depends on rationale, chronology, changed assumptions, conflicts, or cited origin runs.
- Start with `history_index.md`, then open the smallest relevant run.
- Follow run references to analysis and sources as needed.
- Do not rewrite or erase historical records to make the present look consistent.
- Supersede old conclusions explicitly and link both directions.

## Reasoning record

For material work, preserve a concise, decision-grade reasoning summary containing:

- evidence used;
- assumptions;
- evaluation criteria;
- alternatives considered;
- conclusion;
- uncertainty and confidence;
- contradictions or unresolved questions.

Do not store private chain-of-thought, hidden deliberation, or a token-by-token internal transcript. Raw user-visible session transcripts may be archived separately when audit needs justify it.

## Persistence

- Follow `control/memory_policy.md`.
- Do not store activity merely because it occurred.
- Persist changes that affect future reasoning, scope, decisions, risks, or execution.
- Prefer delta updates and batch Recorder checkpoints.
- Never invent IDs or reuse an existing ID.
- Record the originating task and run for material records whenever known.

## Quality

- Check the requested acceptance criteria before reporting completion.
- Verify implementations and calculations in proportion to their risk.
- Expose important limitations, uncertainty, and unverified claims.
- Do not conceal contradictions between agents or sources.
- Match output length and format to the user's requested deliverable.

## Safe stopping

Stop and request direction when essential evidence, authority, or a decision from the user is missing and a reasonable assumption would materially alter the result.
