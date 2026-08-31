# Agent System Review and Design Rationale

version: 1.0
date: 2026-08-21
purpose: document how the current agent system works, why it was designed this way, its trade-offs, and a baseline for future optimization

---

# 1. System Objective

The system is designed to solve a specific problem:

> Use multiple specialized reasoning roles without paying the cost of a full multi-agent workflow for every task.

The architecture therefore tries to balance four competing goals:

1. **Accuracy** — important conclusions should be evidence-based and reviewable.
2. **Token efficiency** — agents should not repeatedly load the entire project.
3. **Speed** — simple tasks should bypass unnecessary orchestration.
4. **Persistent project memory** — useful project knowledge should survive across sessions without turning every chat into permanent state.

The system is not intended to maximize the number of agents used. It is intended to make specialized agents available while invoking the smallest sufficient set.

---

# 2. Current Folder Structure

```text
Project/
│
├── README.md
├── initialization_prompt.md
├── START_HERE.md
├── usage_policy.md
├── working_set.md
├── project_instructions.md
├── model_selection.md
│
├── project_config.md
├── state.md
├── tasks.md
├── findings.md
├── decisions.md
├── sources.md
│
├── agents/
│   ├── agent_rules.md
│   ├── Agent_structure.md
│   ├── analyst.md
│   ├── critic.md
│   ├── executor.md
│   ├── integrator.md
│   ├── orchestrator.md
│   ├── recorder.md
│   ├── researcher.md
│   ├── specialist_template.md
│   └── writer.md
│
├── specialists/
├── analysis/
├── data/
├── outputs/
└── report/
```

The duplicate Orchestrator file currently visible in the folder should be removed or renamed so there is only one authoritative Orchestrator definition.

---

# 3. Architectural Layers

The system is easiest to understand as five layers.

## Layer 1 — Project Control

Files:

- `START_HERE.md`
- `usage_policy.md`
- `project_instructions.md`
- `model_selection.md`

These files determine how the system should operate before it begins substantive work.

They answer:

```text
How much of the system should be activated?
How much context should be loaded?
Which agent should be used?
Should the task be reviewed?
Should a stronger model be recommended?
```

This layer exists mainly to prevent unnecessary agent and context use.

---

## Layer 2 — Project Definition

File:

- `project_config.md`

This is the project's relatively stable constitution.

It should contain:

- objective;
- scope;
- out-of-scope items;
- constraints;
- success criteria;
- evaluation criteria;
- deliverables;
- audience;
- evidence standards.

It should not be treated as a running activity log.

### Why it exists

Without a stable configuration file, agents may reinterpret the project differently across sessions.

`project_config.md` creates a stable reference point for:

```text
what the project is
what it is trying to achieve
what rules it operates under
what constraints must not be violated
```

---

## Layer 3 — Current Operational Memory

Files:

- `state.md`
- `working_set.md`
- `tasks.md`

### `state.md`

The authoritative current snapshot.

It answers:

```text
Where is the project now?
What is currently believed to be true?
What decisions are active?
What risks and unknowns matter?
What phase are we in?
```

### `working_set.md`

The context filter.

It answers:

```text
Which files, Notion pages, analyses, decisions, and findings matter right now?
```

This is one of the most important token-saving mechanisms.

Instead of repeatedly loading:

```text
all Notion pages
+ all findings
+ all analysis
+ all decisions
+ all project history
```

the system can work from:

```text
project_config
+ state
+ working_set
+ task-specific evidence
```

### `tasks.md`

The work queue.

It tracks work that is:

- active;
- pending;
- blocked;
- completed when worth retaining.

It should not become a detailed historical log of every minor action.

---

# 4. Durable Knowledge Layer

Files:

- `findings.md`
- `decisions.md`
- `sources.md`

These files separate different kinds of persistent knowledge.

## `findings.md`

Stores validated conclusions.

A finding is not the same as a raw fact.

Example:

```text
FACT:
Manual invoice processing takes approximately 8 hours per week.

FINDING:
Invoice entry is currently the strongest automation candidate.
```

The first is observed information.

The second is a conclusion derived from evidence.

## `decisions.md`

Stores explicit approved choices.

This separation exists because:

```text
recommendation != decision
finding != decision
assumption != decision
```

