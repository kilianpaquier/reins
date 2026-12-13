# devkit

These skills cover the daily development tasks. They read the code before they write anything, and they check with you wherever a wrong guess would be costly.
You get features built from exploration to review, reviews of verified findings and documentation that stays accurate.

## Skills

| Skill            | Invocation                     |
| ---------------- | ------------------------------ |
| `agents-doc`     | `/agents-doc` or automatic     |
| `change-review`  | `/change-review` or automatic  |
| `code-review`    | `/code-review` or automatic    |
| `doc`            | `/doc` or automatic            |
| `feature`        | `/feature` or automatic        |
| `merge-train`    | `/merge-train` or automatic    |
| `remote-cleanup` | `/remote-cleanup` or automatic |
| `retro`          | `/retro` or automatic          |

### `feature`

Tell it which feature you want and it investigates the code, then builds the smallest change that meets the standards the code review checks.
It offers you one review rather than running review loops on its own,
and builds once you answer its open questions, or plans in plan mode or when you ask for no edits.
Ask it to bring an area to the standards instead and it applies the cheap fixes and lists the costly ones.

### `change-review`

Point it at one or several open change requests and it reviews them. It posts each finding as an inline comment on its line, and leaves a verdict comment on the forge.
It hands you back the change requests grouped as approve, request changes or comment only, each with its checks and whether a comment blocks the merge, and approves only the ones you name.

### `merge-train`

Name the open change requests (merge requests on GitLab, pull requests on GitHub) and it approves and merges them through the forge, in the order you choose, after resolving each branch's conflicts.
It uses the forge's merge train, merge queue or stack where one is set up, and reports any refusal with the forge's message.
The GitHub stack path needs the `gh-stack` extension, installed with `gh extension install github/gh-stack`.

### `remote-cleanup`

Point it at the branches and tags to delete and it lists the merged or stale ones with the guards that protect them, such as protected branches, protected tags, push rules and rulesets.
Each guard is lifted only with your approval, then restored once the deletes are done, and it reads the refs back to confirm they are gone.

### `code-review`

Point it at your diff, a merge or pull request, a branch or a path and it reviews the change without touching it,
and since Claude Code has its own built-in `/code-review`, you reach this one through `/devkit:code-review`.
On any agent runtime, it writes each finding as a [Conventional Comment](https://conventionalcomments.org/) backed by a failure scenario, from the most critical to the least critical.

### `doc`

Reach for it when you write or edit a README, a CONTRIBUTING file, a docs site page or code doc comments.
It changes only the part you name, in the voice of the page's author, and reviews the existing text before placing new content.

### `agents-doc`

Use it on AGENTS.md, CLAUDE.md, other agent rule files and skills.
It keeps only what an agent couldn't learn from the repository anyway, and it checks every path and command the file names.

### `retro`

Give it a date, a date range or `all` and it finds the prompts where you corrected the agent in those sessions, then traces each one to the rule, skill or config behind it.
It plans a rework of the rules behind your corrections, with each file's line delta, rather than new lines.

## Agents

Once you approve a plan, the main session hands the legwork to these agents and comes back to you only for a decision that is yours.
It starts each on a cheaper model than its own when the runtime lets it choose.

| Agent                | Role                                                     | Model tier                               |
| -------------------- | -------------------------------------------------------- | ---------------------------------------- |
| `devkit:researcher`  | Looks up official docs and returns the quoted lines      | Fastest                                  |
| `devkit:implementer` | Builds a plan piece, deciding what the piece leaves open | Mid                                      |
| `devkit:executor`    | Applies a plan piece exactly as written                  | Fastest                                  |
| `devkit:verifier`    | Checks the finished build against the plan, read-only    | Fastest, mid after an implementer piece  |

## Installation

**Native plugin (recommended)**:
```sh
my-agent plugin marketplace add kilianpaquier/reins
my-agent plugin install devkit@reins
```

**APM package**:
```sh
apm install kilianpaquier/reins/plugins/devkit -g
```

**APM plugin**:
```sh
apm marketplace add kilianpaquier/reins
apm install devkit@reins -g
```

**Local clone**:
```sh
git clone https://gitlab.com/kilianpaquier/reins
my-agent --plugin-dir reins/plugins/devkit # load the plugin for a given session
apm install "$(pwd)/reins/plugins/devkit" -g # install the plugin on a machine based on local changes
```

**Skills CLI**:
```sh
npx skills add kilianpaquier/reins/plugins/devkit -g
```

The **APM** installs bring the `writing-for-agents` skill along.
With a native plugin or **Skills CLI** install, add it with `apm install mattpocock/skills/skills/productivity/writing-for-agents -g`,
or `agents-doc` runs with its own checks only.

## Compatibility table

| Agent Runtime   | Manifest                     |
| --------------- | ---------------------------- |
| **APM**         | `apm.yml`                    |
| **Antigravity** | `plugin.json`                |
| **Claude Code** | `.claude-plugin/plugin.json` |
| **Codex**       | `.claude-plugin/plugin.json` |
| **Copilot**     | `plugin.json`                |
| **Cursor**      | `plugin.json`                |
| **Devin**       | `.claude-plugin/plugin.json` |
