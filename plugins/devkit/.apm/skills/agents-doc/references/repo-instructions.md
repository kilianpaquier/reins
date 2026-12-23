# Repository instructions

These rules apply to AGENTS.md, CLAUDE.md, GEMINI.md, copilot-instructions.md and the other files a repository keeps for every agent.

## Placement

- Put what applies to every change in the root file.
- Put a rule about one part of the tree in a nested file, in the lowest directory that contains every file it applies to, but only for runtimes that load nested files.
- Put a long procedure or a format spec in a doc of its own, linked from the root file with a line that says when to read it ("Read it before ...").
- Ask before you create a nested instruction file, a doc, a rule file or a skill, since each of them changes what every session loads.
- Put a task the user starts again and again in a skill rather than in a doc.

## Size

Check each section of the root file instead of counting lines.

- Keep in the root file a section that applies to every task, even a long one.
- Propose in the report to move a section about one kind of task (*e.g.* releases, migrations, one part of the tree) to a more specific file, and move it only once the user agrees.

## AGENTS.md and CLAUDE.md

Follow these steps for a repository that has both, with repeated content:

- Move the content of CLAUDE.md into AGENTS.md.
- Delete CLAUDE.md once the user agrees, since [**Claude Code**](https://code.claude.com) reads AGENTS.md itself.
- Keep CLAUDE.md for a user who refuses the deletion, and tell them that **Claude Code** may not read the moved content.
- Never replace CLAUDE.md with an `@AGENTS.md` import or a symlink.
