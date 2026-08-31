# Context Packet — TASK-NNN

```yaml
packet_version: 1
task_id: TASK-NNN
parent_task: <TASK-NNN or null>
parent_agent: <role>
assigned_role: <role or specialist>
usage_mode: <direct|economy|balanced|thorough|initialization>
created: YYYY-MM-DD
```

## Objective

<One bounded, independently completable outcome.>

## Why this task exists

<Short dependency or decision context.>

## Relevant context

```yaml
project_phase: <phase>
tasks: []
findings: []
decisions: []
assumptions: []
risks: []
sources: []
runs: []
files: []
```

## Constraints

- <must or must not>

## Known unknowns

- <unknown>

## Retrieval permission

- May inspect: <bounded locations or IDs>
- Must request before: <scope expansion or restricted source>
- Historical trigger: <when to inspect history index/run>

## Expected output

- <answer, artifact, evidence, or verification>
- Use `subagent_result.template.md` structure.

## Acceptance criteria

- [ ] <criterion>

## Stop conditions

- <missing evidence, conflict, authority, or scope boundary>

## Return to parent

Return the result, evidence, assumptions, concise reasoning summary, confidence, contradictions, unresolved questions, artifacts, and memory candidates. Do not persist project memory unless explicitly authorized.
