# devkit

Skills and agents for daily development, from the plan of a change to its merge.
They read the code before they write anything, and ask you before any choice that is hard to undo.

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

Builds the change you ask for, from the first read of the code to the final checks.
The change stays small, apart from the deprecated code it replaces in the same files.
If you ask for the official standards instead, it makes the quick fixes and lists the costly ones.
You answer its questions or approve its plan before the build, then choose whether you want a review.

### `plan`

Writes a plan for you to approve, with the calls between functions, the new signatures, a short diff and any breaking change.
If agents build a part of the change, the plan says which agent builds what.
It lists your own choices apart from its guesses, which are the decisions to check.

### `delegate`

Gives the long pieces of a change to the [agents](#agents), and keeps the short ones in the main session.
It starts by itself, and you can't call it.

### `change-review`

Reviews the open merge requests or pull requests you name, then shows you every finding and a verdict for each request.
It posts nothing until you choose the findings to send and the requests to approve.

### `merge-train`

Approves and merges several merge requests or pull requests, in the order you choose and with your rules for the conflicts, such as keeping the latest version.
The merges go through the merge train, merge queue or stack of your project if it has one.
Stacks on **GitHub** need the `gh-stack` extension, which you install with `gh extension install github/gh-stack`.

### `remote-cleanup`

Deletes branches, tags and releases on a remote, even those behind a protection rule.
You approve what to delete and each protection to turn off, and it turns the protections back on right after the deletes.
If you name nothing, it offers to delete the branches that are already merged.

### `code-review`

Reviews a diff, a merge or pull request, a branch, a path, a plan or an instruction file, without changing any file.
Each finding says what goes wrong and in which case, as a [Conventional Comment](https://conventionalcomments.org/), with the most serious ones first.

### `doc`

Writes or corrects a README, a CONTRIBUTING, a docs page or the doc comments of your code.
It changes only the part you name, and keeps the voice of the author.

### `agents-doc`

Writes or cleans up AGENTS.md, CLAUDE.md, rule files, skills and agents, or tells you where a new rule belongs, such as in a skill or a hook.
It keeps a line only if an agent would make a mistake without it, and checks that the named paths and commands exist.

### `retro`

Finds where you corrected the agent since the last retro, and what caused each mistake, such as a skill line, a missing rule or a setting.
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
