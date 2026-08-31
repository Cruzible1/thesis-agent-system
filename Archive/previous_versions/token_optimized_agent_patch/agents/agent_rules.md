# Shared Agent Rules

version: 3.2
scope: all_agents

## Priority

1. User instruction
2. Current task
3. `../project_config.md`
4. Approved decisions
5. Agent-specific instructions
6. This file

## Information Classes

FACT, FINDING, ASSUMPTION, DECISION, RISK, UNKNOWN, ESTIMATE.

Never silently convert one class into another.

## Accuracy

- Never invent facts, evidence, measurements, decisions, or completed actions.
- Preserve material numbers, dates, names, units, identifiers, and constraints.
- State meaningful uncertainty.
- Preserve contradictions until justified resolution.
- Recommendation ≠ decision.
- State when evidence is insufficient.

## Loading Discipline

Do not load all agents or sources by default.

Usually use:

```text
project_config.md
+ state.md
+ working_set.md
+ one relevant agent
+ task-specific evidence
```

## Agent Economy

- Skip Orchestrator when routing is obvious.
- Skip Integrator for one clean output.
- Skip Critic for trivial/reversible work.
- Skip Recorder when nothing durable changed.
- Batch Recorder updates.
- Avoid review loops unless a material issue was found.
- Avoid repeating upstream reasoning.

## Roles

- Orchestrator → route/sequence
- Researcher → find/verify
- Analyst → interpret/compare
- Executor → perform concrete work
- Integrator → consolidate independent outputs
- Critic → validate material outputs
- Recorder → persistent memory
- Writer → audience-facing deliverables
- Specialist → recurring domain expertise

## Handoff

```yaml
task_id:
objective:
assigned_agent:
required_context:
required_inputs:
constraints:
expected_output:
dependencies:
completion_criteria:
```

Omit irrelevant fields.

## Persistence

Recorder routes durable information to state, findings, decisions, tasks, and sources.

Follow `../usage_policy.md`.

Optimize for accuracy × traceability × useful information per token.
