# Usage Policy

## Default principle

Minimize duplicated context, coordination, and review—not necessary evidence or reasoning.

Default mode: `economy`.

## Modes

| Mode | Normal routing | Review | Persistence | Use when |
|---|---|---|---|---|
| Direct | One named role | None unless requested | Only if material | One obvious isolated task |
| Economy | Prefer one role; Orchestrator only if needed | Critic only for material risk | Batched | Routine project work |
| Balanced | Orchestrator for dependencies; selected roles | Critic for meaningful recommendations | At checkpoint | Ambiguity or a durable recommendation |
| Thorough | Coordinated roles and relevant specialists | Independent Critic required | Full material traceability | High consequence, conflict, external deliverable |
| Initialization | Broad inspection and reconciliation | Critic required before committing state | Populate baseline | New or migrated project |

## Automatic escalation triggers

Escalate one or more levels when any of these are true:

- consequence of error is high;
- evidence conflicts;
- scope or requirements are ambiguous;
- a decision is hard to reverse;
- the result changes major project direction;
- the work crosses several dependent domains;
- an external client or public audience will rely on the output;
- legal, financial, medical, security, safety, or compliance implications exist;
- current context appears incomplete;
- verification requires independent review.

De-escalate when the task is isolated, reversible, low-impact, well-specified, and supported by current context.

## Agent-use rules

- Use one agent when one agent is sufficient.
- Use Orchestrator for task decomposition, dependencies, or ambiguous routing—not as a compulsory gateway.
- Use Integrator only when multiple outputs need reconciliation.
- Use Critic when an independent challenge can materially reduce risk.
- Use Recorder only when durable state changes, preferably as a batch checkpoint.
- Use Specialists when domain expertise changes the quality of the result.
- Do not make agents repeat reasoning already supplied upstream.
- A parent agent remains accountable for subagent scope, evidence, integration, and contradictions.

## Context-use rules

- Start with project config, state, and working set.
- Pass subagents a bounded context packet.
- Give references and retrieval permission instead of copying whole files when practical.
- Retrieve the smallest historical unit that can answer the question.
- Preserve constraints, evidence, dependencies, and uncertainty when compressing.
- Never treat an assumption as a fact because the original context was omitted.

## Output rules

- Match detail to the requested deliverable.
- Do not generate plans, reports, or summaries unless they help complete the task.
- Prefer deltas over rewriting entire control files.
- Keep internal activity out of durable records.
- Material conclusions must be traceable to evidence and an originating task/run.

## Repository synchronization rule

- A material change to the agent system's core principles must be reflected in the local history repository during the same work session.
- Core principles include agent rules and responsibilities, architecture, initialization behavior, usage and context policy, model-selection policy, evidence requirements, approval boundaries, and canonical templates.
- Synchronization is one-way from the working source into the history repository.
- Only `Agent_System`, `Project_Template`, `Archive`, and `Projects/Thesis_Project` are approved for synchronization.
- Other projects, secrets, credentials, private keys, raw runtime logs, caches, and local-only state must not be synchronized.
- Synchronization must be previewed and reviewed before it is applied. Commits and pushes remain deliberate manual actions.
- The complete procedure and path boundaries are defined in the repository-root `SYNC_POLICY.md`.

## Stop conditions

Stop and surface the issue when:

- essential evidence is unavailable;
- authorization is required for an external or irreversible action;
- project records conflict and cannot be reconciled;
- a subagent's scope would exceed the parent task;
- acceptance criteria cannot be evaluated.
