# Repository instructions

These rules apply to AGENTS.md, CLAUDE.md, GEMINI.md, copilot-instructions.md and the other files a repository keeps for every agent.

## Placement

- The root file holds what applies to every change.
- A nested instruction file holds a rule about one subtree, in the lowest directory shared by every file it applies to, when the runtimes in use load nested files.
- A doc of its own holds a long procedure or a format spec, linked from the root file with a pointer saying when to read it ("Read it before ...").
- Ask before creating a nested instruction file, a doc, a rule file or a skill, since it changes what every session loads.
- A recurring task the user triggers belongs in a skill rather than in a doc.

## Size

Check each section of the root file instead of counting lines.

- A section that applies to every task stays, however long it is.
- A section that applies to one kind of task (*e.g.* releases, migrations, one subtree) moves to its narrower home.
- Propose the move in the report, and apply it only once the user agrees.

## AGENTS.md and CLAUDE.md

When the repository has both with overlapping content:

- Move the content into AGENTS.md.
- Delete CLAUDE.md once the user agrees, since [**Claude Code**](https://code.claude.com) reads AGENTS.md natively.
- When the user declines the deletion, keep CLAUDE.md as it is and say that **Claude Code** may not read the moved content.
- Never replace it with an `@AGENTS.md` import or a symlink.
