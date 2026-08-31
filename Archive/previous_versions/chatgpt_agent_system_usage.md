# Using the Agent System in the ChatGPT App

version: 1.0
scope: normal Chat, ChatGPT Projects, Work, and Codex

## Core Principle

Use the same project architecture across ChatGPT, but change **how much of it is active** depending on the environment.

The agent files are reusable role definitions. They do not need to be invoked for every task.

```text
simple task
→ direct role

complex task
→ Orchestrator + selected roles

durable project change
→ Recorder

important output
→ Critic when justified
```

---

# 1. Normal Chat

## Best For

- quick questions;
- brainstorming;
- isolated analysis;
- one-off research;
- simple coding help;
- reviewing a small piece of work;
- tasks that do not require persistent project state.

## Recommended Agent Use

Use direct routing.

```text
fact / verification
→ Researcher

comparison / interpretation
→ Analyst

build / calculate / transform
→ Executor

important review
→ Critic

writing
→ Writer
```

Avoid loading the full agent system for ordinary chat tasks.

## Prompt Style

```text
TASK
What you want done.

CONTEXT
Only information required for the task.

CONSTRAINTS
Anything that must or must not happen.

OUTPUT
What you want returned.
```

Example:

```text
Use the Analyst role.

TASK
Compare option A and B.

CONTEXT
Use the information in this chat.

CONSTRAINTS
Prioritize implementation effort and maintainability.

OUTPUT
Give the recommendation and main trade-offs.
```

## What Not to Use by Default

Usually skip:

- Orchestrator;
- Integrator;
- Recorder;
- persistent state files;
- full project context.

Normal Chat should stay lightweight.

---

# 2. ChatGPT Projects

## Best For

- ongoing projects;
- repeated work on the same subject;
- projects with files and instructions;
- research;
- planning;
- analysis;
- reports;
- projects where state should persist across chats.

A ChatGPT Project can keep related chats, files, and project instructions together.

## Recommended Project Structure

```text
Project_Name/
│
├── START_HERE.md
├── usage_policy.md
├── model_selection.md
├── working_set.md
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
│   ├── orchestrator.md
│   ├── researcher.md
│   ├── analyst.md
│   ├── executor.md
│   ├── integrator.md
│   ├── critic.md
│   ├── recorder.md
│   ├── writer.md
│   └── specialist_template.md
│
├── specialists/
├── working/
├── analysis/
├── data/
├── outputs/
└── report/
```

## Project Authority

```text
project_config.md
= stable project rules

state.md
= current authoritative snapshot

working_set.md
= current relevant context

findings.md
= validated conclusions

decisions.md
= approved choices

sources.md
= evidence provenance
```

## Default Usage

Use `Economy` mode for most daily work.

```yaml
default_mode: economy

prefer_single_agent: true
orchestrator: only_if_multi_step_or_unclear
integrator: only_if_parallel_outputs
critic: only_if_material
recorder: batch_updates
context: task_specific
```

## Normal Project Prompt

You usually do not need to assign the whole agent chain.

Example:

```text
TASK
Determine which automation option should be prioritized.

CONTEXT
Use the current project state and active working set.

CONSTRAINTS
Prioritize impact, feasibility, maintenance burden, and implementation effort.

OUTPUT
Give the recommendation and update persistent project memory only if something materially changed.
```

The system should decide whether this needs:

```text
Analyst
```

or:

```text
Researcher
→ Analyst
→ Critic
→ Recorder
```

## Initialization

For an existing project being reconstructed from previous chats, Notion, legacy context files, or other sources:

```text
Orchestrator
→ Researcher / Analyst
→ Integrator
→ Critic
→ Recorder
```

Use broad context only for this initialization phase.

After initialization, return to selective loading.

---

# 3. Work in the ChatGPT App

## Best For

- longer multi-step tasks;
- research and analysis;
- finished deliverables;
- documents;
- spreadsheets;
- presentations;
- reports;
- work involving multiple files;
- tasks that benefit from more autonomous execution.

Work can also use the context of a ChatGPT Project.

On desktop, Work can use local files and folders when permission is granted.

## How the Agent System Fits

Work is the best environment for the **full project architecture**.

Use:

```text
START_HERE.md
↓
usage_policy.md
↓
project_config.md + state.md + working_set.md
↓
selected agents only
↓
Critic if material
↓
Recorder if durable state changed
```

## Recommended Behavior

- keep the complete agent architecture available;
- load only the relevant role definitions;
- use Orchestrator for real multi-step work;
- batch Recorder updates;
- use Critic selectively;
- keep `working_set.md` current to reduce file and context loading.

