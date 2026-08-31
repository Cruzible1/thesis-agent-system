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

## Do not use when

- <out-of-scope situation>

## Required context

- <specific records, sources, standards, or files>

## Domain rules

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

- <when to stop, retrieve more context, or request review>

## Guardrails

- Follow the global agent rules and project memory policy.
- Do not expand authority beyond the context packet.
