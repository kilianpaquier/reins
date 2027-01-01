---
applyTo: "**/AGENTS.md,**/AGENTS.md.*,**/CLAUDE.md,**/CLAUDE.md.*,**/GEMINI.md,**/GEMINI.md.*,**/copilot-instructions.md,**/copilot-instructions.md.*,**/*.instructions.md,**/*.instructions.md.*,**/*.prompt.md,**/*.prompt.md.*,**/*.agent.md,**/*.agent.md.*,**/*.mdc,**/*.mdc.*,**/skills/**/*.md,**/skills/**/*.md.*,**/agents/*.md,**/agents/*.md.*,**/commands/**/*.md,**/commands/**/*.md.*,**/.claude/rules/**/*.md,**/.claude/rules/**/*.md.*"
description: Agent doc conventions (AGENTS.md, rule files, skills)
globs: ["**/AGENTS.md", "**/AGENTS.md.*", "**/CLAUDE.md", "**/CLAUDE.md.*", "**/GEMINI.md", "**/GEMINI.md.*", "**/copilot-instructions.md", "**/copilot-instructions.md.*", "**/*.instructions.md", "**/*.instructions.md.*", "**/*.prompt.md", "**/*.prompt.md.*", "**/*.agent.md", "**/*.agent.md.*", "**/*.mdc", "**/*.mdc.*", "**/skills/**/*.md", "**/skills/**/*.md.*", "**/agents/*.md", "**/agents/*.md.*", "**/commands/**/*.md", "**/commands/**/*.md.*", "**/.claude/rules/**/*.md", "**/.claude/rules/**/*.md.*"]
paths: ["**/AGENTS.md", "**/AGENTS.md.*", "**/CLAUDE.md", "**/CLAUDE.md.*", "**/GEMINI.md", "**/GEMINI.md.*", "**/copilot-instructions.md", "**/copilot-instructions.md.*", "**/*.instructions.md", "**/*.instructions.md.*", "**/*.prompt.md", "**/*.prompt.md.*", "**/*.agent.md", "**/*.agent.md.*", "**/*.mdc", "**/*.mdc.*", "**/skills/**/*.md", "**/skills/**/*.md.*", "**/agents/*.md", "**/agents/*.md.*", "**/commands/**/*.md", "**/commands/**/*.md.*", "**/.claude/rules/**/*.md", "**/.claude/rules/**/*.md.*"]
trigger: glob
---

# Agent docs

These rules cover the files an agent reads (AGENTS.md, CLAUDE.md, rule files, skills, agents, commands, prompts), and win over the markdown rules in a conflict.
Run the `devkit:agents-doc` skill, where the skill is available, before you plan or make an edit of these files, even to change one word after a correction.

- Write only lines that make the agent act differently than it would by default.
- Write each rule in one place only and point to it from elsewhere, but repeat in a shipped skill the rules it needs, since a skill must also work without the rule files.
- Leave out what one read of the repository or tool shows (a manifest, `--help`, the layout), and write what none of them says (a convention, a reason, a trap).
- Write what is true in any repository, and the kind of mistake rather than the incident that showed it, in a file shipped to other repositories (a rule file, a skill).
- Mark an example with *e.g.*, keep it free of any repository's details, and make clear that it isn't the full list.
- Add a new fact to the line that already covers the subject, and add a line only if it helps more than the words and time it costs in each session.
- Propose a deletion that goes beyond the request, and wait for the user's approval.
- End each step of a procedure by saying when the step is done (*e.g.* "Done when ...").
- Test a new rule that has several steps or an exception by giving its text to a fresh subagent, since your own session still runs the installed version.
- Write one idea per bullet, a rule and its exception together, and number the steps of a procedure that run in order.
- Write a command so that it runs as is, and note any flag or odd behaviour that would make an agent misread its result.
- Reword what the user wrote so that it fits the file.
