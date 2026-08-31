# <Role> Override — <Project>

```yaml
base_role: <global role filename>
project_id: PROJECT-<ID>
status: <active|inactive>
owner: <owner>
last_reviewed: YYYY-MM-DD
```

This file contains only project-specific differences. Do not copy the complete global role definition.

## Additional triggers

- <project-specific reason to use this role>

## Additional required context

- <project record or source>

## Additional criteria

- <criterion>

## Additional constraints

- <constraint>

## Output additions

- <required project-specific field>

## Conflict notes

Project overrides may specialize global behavior but must not silently weaken shared safety, evidence, authorization, or memory rules.
