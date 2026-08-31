# Project Overrides

Use this directory for project-specific differences from a global role.

Rules:

- Write only the delta, not a full copy of the global role.
- State the base role, project ID, owner, and review date.
- Prefer added context, criteria, constraints, or output fields.
- Do not silently weaken global safety, evidence, authorization, or memory rules.
- List active overrides in `project_manifest.md`.

Example: an Analyst may need additional project criteria such as implementation effort, maintenance burden, or compatibility with an existing system.