An agent may recommend something, but it should not become project policy until approved.

## `sources.md`

Stores evidence provenance.

Its purpose is not to duplicate full source content.

It should provide enough information for later agents to locate or understand the evidence.

This is particularly useful when detailed documentation remains in Notion.

---

# 5. Working Material Layer

Folders:

- `analysis/`
- `data/`
- `outputs/`
- `report/`

## `analysis/`

Detailed reasoning and intermediate analytical work.

This is where complexity can live without bloating `state.md`.

Examples:

- process analysis;
- option comparisons;
- technical feasibility analysis;
- exploratory calculations;
- model evaluation;
- detailed reasoning.

## `data/`

Datasets and input material.

## `outputs/`

Generated artifacts that are not primarily reports.

Examples:

- scripts;
- spreadsheets;
- exports;
- diagrams;
- generated models;
- technical artifacts.

## `report/`

Audience-facing communication.

Important rule:

> Reports are outputs, not project memory.

The report may simplify, explain, or repeat information for a human audience. It should therefore not become the authoritative source for project state.

---

# 6. Initialization Layer

File:

- `initialization_prompt.md`

This file exists for exceptional use.

Its purpose is to reconstruct an existing project from sources such as:

- Notion;
- legacy context files;
- existing reports;
- old analyses;
- previous project history.

Initialization intentionally uses broader context and stronger validation than normal daily work.

Typical logic:

```text
existing sources
      ↓
understand current project
      ↓
reconcile conflicts
      ↓
classify facts/findings/assumptions/decisions
      ↓
populate structured project files
      ↓
validate reconstructed state
      ↓
resume work
```

Initialization should not become the normal workflow.

Once the project is reconstructed, daily work should return to selective context loading.

---

# 7. Agent Layer

The agent folder defines reusable reasoning roles.

The agents are not supposed to be a mandatory pipeline.

They are a toolbox.

---

# 8. Orchestrator

## Purpose

Operational coordination.

The Orchestrator decides:

```text
What tasks exist?
Which agent should handle them?
What order should they run in?
Which context does each task need?
```

## Why it exists

Without an Orchestrator, the user would need to manually coordinate complex workflows.

However, using it for every task adds overhead.

Therefore the optimized rule is:

> Use the Orchestrator only when coordination adds value.

Use it for:

- many tasks;
- ambiguous tasks;
- interdependent tasks;
- mixed task types;
- parallel workstreams;
- complex planning.

Skip it for:

```text
"verify this fact"
"update state"
"calculate this"
"compare A and B"
```

when the correct agent is obvious.

---

# 9. Researcher

## Purpose

Find and verify information.

Typical responsibilities:

- retrieve relevant information;
- verify factual claims;
- compare sources;
- preserve source provenance;
- identify evidence gaps;
- identify conflicting evidence.

## Why it is separate from Analyst

Research and analysis are different cognitive operations.

```text
Researcher:
What does the evidence say?

Analyst:
What does the evidence mean?
```

Separating them helps prevent interpretation from being presented as source fact.

---

# 10. Analyst

## Purpose

Interpret evidence and compare alternatives.

Typical work:

- identify patterns;
- compare options;
- evaluate trade-offs;
- assess implications;
- derive findings;
- formulate recommendations.

## Why it exists

Raw information is not the same as a decision-ready conclusion.

The Analyst converts:

```text
facts
+ evidence
+ criteria
+ constraints
```

into:

```text
findings
trade-offs
recommendations
```

It should not perform unnecessary research, implementation, or report writing when those responsibilities belong elsewhere.

---

# 11. Executor

## Purpose

Perform concrete work.

Examples:

- calculations;
- transformations;
- coding;
- implementation;
- process models;
- prototypes;
- technical artifacts.

## Why it exists

Analysis and execution should not be conflated.

```text
Analyst:
What should be done?

Executor:
Do it.
```

This distinction is particularly useful in technical, data, automation, and software projects.

For many routine tasks, Executor can be used directly without an Orchestrator or Analyst.

---

# 12. Integrator

## Purpose

Combine genuinely independent outputs.

Use when:

```text
Researcher output
+
Technical Specialist output
+
Financial analysis
+
Process analysis
```

must become one coherent result.

## Why it exists

Parallel agents can produce:

