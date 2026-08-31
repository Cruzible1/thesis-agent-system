# Initialization Prompt
Initialize the agent/project structure for this existing project without restarting the work.

Use:
1. The connected Notion project as the detailed existing project source.
2. context.md as the current condensed project context.
3. The files in /agents/ as the agent architecture and operating rules.

First, use the Orchestrator role to understand the existing project and determine its current state.

Then use the Recorder role to populate or update:

- project_config.md
- state.md
- tasks.md
- findings.md
- decisions.md
- sources.md

Rules:
- Preserve the current project direction and progress.
- Do not redo completed work.
- Do not copy the entire Notion project into these files.
- Keep project_config.md limited to stable goals, scope, constraints, deliverables and evaluation criteria.
- Keep state.md as a concise current snapshot.
- Put validated conclusions in findings.md.
- Put only explicitly approved choices in decisions.md.
- Put active and pending work in tasks.md.
- Use sources.md to reference relevant Notion pages or other evidence instead of duplicating their full contents.
- Distinguish facts, findings, assumptions, decisions, risks and unknowns.
- If context.md and Notion disagree, identify the conflict rather than silently choosing one.
- Ask me only about ambiguities that materially affect the project.

After the migration is complete, determine where the project was left off and recommend the next task.

Do not begin a new analysis of the project unless it is required to establish the current state.