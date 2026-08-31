# Working Set

This file defines the smallest context subset needed for the current objective.

```yaml
as_of: YYYY-MM-DD
owner: <owner>
current_phase: initialization
current_objective: Establish a verified project baseline.
expires_or_review_on: After initialization approval
```

## Active records

```yaml
tasks: []
findings: []
decisions: []
assumptions: []
risks: []
sources: []
runs: []
```

## Active files and external locations

- `project_manifest.md` — system and project routing.
- `control/project_config.md` — scope and project rules.
- `<existing evidence location>` — replace during setup.

## Required constraints

- Do not invent missing project history.
- Separate confirmed facts from assumptions and findings.

## Known unknowns

- Which existing sources are authoritative?
- Which previous decisions can be reconstructed reliably?

## Explicitly excluded context

- None until the initialization inventory is complete.

## History retrieval triggers

- Inspect the history index when reconstructing any prior decision or milestone.
- Open raw transcripts only if structured records cannot answer a material question.

## Refresh rule

Replace this initialization working set after the baseline is approved. Remove stale pointers rather than appending forever.
