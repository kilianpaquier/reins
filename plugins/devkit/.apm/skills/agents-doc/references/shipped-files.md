# Shipped files

These rules apply to a rule file or a skill shipped outside one repository (user-level rules, a rule package, a plugin), which many repositories load.

## Generality

- Write what holds in a repository the reader never opened, naming the class of mistake rather than the incident, file or tool that showed it.
- Name a repository's checks by role (its tests, its doc checks, its hooks), never by a tool some repositories lack, keeping only a tool the skill drives by design.
- Keep each example neutral of any repository or session, mark it as an example (*e.g.*), and keep it from reading as the full list.
- Name a runtime-only mechanism (a skill, plan mode) next to a neutral fallback.
- Refer to another rule file by its role ("the language rule files"), since each runtime installs it under another name.
- Record a task-specific exception in the rule it relaxes.
- Keep a skill's method self-contained, and leave style to the rule files, naming them by role, so the skill still runs without them.

## Rule files

- Copy a sibling's frontmatter keys, since each runtime reads its own, and give the glob keys the same value in each.
- Omit the glob keys on a rule that must always load, keeping the sibling's always-on keys (*e.g.* `alwaysApply`, `trigger: always_on`).
- Put behaviour for every task in the always-loaded rule, a convention for one kind of file in a glob-scoped rule, and a procedure for one kind of task in a skill.
- Check each section of an always-loaded rule: one that applies to every task stays, and one for one kind of task moves to a glob rule or a skill once the user agrees.

## Skills

- Copy a sibling skill's frontmatter keys.
- Write a model-invoked skill's `description` as its trigger, front-loaded, with one trigger per kind of request it handles.
- Write a user-invoked skill's `description` (`disable-model-invocation: true`) as a one-line summary.
- Keep the body to the steps and what every run needs, each step ending on a done criterion, and move reference that only some runs need to a linked `references/` file.
