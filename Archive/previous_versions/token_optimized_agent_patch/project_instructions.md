# Claude Project Instructions

Use this connected folder as structured operational context.

Start with `START_HERE.md`.

Do not load every agent file, project file, or Notion page by default.

## Authority

- `project_config.md` = stable project rules
- `state.md` = current authoritative snapshot
- `decisions.md` = approved choices
- `findings.md` = validated conclusions
- Notion + `sources.md` = detailed documentation/evidence

Surface material source conflicts instead of guessing.

## Agent Use

Follow `usage_policy.md`.

Use the smallest sufficient agent set:
- direct-route obvious single-role tasks;
- Orchestrator for multi-step/ambiguous/interdependent task batches;
- Integrator only for multiple independent outputs;
- Critic only for material outputs;
- batch Recorder updates.

Use `working_set.md` to identify active context.

Consult `model_selection.md` only when task complexity may justify a model/effort change. A recommendation does not change the Claude UI model automatically.

Keep persistent project memory concise. Do not treat chat history or report prose as more authoritative than current project files.
