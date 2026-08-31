# Agent System Structure

version: 2.0

## Directory

```text
agents/
├── agent_rules.md
├── Agent_structure.md
├── orchestrator.md
├── researcher.md
├── analyst.md
├── executor.md
├── integrator.md
├── critic.md
├── recorder.md
├── writer.md
└── specialist_template.md
```

## Project-Level Files

Recommended project structure:

```text
project/
├── project_config.md
├── state.md
├── tasks.md
├── findings.md
├── decisions.md
├── sources.md
├── agents/
│   └── ...
├── specialists/
│   └── ...
├── analysis/
└── report/
```

## Layer Model

```text
1. Shared rules
   agent_rules.md

2. System routing
   Agent_structure.md

3. Agent role
   orchestrator.md / analyst.md / etc.

4. Project rules
   project_config.md

5. Current project context
   state.md + task-specific files
```

## Agent Responsibilities

| Agent | Primary responsibility | Use when |
|---|---|---|
| Orchestrator | Decompose and route work | A task has multiple steps, dependencies, or possible agents |
| Researcher | Find and verify evidence | New factual information or source verification is needed |
| Analyst | Interpret and compare | Evidence must be evaluated, compared, or converted into conclusions |
| Executor | Perform concrete work | Something must actually be built, calculated, transformed, or implemented |
| Integrator | Consolidate parallel outputs | Multiple agents/workstreams must become one coherent result |
| Critic | Validate and stress-test | A material output needs quality control |
| Recorder | Maintain project memory | New durable facts, findings, decisions, risks, tasks, or unknowns emerge |
| Writer | Produce audience-facing deliverables | Validated material must become a report or final narrative |
| Specialist | Apply domain expertise | A task requires expertise beyond the generic agents |

## Routing Rules

Use the smallest useful chain.

### Simple factual task

```text
Orchestrator → Researcher → Recorder
```

### Analytical task

```text
Orchestrator → Analyst → Critic → Recorder
```

### Implementation task

```text
Orchestrator → Analyst → Executor → Critic → Recorder
```

### Parallel workstreams

```text
Researcher ─┐
Analyst ────┼→ Integrator → Critic → Recorder
Specialist ─┤
Executor ───┘
```

### Report production

```text
Validated findings/state → Writer → Critic [optional final QA]
```

## Integration Rule

Use the Integrator only when:
- two or more outputs overlap;
- terminology must be aligned;
- contradictions must be surfaced;
- a project-level synthesis is required.

Do not use it for a single clean output.

## Critic Rule

Use the Critic for material outputs, not every trivial task.

Critic review is especially useful before:
- decisions;
- client recommendations;
- implementation;
- quantitative claims;
- final deliverables.

## Recorder Rule

The Recorder is the only default agent responsible for persistent project-memory updates.

Other agents should return update candidates rather than directly rewriting project memory unless the platform requires otherwise.

## Specialist Rule

Do not permanently create a specialist for every domain.

Duplicate `specialist_template.md` only when a project requires recurring domain-specific reasoning.

Examples:

```text
specialists/
├── process_analyst.md
├── data_scientist.md
└── automation_architect.md
```

## No Additional Default Agents

Do not add generic agents such as:
- planner;
- summarizer;
- fact_checker;
- reviewer;
- state_manager;
- context_manager.

Their responsibilities are already covered by Orchestrator, Researcher, Critic, Recorder, and the shared context rules.

Add a new permanent agent only when its role:
1. recurs across projects;
2. has a distinct input/output contract;
3. does not substantially overlap an existing agent.
