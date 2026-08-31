# Working Set

This file defines the smallest context subset needed for the current objective.

```yaml
as_of: YYYY-MM-DD
owner: <owner>
current_phase: <phase>
current_objective: <objective>
expires_or_review_on: <date or milestone>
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

- <path, link, or system location> — <why relevant>

## Required constraints

- <constraint that must not be lost during compression>

## Known unknowns

- <unknown>

## Explicitly excluded context

- <old phase, superseded draft, unrelated source, or completed work>

## History retrieval triggers

- Open `<RUN-NNN>` if <condition>.
- Inspect the history index if a task asks why a current decision exists.

## Refresh rule

Update this file when the objective, phase, active dependency set, or material risk changes. Remove stale pointers rather than appending forever.
