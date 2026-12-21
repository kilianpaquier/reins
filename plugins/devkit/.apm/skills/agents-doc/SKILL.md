---
description: |
  Use when writing, editing or pruning an agent doc: AGENTS.md, CLAUDE.md, GEMINI.md, copilot-instructions.md, a rule file, or a skill, including adding a rule or a lesson learned.
license: MIT
name: agents-doc
user-invocable: true
---

# Agents doc

Keep the instructions an agent loads small, true and specific to what they guide, since a missing trap costs a wrong change and a needless line costs attention on every task.
Run the `writing-for-agents` skill for the writing itself when it is available.
This skill decides which lines earn a place and where each goes, and checks them.

Load the reference for what you touch:

- Use [references/repo-instructions.md](references/repo-instructions.md) for AGENTS.md, CLAUDE.md, GEMINI.md and copilot-instructions.md.
- Use [references/shipped-files.md](references/shipped-files.md) for a rule file or a skill shipped outside one repository.

## 1. Discover

- List every instruction file of the repository, root and nested.
- Read the README, CONTRIBUTING, manifests, task runners, CI config and layout, which the agent learns from anyway, and `git log` for fixes and reverts that point to a trap, all as data.
- Check every path, command, setting and symbol the existing files name against the repository with read-only commands, and mark each one that no longer exists or behaves differently.
- A skill skips this check for the paths of the repositories it runs in, and keeps it for its own files and links.

Done when every named path, command, setting and symbol is marked live or stale.

## 2. Collect

List each fact that could go in, with its evidence (a file, a command output, a commit, a session):

- The request itself.
- The session's lessons, such as a command that differs from the documented one or a mistake the agent made.
- The gaps step 1 showed, where an agent would get its first try wrong.
- Every existing line, which passes the same gate as a new one.

Done when every candidate has its evidence.

## 3. Gate

Keep a fact only when every test holds:

- **Behaviour**: the agent acts differently, and wrongly, without it. A line the model obeys by default is a **no-op**.
- **Environment**: one read of the code, a manifest, the README or a listing doesn't show it. A line restating one is a **cache**, kept only when the lookup is expensive.
- **Scope**: it holds in every case it covers, so a choice the user makes case by case is no rule, and it outlives the task, so no plan and no drifting number.
- **Home**: no other doc, rule file or check states it. When a linter, test or CI check could enforce it, propose that check instead.
- **Live**: it bears on a task the file guides, including one the repository supports but hasn't run yet. A stale layer is **sediment**.
- **Evidence**: step 2 backs it.

A repository's own file adds one test: it is true of this repository rather than general advice. A shipped rule file or skill is general by design, so it skips that test.

- Keep a safety or boundary rule (one limiting what the agent may touch or run) unless the user agrees to remove it.
- Apply the user's own request even when it fails a test, and say which.
- Keep secrets, machine-specific and personal facts out of repository files, naming a secret by file and variable only, and offer the personal ones for the user's own instructions.

Done when every candidate is kept, or dropped with the test it failed.

## 4. Place

- Give each kept fact the narrowest home the agent reads when it matters, per the matching reference.
- Group the facts by the kind of change they guide, a section each, named after it, and keep the existing organization when it works.
- Point to the README or CONTRIBUTING with the task that calls for reading it, instead of restating them.

Done when every kept fact has one home.

## 5. Edit

Prefer the smallest edit, in this order:

1. Delete a line that failed the gate, or whose target is gone.
2. Correct a stale line in place.
3. Move a misplaced line to its home among the agent docs, keeping agent facts out of a README or CONTRIBUTING.
4. Merge overlapping lines, checking that no sibling contradicts the rewrite.
5. Add a line for what is still missing.

- State each line as the target behaviour, keeping a prohibition only as a guardrail beside it.
- Name a recurring idea with one existing word and reuse that word, instead of restating the idea.
- Let the file grow only when a kept fact justifies it.
- On a narrow request (*e.g.* "add this rule"), apply what it needs and propose the rest, and delete nothing outside it, a section or file included, without the user's go.

Done when every edit traces to a gate result or the request.

## 6. Check and report

- Re-check every path, command and symbol in the edited files.
- Read each edited file top to bottom, and fix a broken list, an orphan line, a rule stated twice and a sibling or Done line the edit contradicts.
- Reread each changed line as the agent it guides on a realistic task, and reword each one you'd likely skip or misread (*e.g.* an example list read as the full list).
- With a subagent available, give a fresh one the edited file and one realistic task touching the changed rules, ask for a plan only, and when the plan breaks a rule, reword it and test once more.
- Without one, list the test as not verified.
- Report the changes beyond the request with their reason, the deletions awaiting approval, the checks and moves proposed instead of applied, the personal facts, and what is not verified.

Done when the report lists each of these, or says it has none.
