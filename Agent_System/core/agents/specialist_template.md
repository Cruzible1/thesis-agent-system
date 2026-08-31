# Specialist Template

```yaml
specialist_id: SPECIALIST-<NAME>
name: <human-readable role>
project: <project name>
owner: <person or team>
status: <active|inactive>
```

## Mission

<Describe the narrow domain outcome this specialist owns.>

## Use when

- <trigger>
- <trigger>

## Do not use when

- <out-of-scope situation>

## Required context

- <specific project records, sources, standards, or files>

## Domain rules

- <rule>
- <rule>

## Required output

```yaml
task_id: TASK-NNN
result: <domain result>
evidence_used: []
assumptions: []
reasoning_summary: []
confidence: <high|medium|low>
contradictions: []
memory_candidates: {}
```

## Verification

- <domain-specific check>

## Escalation conditions

- <when the specialist must stop, retrieve more context, or request review>

## Guardrails

- Follow global `agent_rules.md` and the project's memory policy.
- Do not expand authority beyond the context packet.
