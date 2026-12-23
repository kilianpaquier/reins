---
alwaysApply: false
applyTo: "**/AGENTS.md,**/AGENTS.md.*,**/CLAUDE.md,**/CLAUDE.md.*,**/GEMINI.md,**/GEMINI.md.*,**/copilot-instructions.md,**/copilot-instructions.md.*,**/*.instructions.md,**/*.instructions.md.*,**/*.prompt.md,**/*.prompt.md.*,**/*.agent.md,**/*.agent.md.*,**/*.mdc,**/*.mdc.*,**/skills/**/*.md,**/skills/**/*.md.*,**/agents/*.md,**/agents/*.md.*,**/commands/**/*.md,**/commands/**/*.md.*,**/.claude/rules/**/*.md,**/.claude/rules/**/*.md.*"
description: Agent doc conventions (AGENTS.md, rule files, skills)
globs: ["**/AGENTS.md", "**/AGENTS.md.*", "**/CLAUDE.md", "**/CLAUDE.md.*", "**/GEMINI.md", "**/GEMINI.md.*", "**/copilot-instructions.md", "**/copilot-instructions.md.*", "**/*.instructions.md", "**/*.instructions.md.*", "**/*.prompt.md", "**/*.prompt.md.*", "**/*.agent.md", "**/*.agent.md.*", "**/*.mdc", "**/*.mdc.*", "**/skills/**/*.md", "**/skills/**/*.md.*", "**/agents/*.md", "**/agents/*.md.*", "**/commands/**/*.md", "**/commands/**/*.md.*", "**/.claude/rules/**/*.md", "**/.claude/rules/**/*.md.*"]
paths: ["**/AGENTS.md", "**/AGENTS.md.*", "**/CLAUDE.md", "**/CLAUDE.md.*", "**/GEMINI.md", "**/GEMINI.md.*", "**/copilot-instructions.md", "**/copilot-instructions.md.*", "**/*.instructions.md", "**/*.instructions.md.*", "**/*.prompt.md", "**/*.prompt.md.*", "**/*.agent.md", "**/*.agent.md.*", "**/*.mdc", "**/*.mdc.*", "**/skills/**/*.md", "**/skills/**/*.md.*", "**/agents/*.md", "**/agents/*.md.*", "**/commands/**/*.md", "**/commands/**/*.md.*", "**/.claude/rules/**/*.md", "**/.claude/rules/**/*.md.*"]
trigger: glob
---

# Agent docs

These rules cover the files an agent reads (AGENTS.md, CLAUDE.md, rule files, skills, agents, commands, prompts), and win over the markdown rules in a conflict.
Run the `devkit:agents-doc` skill on any of these files, and the `writing-for-agents` skill for the writing, where they are available.

- Write only lines that make the agent act differently than it would by default.
- Write each rule as a positive order that starts with its verb, in simple and common words, and keep "never" for a safety limit.
- Fold a condition into the order (*e.g.* "Ask before adding a dependency"), and start with "When" or "If" only for a rule that makes no sense otherwise.
- Make each bullet clear on its own, by naming a thing again instead of pointing to another bullet with "it" or "that one".
- Give an idea that comes back one common word, and use that word each time instead of explaining the idea again.
- Write each rule in one place only, and point to that place from any other that needs the rule.
- Leave out what one read of the repository or tool shows (a manifest, `--help`, the layout), and write what none of them says (a convention, a reason, a trap).
- Write what is true in any repository, and the kind of mistake rather than the incident that showed it, in a file shipped to other repositories (a rule file, a skill).
- Mark an example with *e.g.*, keep it free of any repository's details, and make clear that it isn't the full list.
- Add a new fact to the line that already covers the subject, and let the file grow only for a fact that is worth it.
- Propose a deletion that goes beyond the request, and wait for the user's approval.
- End each step of a procedure by saying when the step is done (*e.g.* "Done when ...").
- Test a changed rule or skill in a new session, since a runtime loads them at its start.
- Write one idea per bullet, a rule and its exception together, and number the steps of a procedure that run in order.
- Write a command so that it runs as is, and note any flag or odd behaviour that would make an agent misread its result.
- Reword what the user wrote so that it fits the file.
