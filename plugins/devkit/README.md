# devkit

Skills and agents for daily development, from the plan of a change to its merge.
They read the code before they write anything, and ask you before any choice that is hard to undo.

## Skills

| Skill            | Invocation                     |
| ---------------- | ------------------------------ |
| `agents-doc`     | `/agents-doc` or automatic     |
| `change-review`  | `/change-review` or automatic  |
| `code-review`    | `/code-review` or automatic    |
| `commit-message` | `/commit-message` or automatic |
| `delegate`       | Automatic                      |
| `doc`            | `/doc` or automatic            |
| `feature`        | `/feature` or automatic        |
| `merge-train`    | `/merge-train` or automatic    |
| `plan`           | Automatic                      |
| `remote-cleanup` | `/remote-cleanup` or automatic |
| `retro`          | `/retro` or automatic          |

Since **Claude Code** already has its own `/code-review`, type `/devkit:code-review` there.

### `feature`

Reads the code, asks its questions or shows you a plan, then builds the change and offers you a review.
The diff stays small, though it replaces any deprecated code in the files it touches.
You can also ask it to bring old code up to the official standards, where it makes the quick fixes and lists the costly ones.

### `plan`

Shows you a change before anyone builds it, with the function calls, the new signatures, a short diff and anything it breaks.
Read `My guesses` first, since that list holds the decisions you didn't make yourself.

### `delegate`

Splits a build between the main session and the [agents](#agents), and the plan tells you who builds what.
An agent has to read the plan and the files all over again, which isn't worth it for a short piece.

### `code-review`

Reviews your local changes, a merge or pull request, a branch, a path, a plan or an instruction file, and never edits any of them.
Findings are [Conventional Comments](https://conventionalcomments.org/) sorted by severity, each with the case where things go wrong.

### `commit-message`

Reads your staged changes, or all your local changes if nothing is staged, and gives you a commit message ready to copy.
The message follows your repository's commit rules and the style of its recent commits.

### `change-review`

Runs [`code-review`](#code-review) on the merge or pull requests you name, and suggests a verdict for each.
Nothing reaches **GitLab** or **GitHub** until you've picked the comments to post and the requests to approve.

### `merge-train`

Merges several merge or pull requests in the order you choose, with your rules for the conflicts, such as keeping the latest version.
Once you say yes to the order, it rebases, force-pushes, approves and merges, and only stops for a conflict your rules don't cover.
It uses your project's merge train or merge queue if there is one, or a **GitHub** stack once you've run `gh extension install github/gh-stack`.

### `remote-cleanup`

Deletes the remote branches, tags and releases you name, even protected ones, or suggests the branches that are already merged.
You approve the list and every protection it has to turn off, which it turns back on right after.

### `doc`

Writes or corrects a README, a CONTRIBUTING, a docs page or the doc comments in your code.
It touches only the part you name and writes in the author's voice.

### `agents-doc`

Writes or cleans up AGENTS.md, CLAUDE.md, rule files, skills and agents, or tells you whether a new rule belongs there or in a hook.
To stay, a line has to prevent a mistake, and the paths and commands it names have to exist.

### `retro`

Goes back to each time you corrected the agent since the last retro, and finds the skill line, missing rule or setting behind it.
It shows you the diff of each fix, which rewords or removes lines before it adds any, and you choose the ones to apply.
Type `/retro all`, or give a date or a date range, to look at older sessions.

## Agents

The main session hands its docs lookups, its reviews and the long pieces of a build to these agents, and comes back to you for the decisions.
The model tiers below come from the [`rules`](../rules) plugin, and apply only where the runtime lets the session choose a model.

| Agent                | Role                                                    | Model tier                              |
| -------------------- | ------------------------------------------------------- | --------------------------------------- |
| `devkit:researcher`  | Looks up official docs and returns the quoted lines     | Fastest                                 |
| `devkit:implementer` | Builds a piece of the plan and settles its open details | Mid                                     |
| `devkit:executor`    | Applies a piece of the plan exactly as written          | Fastest                                 |
| `devkit:verifier`    | Checks the finished build against the plan, read-only   | Fastest, mid after an implementer piece |
| `devkit:reviewer`    | Runs `code-review` read-only                            | Mid, top for wide or security work      |

**Codex** doesn't load agents from a plugin, which you can solve by installing the [**APM** package](#installation) instead.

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

| Agent Runtime   | Manifest                          |
| --------------- | --------------------------------- |
| **APM**         | `apm.yml`                         |
| **Antigravity** | `.antigravity-plugin/plugin.json` |
| **Claude Code** | `.claude-plugin/plugin.json`      |
| **Codex**       | `plugin.json`                     |
| **Copilot**     | `plugin.json`                     |
| **Devin**       | `.claude-plugin/plugin.json`      |
