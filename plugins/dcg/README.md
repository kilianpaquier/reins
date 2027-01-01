# dcg

Checks each shell command an agent runs with [**Destructive Command Guard**](https://github.com/Dicklesworthstone/destructive_command_guard) (**dcg**)
to stop the destructive ones before they run.
The plugin comes with a ready-to-use configuration, and adds rules that **dcg** doesn't have, such as the ones for commits and deployments.

> [!warning]
> **dcg** must already be installed and available in `PATH`.
> This plugin only runs it, with its own configuration in place of `~/.config/dcg/config.toml`.
>
> On [**Codex**](https://learn.chatgpt.com/docs/hooks), the plugin blocks nothing until you approve its hook with `/hooks` after each install or update.

## Hooks

| Event        | Output                                            |
| ------------ | ------------------------------------------------- |
| `PreToolUse` | Lets the command run, asks you first or denies it |

## Profiles

A profile sets how strict the plugin is, and the `REINS_DCG_PROFILE` environment variable picks it, with `host` by default:

| Profile   | Use                                                                                                      |
| --------- | -------------------------------------------------------------------------------------------------------- |
| `host`    | An agent that runs on your machine, even inside [**srt**](https://github.com/anthropics/sandbox-runtime) |
| `sandbox` | An agent in a sandbox that shares only the project directory with your machine                           |

Set the variable in the environment that starts the agent, such as the sandbox image:

```sh
export REINS_DCG_PROFILE=sandbox
```

## Packs

The plugin adds six packs that group commands by what they do, whatever the tool, and each profile sets one level per pack:

| Pack       | Commands it guards                                                               | `host` | `sandbox` |
| ---------- | -------------------------------------------------------------------------------- | ------ | --------- |
| `local`    | Commits, clones, installs, cleanup tasks and risky **Docker** options            | Ask    | Log       |
| `isolated` | `sudo`, `curl`, `npx` and its equivalents, `git -c` overrides and `gopass` reads | Deny   | Log       |
| `loss`     | Deletions of the whole repository or of its `.git` directory                     | Ask    | Ask       |
| `remote`   | Pushes, merges and most changes on **GitHub** and **GitLab**                     | Ask    | Ask       |
| `edits`    | Files changed from the shell, such as with `sed -i`, `>`, `tee` or a script      | Deny   | Deny      |
| `never`    | Publishing, deployments, token reads, infrastructure changes and `git rm`        | Deny   | Deny      |

A command at the `Ask` level waits for your approval, whereas one at the `Log` level runs without a prompt.
Each profile uses some of the packs that come with **dcg**, and blocks their commands by default, such as deleting cloud resources.

To change a [level](https://github.com/Dicklesworthstone/destructive_command_guard/blob/main/docs/configuration.md#decision-policy),
edit `config/<profile>/config.toml` in a [local clone](#installation).
To add [your own packs](https://github.com/Dicklesworthstone/destructive_command_guard/blob/main/docs/custom-packs.md),
put their YAML files in `~/.config/dcg/packs/`, where both profiles load them and deny every command they match.

## Installation

**Native plugin (recommended)**:

```sh
my-agent plugin marketplace add kilianpaquier/reins
my-agent plugin install dcg@reins
```

**APM package**:

```sh
apm install kilianpaquier/reins/plugins/dcg -g
```

**APM plugin**:

```sh
apm marketplace add kilianpaquier/reins
apm install dcg@reins -g
```

**Local clone**:

```sh
git clone https://gitlab.com/kilianpaquier/reins
my-agent --plugin-dir reins/plugins/dcg # load the plugin for a given session
apm install "$(pwd)/reins/plugins/dcg" -g # install the plugin on a machine based on local changes
```

## Compatibility table

| Agent Runtime   | Manifest                          | Hook configuration                    |
| --------------- | --------------------------------- | ------------------------------------- |
| **APM**         | `apm.yml`                         | `.apm/hooks/hooks.json`               |
| **Antigravity** | `.antigravity-plugin/plugin.json` | `hooks.json`                          |
| **Claude Code** | `.claude-plugin/plugin.json`      | `claude/hooks.json`                   |
| **Codex**       | `plugin.json`                     | `com.openai/hooks.json`               |
| **Copilot**     | `plugin.json`                     | `com.github.copilot/hooks/hooks.json` |
| **VS Code**     | `.plugin/plugin.json`             | `com.github.copilot/hooks/hooks.json` |

## Limitations

- **APM** installs the hook only for **Claude Code**, **Codex** and **Copilot**.
- **APM** needs the `-g` flag, since the packs don't load from a project install.
- **Antigravity** and **Codex** can't ask you, which turns every `Ask` of the pack table into a denial and leaves you to run the command yourself.
- On **Windows**, the hook doesn't run with **Antigravity** and **Codex**, and needs **Git Bash** for the `Monitor` tool of **Claude Code**.
