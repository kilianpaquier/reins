# schema-converter

A skill suite to transform JSON schemas into their language equivalents.

## Skills

| Skill          | Description                                                |
| -------------- | ---------------------------------------------------------- |
| `schema-to-go` | A skill that converts JSON Schema to Go struct definitions |

## Installation

**Native plugin (recommended)**:
```sh
my-agent plugin marketplace add kilianpaquier/reins
my-agent plugin install schema-converter@reins
```

**APM package**:
```sh
apm install kilianpaquier/reins/plugins/schema-converter -g
```

**APM plugin**:
```sh
apm marketplace add kilianpaquier/reins
apm install schema-converter@reins -g
```

**Local clone**:
```sh
git clone https://gitlab.com/kilianpaquier/reins
my-agent --plugin-dir reins/plugins/schema-converter # load the plugin for a given session
apm install "$(pwd)/reins/plugins/schema-converter" -g # install the plugin on a machine based on local changes
```

**Skills CLI**:

```sh
npx skills add kilianpaquier/reins/plugins/schema-converter -g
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
