# devkit

Skills and agents for daily development, from the plan of a change to its merge.
They read the code before they write anything, and ask you before a choice that would be costly to undo.

## Skills

| Skill            | Invocation                     |
| ---------------- | ------------------------------ |
| `agents-doc`     | `/agents-doc` or automatic     |
| `change-review`  | `/change-review` or automatic  |
| `code-review`    | `/code-review` or automatic    |
| `delegate`       | Automatic                      |
| `doc`            | `/doc` or automatic            |
| `feature`        | `/feature` or automatic        |
| `merge-train`    | `/merge-train` or automatic    |
| `plan`           | Automatic                      |
| `remote-cleanup` | `/remote-cleanup` or automatic |
| `retro`          | `/retro` or automatic          |

Since **Claude Code** already has its own `/code-review`, type `/devkit:code-review` there.

### `feature`

Builds a change, or brings an area of the code to the official standards, from the first read of the code to the final checks.
A change stays as small as your request allows, whereas for the standards, the skill makes the quick fixes and lists the costly ones.
You answer its questions or approve its plan before the build, then choose whether you want a review.

### `plan`

Writes a plan for you to approve, with the calls between functions, the new signatures, a short diff and any breaking change.
The plan for a long change names the agent that builds each piece.
Your own choices are listed apart from the agent's guesses, which shows you the decisions to check.

### `delegate`

Decides which pieces of a change go to the [agents](#agents), and keeps the short ones in the main session.
The main session loads this skill by itself, and you can't call it.

### `change-review`

Reviews the open merge requests or pull requests you name, and posts each finding as a comment on its line.
The summary then groups the requests by the verdict it proposes, with the state of their checks and what blocks their merge.
You then name the ones to approve.

### `merge-train`

Approves and merges several merge requests or pull requests, in the order you choose and with your rules for the conflicts, such as keeping the latest version.
The merges go through the merge train, merge queue or stack of your project if it has one.
Stacks on **GitHub** need the `gh-stack` extension, which you install with `gh extension install github/gh-stack`.

### `remote-cleanup`

Deletes branches, tags and releases on a remote, even those behind a protection rule.
You first approve the list of what to delete and each protection to turn off, and every protection comes back right after the deletes.
If you name nothing, the list holds the branches that are already merged.

### `code-review`

Reviews a diff, a merge or pull request, a branch, a path, a plan or an instruction file, without changing any file.
Each finding says what goes wrong and in which case, as a [Conventional Comment](https://conventionalcomments.org/), with the most serious ones first.

### `doc`

Writes or corrects a README, a CONTRIBUTING, a docs page or the doc comments of your code.
Only the part you name changes, and the new text follows the voice of the page's author.

### `agents-doc`

Writes or cleans up AGENTS.md, CLAUDE.md, rule files, skills and agents, or tells you where a new rule belongs, such as in a skill or a hook.
A line stays only if an agent would make a mistake without it, and only if the paths and commands it names exist.

### `retro`

Finds the prompts where you corrected the agent since the last retro, and what caused each correction, such as a skill line, a missing rule or a setting.
You then approve a plan that rewords or removes lines before it adds any.
To go back to older sessions, give a date, a date range or `all`.

## Agents

The main session gives these agents the docs lookups, reviews and long pieces of a build, and asks you only what you alone can decide.
Where the runtime allows it, most of them run on a cheaper model than the main session.

| Agent                | Role                                                    | Model tier                              |
| -------------------- | ------------------------------------------------------- | --------------------------------------- |
| `devkit:researcher`  | Looks up official docs and returns the quoted lines     | Fastest                                 |
| `devkit:implementer` | Builds a piece of the plan and settles its open details | Mid                                     |
| `devkit:executor`    | Applies a piece of the plan exactly as written          | Fastest                                 |
| `devkit:verifier`    | Checks the finished build against the plan, read-only   | Fastest, mid after an implementer piece |
| `devkit:reviewer`    | Runs `code-review` read-only                            | Mid, top for wide or security work      |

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

## Compatibility table

| Agent Runtime   | Manifest                     |
| --------------- | ---------------------------- |
| **APM**         | `apm.yml`                    |
| **Antigravity** | `plugin.json`                |
| **Claude Code** | `.claude-plugin/plugin.json` |
| **Codex**       | `.claude-plugin/plugin.json` |
| **Copilot**     | `plugin.json`                |
| **Devin**       | `.claude-plugin/plugin.json` |