- duplication;
- inconsistent terminology;
- conflicting findings;
- overlapping recommendations.

Integrator resolves structural inconsistency without pretending repeated claims are independent evidence.

## Why it should be used sparingly

If an Analyst already consumed one Researcher's output, adding an Integrator afterward may simply repeat synthesis work.

Integrator is justified mainly for parallel workstreams.

---

# 13. Critic

## Purpose

Independent quality control.

It checks:

- factual support;
- unsupported claims;
- logic;
- assumptions;
- evidence quality;
- contradictions;
- project alignment;
- missing dependencies.

## Why it exists

A model that produced a recommendation may fail to notice weaknesses in its own reasoning.

A separate review stage increases the chance that:

- assumptions are surfaced;
- unsupported claims are caught;
- conclusions are not overstated.

## Why it is selective

Critic is one of the most expensive agents if used constantly because it repeats substantial portions of previous reasoning.

Therefore:

Use it for:
- high-impact recommendations;
- client outputs;
- expensive implementation;
- major quantitative claims;
- major project-direction changes.

Usually skip it for:
- formatting;
- trivial calculations;
- reversible intermediate work;
- minor file edits.

In Economy mode it should focus on critical and major issues rather than searching for minor stylistic improvements.

---

# 14. Recorder

## Purpose

Persistent memory management.

Recorder decides what information should survive into future work.

It routes information into:

```text
state.md
findings.md
decisions.md
tasks.md
sources.md
working_set.md
```

## Why it exists

Without a Recorder, every agent could update project files independently.

That would cause:

- duplication;
- contradictory state;
- uncontrolled file growth;
- recommendations becoming decisions;
- assumptions becoming facts.

Recorder acts as the persistence gate.

## Current optimized behavior

Recorder should use:

### Batching

```text
task 1
task 2
task 3
   ↓
Recorder once
```

rather than:

```text
task 1 → Recorder
task 2 → Recorder
task 3 → Recorder
```

### Delta updates

Change only what materially changed.

Do not rewrite large files when a small edit is sufficient.

### Persistence threshold

Persist state changes, not activity.

Good:

```text
DECISION:
Proceed with option A.

RISK:
API access remains unconfirmed.
```

Bad:

```text
Compared option A and B.
Updated table.
Reworded paragraph.
Checked source.
```

---

# 15. Writer

## Purpose

Convert validated project material into audience-facing communication.

Examples:

- reports;
- executive summaries;
- client-facing explanations;
- final narratives.

## Why it is separate

Good analysis and good communication are different tasks.

The Writer can reorganize and simplify without changing the underlying project truth.

It should primarily consume validated findings, decisions, and integrated outputs instead of raw agent transcripts.

---

# 16. Specialist Template

## Purpose

Add project-specific expertise without expanding the permanent generic agent system.

Examples:

- process analyst;
- automation architect;
- data scientist;
- financial analyst;
- legal reviewer;
- security specialist.

## Why it uses a template

Creating permanent agents for every possible field would cause:

- agent proliferation;
- role overlap;
- larger context;
- more routing complexity.

A Specialist should be created only if the project repeatedly requires a genuinely distinct domain method or evaluation framework.

---

# 17. Usage Policy

The usage policy controls how much of the architecture is activated.

This was added because the first version of the system worked well but consumed usage quickly.

The current modes are conceptually:

## Direct

```text
one obvious task
→ one agent
```

Cheapest and fastest.

## Economy

Default daily mode.

```text
prefer one agent
orchestrator only if needed
critic only if material
integrator only for parallel outputs
batch recorder
task-specific context
```

## Balanced

Used for meaningful project work where selective review is justified.

## Thorough

Used when errors have substantial downstream cost.

## Initialization

Broad-context reconstruction used only when establishing an existing project.

---

# 18. Why Economy Mode Is the Default

The initial multi-agent architecture risked turning:

```text
simple task
```

into:

```text
Orchestrator
→ Analyst
→ Critic
→ Recorder
```

This can improve traceability but is inefficient.

The optimized architecture instead asks:

> What is the smallest agent set that can reliably complete this task?

This removes coordination cost rather than removing necessary reasoning.

The distinction is important:

```text
bad optimization:
less evidence
less reasoning
less validation even when required

good optimization:
less duplication
less irrelevant context
fewer unnecessary agents
fewer unnecessary file writes
```

