# exam-drill

Endless certification drilling with real exam-format questions built from official documentation.

## Skills

| Skill        | Description                                                                           |
| ------------ | ------------------------------------------------------------------------------------- |
| `exam-drill` | Drills one certification, one question per turn, from documentation read that session |

The skill will use the current session's model and effort.
An underdimensioned model or effort will need confirmation before starting the drill because it could produce less accurate
or realistic questions.

## Installation

**Native plugin (recommended)**:
```sh
my-agent plugin marketplace add kilianpaquier/reins
my-agent plugin install exam-drill@reins
```

**APM package**:
```sh
apm install kilianpaquier/reins/plugins/exam-drill -g
```

**APM plugin**:
```sh
apm marketplace add kilianpaquier/reins
apm install exam-drill@reins -g
```

**Local clone**:
```sh
git clone https://gitlab.com/kilianpaquier/reins
my-agent --plugin-dir reins/plugins/exam-drill # load the plugin for a given session
apm install "$(pwd)/reins/plugins/exam-drill" -g # install the plugin on a machine based on local changes
```

**Skills CLI**:
```sh
npx skills add kilianpaquier/reins/plugins/exam-drill -g
```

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

## Limitations

A long drill grows the session until it compacts, so questions can repeat after a very long run.
