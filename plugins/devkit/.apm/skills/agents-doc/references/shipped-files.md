# Shipped files

These rules apply to a rule file, a skill, an agent or a hook shipped outside one repository (user-level rules, a rule package, a plugin), which many repositories load.

## Generality

- Write what is true in a repository you've never opened, and describe the kind of mistake, not the incident, file or tool that showed it.
- Name a repository's checks by what they do (its tests, its doc checks, its hooks), since some repositories lack a given tool, and name a check's tool only in a skill made to run it.
- Mark an example with *e.g.*, keep it free of any repository's or session's details, and make clear that it isn't the full list.
- Say, next to a feature only some runtimes have (a skill, plan mode), what to do without that feature.
- Call another rule file by its role ("the language rule files"), since each runtime installs it under another name.
- Write an exception for one task in the rule it changes.
- Leave the writing style of a skill to the rule files, named by their role, and make sure the skill still works in a runtime without those files.

## Rule files

- Copy the frontmatter keys of a sibling, since each runtime reads its own, and give all the glob keys the same value.
- Leave the glob keys out of a rule that must always load, and keep the sibling's always-on keys (*e.g.* `alwaysApply`, `trigger: always_on`).
- Check each section of a file that always loads, and move one about a single kind of task to a rule with globs or a skill, once the user agrees.

## Skills

- Copy the frontmatter keys of a sibling skill.
- Write the `description` of a skill the model starts itself as the trigger, with the key words first and one trigger per kind of request it handles.
- Write the `description` of a skill only the user starts (`disable-model-invocation: true`) as a one-line summary.
- Keep in the body of a skill only the steps and what every run needs, and end each step by saying when the step is done (*e.g.* "Done when ...").
- Move what only some runs of a skill need to a linked `references/` file.

## Agents

- Copy the frontmatter keys of a sibling agent, and give the agent only the tools its job needs.
- Write in the agent what it does, when it stops and what its report holds, and leave to the lead's instructions when to start it and on which model.
- Make the agent run an existing skill instead of repeating the steps of that skill.
- Repeat in the agent the safety limits its job needs, since some agents start without the rule files.

## Hooks

- Keep the rule behind a hook in the rule files too, since some runtimes run no hook.
- Say in the message of a hook that blocks a call what the agent should do instead.