---

# 19. Working Set as Context Compression

`working_set.md` was introduced because project-level sources can become large.

Current project files are already non-trivial in size, especially findings, tasks, state, configuration, and sources.

Loading all of them repeatedly would create:

- token overhead;
- retrieval latency;
- distraction from the active problem;
- higher chance of irrelevant information affecting reasoning.

The Working Set acts as an index of the currently relevant subset.

It should contain references, not full duplicated content.

Example:

```text
Current phase:
automation feasibility

Relevant Notion:
- Process Analysis
- ERP Technical Notes

Relevant decisions:
- ERP replacement out of scope

Relevant analysis:
- invoice_process.md

Ignore by default:
- old discovery notes
- previous report drafts
```

---

# 20. Model Selection

`model_selection.md` exists to separate:

```text
Which reasoning role is needed?
```

from:

```text
How strong a model is justified?
```

These are not the same decision.

The core logic is:

```text
Sonnet-class/default model
→ normal project work

Opus-class/escalation model
→ high ambiguity, difficult synthesis, major consequences, initialization
```

Important:

The Markdown file recommends a model. It does not itself change the model selected in the application.

Model escalation should not compensate for:

- poor task definition;
- excessive context;
- missing evidence.

Fix those first.

---

# 21. Information Classification

A central design principle is preventing information-category drift.

The system distinguishes:

```text
FACT
FINDING
ASSUMPTION
DECISION
RISK
UNKNOWN
ESTIMATE
```

This exists because multi-agent systems can amplify mistakes.

Example failure chain:

```text
Researcher makes uncertain statement
        ↓
Analyst treats it as fact
        ↓
Recorder stores it
        ↓
future agents inherit it
        ↓
Writer presents it confidently
```

Classification rules reduce this risk.

Key protections:

```text
recommendation != decision
finding != fact
estimate != measurement
assumption != fact
```

---

# 22. Typical Workflow Examples

## Simple research question

```text
Researcher
```

## Simple comparison

```text
Analyst
```

## Small implementation

```text
Executor
```

## Important implementation

```text
Executor
→ Critic
→ Recorder if project state changed
```

## Major recommendation

```text
Researcher if evidence needed
→ Analyst
→ Critic
→ Recorder
```

## Parallel business analysis

```text
Researcher ─────┐
Specialist ─────┼→ Integrator
Analyst ────────┘
                   ↓
                 Critic
                   ↓
                Recorder
```

## Final report

```text
validated findings
+ decisions
+ relevant evidence
        ↓
      Writer
        ↓
Critic if final output is important
```

---

# 23. Why the System Should Not Be a Mandatory Pipeline

A mandatory pipeline would maximize consistency but perform poorly on:

- speed;
- token use;
- latency;
- simple work.

The system therefore treats agents as conditional modules.

This resembles modular software design:

```text
input
→ call only required functions
→ return output
```

rather than:

```text
input
→ execute entire application stack
```

---

# 24. Main Strengths

## 1. Clear separation of responsibilities

Research, analysis, execution, review, persistence, and writing are distinct.

## 2. Persistent structured memory

The project does not rely entirely on chat history.

## 3. Strong traceability

Findings, decisions, and sources have separate locations.

## 4. Context control

Working Set reduces unnecessary loading.

## 5. Scalable project complexity

The same architecture can support business analysis, automation, data science, research, consulting, and technical projects.

## 6. Selective quality control

Critic and Integrator are available without being mandatory.

## 7. Portable architecture

Most files can be reused across Claude, ChatGPT, Work-style environments, and Codex-style technical workflows.

---

# 25. Main Weaknesses

## 1. Coordination overhead

Subagents consume additional model calls and context.

## 2. Persistent-file growth

Current state, tasks, findings, sources, and configuration can grow large over time.

This makes Working Set and pruning increasingly important.

## 3. Recorder as a central failure point

Incorrect classification can contaminate persistent memory.

Recorder should therefore be conservative.

## 4. Dual-source authority

If Notion and Markdown both contain project information, authority must remain explicit.

Recommended authority:

```text
project_config.md
→ project rules

state.md
→ current snapshot

decisions.md
→ approved choices

findings.md
→ validated conclusions

Notion
→ detailed documentation/evidence
```