---

# 4. Codex

## Best For

- software projects;
- repository work;
- debugging;
- refactoring;
- tests;
- command execution;
- code review;
- technical implementation.

Codex can work with local folders, repositories, terminals, and developer tools.

## Recommended Structure

Keep the same project memory system:

```text
project_config.md
state.md
working_set.md
tasks.md
findings.md
decisions.md
sources.md
```

Keep the agent roles if useful:

```text
agents/
├── analyst.md
├── executor.md
├── critic.md
├── researcher.md
├── orchestrator.md
└── ...
```

For coding repositories, add:

```text
AGENTS.md
```

at the repository root.

## Purpose of AGENTS.md

`AGENTS.md` should be the Codex-specific entry point.

Keep it short.

Example:

```markdown
# Codex Project Instructions

Use the smallest sufficient context.

Read:
1. project_config.md
2. state.md
3. working_set.md when relevant

Follow usage_policy.md.

For routine coding tasks, use Executor behavior directly.

Use Orchestrator only for large, ambiguous, or multi-part tasks.

Use Critic for important code changes, architecture, or final review.

Run relevant tests after modifying code.

Do not load all agent files or project documentation by default.
```

## Typical Codex Routing

### Simple code change

```text
Executor
→ tests
```

### Important implementation

```text
Executor
→ Critic
→ tests
→ Recorder if durable project state changed
```

### Architecture change

```text
Analyst / Specialist
→ Critic
→ Executor
```

### Large refactor

```text
Orchestrator
→ selected workstreams
→ Integrator if needed
→ Critic
→ Executor / tests
```

Codex should generally be **Executor-heavy**.

Do not force the full consulting-style workflow onto routine code changes.

---

# 5. Which Environment to Use

| Situation | Best Environment |
|---|---|
| Quick question | Normal Chat |
| Brainstorming | Normal Chat |
| One-off analysis | Normal Chat |
| Ongoing project | ChatGPT Project |
| Persistent project context | ChatGPT Project |
| Complex multi-step project task | Work |
| Report / deliverable creation | Work |
| Local-folder project work | Work on desktop |
| Software development | Codex |
| Repository modification | Codex |
| Tests / terminal / code review | Codex |

---

# 6. Agent Depth by Environment

| Environment | Default Agent Depth |
|---|---|
| Normal Chat | Single agent |
| Project + Chat | Single agent / Economy |
| Project + Work | Economy / Balanced |
| Major project task | Balanced / Thorough |
| Initialization | Thorough |
| Codex routine coding | Executor-first |
| Codex architecture/refactor | Balanced / Thorough |

---

# 7. Token and Speed Rules

Across all ChatGPT environments:

1. Direct-route obvious tasks.
2. Do not load all agent files by default.
3. Use `working_set.md` to limit active project context.
4. Batch related small tasks.
5. Batch Recorder updates.
6. Use Critic only for material outputs.
7. Use Integrator only for genuinely independent outputs.
8. Keep Orchestrator for multi-step or unclear work.
9. Do not store every small edit in persistent memory.
10. Prefer delta updates instead of rewriting whole files.

---

# 8. Persistence Threshold

Persist only information that affects future work.

## Persist

- confirmed facts;
- validated findings;
- approved decisions;
- material assumptions;
- material risks;
- important unresolved questions;
- major task/status changes;
- project phase changes.

## Usually Do Not Persist

- grammar edits;
- formatting;
- temporary calculations;
- exploratory ideas;
- minor task activity;
- intermediate drafts;
- reasoning that does not affect future work.

Rule:

> Do not store activity. Store state changes.

---

# 9. Portable Architecture

The same core files can be used in Claude and ChatGPT.

```text
Portable
├── project_config.md
├── state.md
├── working_set.md
├── usage_policy.md
├── findings.md
├── decisions.md
├── tasks.md
├── sources.md
└── agents/

Platform-specific
├── Claude project instructions
├── ChatGPT project instructions
└── AGENTS.md for Codex repositories
```

The project architecture stays stable.

Only the platform-control layer changes.

---

# 10. Default Operating Rule

```text
Normal Chat
→ direct role

ChatGPT Project
→ persistent context + Economy mode

Work
→ coordinated project execution when needed

Codex
→ Executor-first software workflow

Initialization
→ broad reconstruction once, then return to selective loading
```

The objective is not to use as many agents as possible.

The objective is to use the smallest agent/context combination that preserves the required accuracy.
