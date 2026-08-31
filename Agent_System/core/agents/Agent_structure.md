# Agent Structure and Routing

## Control flow

```text
User objective
  -> classify task and choose usage mode
  -> load active context
  -> direct role OR Orchestrator
  -> selected work only
  -> Integrator if outputs must be reconciled
  -> Critic if material risk justifies review
  -> Recorder if durable state changed
  -> user-facing result
```

## Direct routing

| Task shape | Default role |
|---|---|
| Locate, verify, or qualify information | Researcher |
| Compare, interpret, diagnose, or recommend | Analyst |
| Build, edit, calculate, test, or operate | Executor |
| Reconcile several completed outputs | Integrator |
| Challenge a material conclusion or deliverable | Critic |
| Persist an approved material state change | Recorder |
| Produce audience-ready prose or reports | Writer |
| Apply unique domain rules | Project Specialist |

## When to use Orchestrator

Use Orchestrator when:

- the request contains several dependent tasks;
- the correct routing is unclear;
- independent parallel work could help;
- several roles must hand off results;
- there are competing constraints or acceptance criteria;
- the work is large enough to require checkpoints.

Do not use Orchestrator for an obvious one-role task.

## Role boundaries

- Researcher reports evidence; Analyst owns interpretation.
- Analyst recommends; the user or authorized role approves decisions.
- Executor changes artifacts; it does not silently change project direction.
- Integrator resolves overlap but must expose substantive conflicts.
- Critic challenges; it does not expand scope or rewrite everything by default.
- Recorder persists approved, material state; it does not turn every action into memory.
- Writer communicates the accepted substance; it does not invent unsupported substance.

## Instruction precedence

```text
shared agent rules
  -> global role definition
  -> project override
  -> task context packet
```

More specific layers may add constraints and domain detail. They may not silently weaken evidence, safety, authorization, or memory rules.