## 5. Orchestrator overuse

Using it for obvious tasks creates unnecessary latency.

## 6. Critic overuse

Reviewing every small output duplicates reasoning.

## 7. Agent proliferation

Too many Specialists would recreate the context and coordination problem.

## 8. Initialization risk

If initial reconstruction is wrong, the error can propagate throughout the new structured memory.

Initialization output should therefore be manually reviewed once.

---

# 26. Current Structural Issues to Watch

## Duplicate Orchestrator

There should be one authoritative `orchestrator.md`.

Remove or archive the duplicate after confirming which version is current.

## Large persistent files

Visible project files such as findings, tasks, state, configuration, and sources have already grown beyond tiny metadata files.

Do not automatically load them all.

Use:
- Working Set;
- targeted retrieval;
- delta updates;
- archival/pruning.

## `working_set.md` maintenance

If Working Set becomes stale, it can hide relevant information rather than save context.

It should be updated when the project phase or task cluster materially changes.

## `START_HERE.md` vs Project Instructions

These should not duplicate large amounts of content.

Recommended division:

```text
Project Instructions
→ short permanent instruction telling the system how to enter the architecture

START_HERE
→ routing and loading logic

usage_policy
→ workflow depth

agent_rules
→ universal agent behavior
```

---

# 27. Future Optimization Opportunities

## A. Add a Memory Policy

A dedicated `memory_policy.md` could formalize what should and should not be persisted.

This would further reduce file growth.

## B. Add an Archive Strategy

For example:

```text
archive/
├── findings_2026_H1.md
├── completed_tasks_2026_H1.md
└── superseded_decisions.md
```

Only current information remains in active project files.

## C. Use IDs consistently

Examples:

```text
TASK-014
FINDING-008
DECISION-005
SOURCE-021
RISK-004
```

This allows `state.md` and `working_set.md` to reference information without repeating it.

## D. Keep State Short

`state.md` should eventually become more index-like than narrative.

Example:

```yaml
phase: implementation_design

active_findings:
  - FINDING-008
  - FINDING-011

active_decisions:
  - DECISION-004

priority_tasks:
  - TASK-014
  - TASK-017

critical_risks:
  - RISK-003
```

Detailed information stays elsewhere.

## E. Measure the Architecture

Optimization should be empirical.

Track:

```text
agent calls per meaningful task
elapsed time
number of files loaded
number of persistent writes
usage consumed
number of corrections after Critic
number of Recorder changes later reversed
```

If Critic rarely finds major problems, use it less.

If Orchestrator mostly routes to one obvious agent, bypass it more often.

If Working Set frequently misses required information, loosen it.

---

# 28. Recommended Daily Operating Model

For normal work:

```text
User gives task
      ↓
START_HERE classifies it
      ↓
usage_policy defaults to Economy
      ↓
working_set narrows context
      ↓
one primary agent handles task
      ↓
Critic only if materially justified
      ↓
Recorder only if durable state changed
```

For complex work:

```text
User gives objective
      ↓
Orchestrator creates compact task plan
      ↓
selected agents perform work
      ↓
Integrator only if parallel outputs exist
      ↓
Critic for high-impact result
      ↓
Recorder batches persistent updates
```

---

# 29. Core Design Philosophy

The system began as a way to gain the benefits of specialization:

- better separation of reasoning;
- more reliable review;
- reusable project memory;
- clearer reporting.

The first risk was over-engineering:

```text
more agents
→ more context
→ more model calls
→ slower work
→ faster usage consumption
```

The architecture was therefore changed from:

```text
multi-agent pipeline
```

to:

```text
selective agent framework
```

The current system should be understood as:

> A modular project reasoning framework that activates only the amount of context, specialization, review, and persistence justified by the current task.

That is the central idea to preserve during future optimization.

---

# 30. Optimization Rule Going Forward

When considering any future file, agent, or rule, ask:

1. Does it solve a recurring problem?
2. Does it materially improve accuracy, speed, memory, or traceability?
3. Does an existing component already perform this function?
4. Will it be loaded frequently?
5. Does its benefit justify the additional context and coordination cost?

If the answer to 2 is weak or 3 is yes, do not add it.

The architecture should become smaller when possible, not automatically larger.
