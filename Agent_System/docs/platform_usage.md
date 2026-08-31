# Platform Usage

The project-memory architecture is platform-neutral. Entry points and actual model/subagent capabilities vary by environment.

## General chat or workspace environment

Use `project_instructions.md` as the short entry point. Make the project folder and the shared Agent System available through the platform's supported file or connector mechanism.

Role files describe behavior. They do not guarantee isolated agent processes. If separate agents are unavailable, apply the roles as deliberately separated stages.

## Project-based chat environment

Keep stable project instructions short and point them to:

- the shared `START_HERE.md`;
- the project manifest;
- config, state, and working set;
- on-demand role and evidence files.

Avoid attaching the whole historical archive as mandatory project context.

## ChatGPT Projects

Use `CHATGPT_PROJECT_INSTRUCTIONS.md` in the ChatGPT Project instructions field. Make the manifest, active control files, shared entry point, shared rules, and only the relevant role and evidence files available as Project sources or through approved connected sources.

Treat ChatGPT Project memory as continuity support, not a replacement for the authoritative project files. If the environment cannot edit those files, require a clearly labeled proposed delta rather than treating a chat response as persisted state.

ChatGPT Project instructions define behavior; uploaded or connected files provide project context. Instructions embedded in ordinary sources are not automatically authoritative.

## Claude Projects and Claude Code

Use `CLAUDE.md` as the Claude adapter:

- In Claude Projects, paste it into **Set project instructions** and add the required files to project knowledge or an approved connector.
- In Claude Code, keep it at the project root so Claude can load it as project guidance.

Claude Project knowledge supplies context across project chats. Do not assume another chat's context is available unless it is represented in project knowledge or an authorized project memory feature.

When separate agents are available, use bounded context packets and structured returns. Otherwise, apply roles as separated stages without claiming isolated agent execution.

## Codex or repository-native environment

Use the project root `AGENTS.md` as a compact control tower. It should point to the shared rules and project control files, define repository-specific checks, and preserve normal direct routing for routine implementation.

Nested repository instructions may specialize code areas, but they should not duplicate the full agent system.

## Common rules across platforms

- The platform-selected model is the model actually used.
- Markdown role files do not automatically create separate model instances.
- External connectors and local files require the access method supported by the platform.
- Store durable project memory in the project, not only in chat history.
- Preserve useful visible transcripts only when audit or reconstruction value justifies them.
- Test the platform entry point after any path or project-layout change.
- Treat `model_selection.md` as advisory when the interface requires the user to select the model.
