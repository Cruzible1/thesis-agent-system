# Usage Policy

version: 1.0
default_mode: economy

## Principle

Use the minimum sufficient coordination, not the minimum possible reasoning.

## Direct

```yaml
prefer_single_agent: true
orchestrator: false
integrator: false
critic: false
recorder: only_if_durable_change
context: minimal
```

Use for one obvious, isolated task.

## Economy — Default

```yaml
prefer_single_agent: true
orchestrator: only_if_multi_step_or_unclear
integrator: only_if_parallel_outputs
critic: only_if_material
recorder: batch_updates
context: task_specific
avoid_duplicate_reasoning: true
```

Rules:
- direct-route obvious tasks;
- batch related simple tasks;
- batch Recorder updates;
- do not use Critic for trivial/reversible work;
- do not use Integrator for one clean output;
- do not create one-off Specialists unnecessarily;
- do not load all sources pre-emptively.

## Balanced

```yaml
orchestrator: for_multi_step_work
critic: for_important_outputs
integrator: when_needed
recorder: after_meaningful_work_unit
context: relevant_plus_dependencies
```

## Thorough

```yaml
orchestrator: true
specialists: when_domain_specific
critic: true
integrator: for_parallel_work
recorder: true
context: expanded_but_relevant
```

Use for major recommendations, architecture, costly implementation, difficult conflicting evidence, final client deliverables, or major direction changes.

## Initialization

```yaml
context_scope: broad
reconcile_sources: true
critic: true
recorder: true
```

Use only for project reconstruction/migration.

## Escalate If

- ambiguity is high;
- evidence conflicts;
- consequence of error is high;
- output is external/client-facing;
- project direction may change;
- action is costly to reverse;
- many tasks are interdependent.

## De-escalate If

- remaining work is mechanical;
- decisions are already approved;
- evidence is validated;
- only formatting/file maintenance remains;
- tasks are independent and obvious.

## Accuracy Protection

Never save usage by removing project constraints, approved decisions, required evidence, unresolved contradictions, or material assumptions.

Save usage by removing duplicated context, repeated reasoning, redundant calls, unnecessary review, obsolete drafts, and irrelevant history.
