# Agent System Structure

version: 2.1

## Agent Directory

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

## Project Structure

```text
project/
├── README.md
├── project_instructions.md
├── project_config.md
├── state.md
├── tasks.md
├── findings.md
├── decisions.md
├── sources.md
│
├── agents/
│   └── ...
├── specialists/
├── analysis/
├── data/
├── outputs/
└── report/
```

## Layer Model

```text
1. Shared rules
   agents/agent_rules.md

2. System routing
   agents/Agent_structure.md

3. Agent role
   agents/orchestrator.md / analyst.md / etc.

4. Project rules
   project_config.md

5. Current project context
   state.md + task-specific project files
```

## Agent Responsibilities

| Agent | Primary responsibility | Use when |
|---|---|---|
| Orchestrator | Decompose and route work | A task has multiple steps, dependencies, or possible agents |
| Researcher | Find and verify evidence | New factual information or source verification is needed |
| Analyst | Interpret and compare | Evidence must be evaluated or converted into conclusions |
| Executor | Perform concrete work | Something must be built, calculated, transformed, or implemented |
| Integrator | Consolidate parallel outputs | Multiple workstreams must become one coherent result |
| Critic | Validate and stress-test | A material output needs quality control |
| Recorder | Maintain project memory | Durable facts, findings, decisions, risks, tasks, or unknowns emerge |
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

## Integrator Rule

Use only when:
- two or more outputs overlap;
- terminology must be aligned;
- contradictions must be surfaced;
- project-level synthesis is required.

## Critic Rule

Use for material outputs, especially before:
- decisions;
- client recommendations;
- implementation;
- important quantitative claims;
- final deliverables.

## Recorder Rule

The Recorder is the default agent responsible for persistent project-memory updates.

Other agents should return update candidates rather than rewriting persistent project memory directly unless explicitly instructed.

## Specialist Rule

Do not permanently create a specialist for every domain.

Duplicate `specialist_template.md` into `../specialists/` only when the project needs recurring domain-specific reasoning.

## No Additional Default Agents

Do not add generic agents such as:
- planner;
- summarizer;
- fact_checker;
- reviewer;
- state_manager;
- context_manager.

Add a new permanent agent only when its role:
1. recurs across projects;
2. has a distinct input/output contract;
3. does not substantially overlap an existing agent.
