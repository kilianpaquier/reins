# reins <!-- omit in toc -->

<div align="center">

<!-- BEGIN_KICKR_BADGES -->

[![GitLab Issues](https://img.shields.io/gitlab/issues/open/kilianpaquier%2Freins?gitlab_url=https%3A%2F%2Fgitlab.com&style=for-the-badge)](https://gitlab.com/kilianpaquier/reins/-/work_items)
[![GitLab License](https://img.shields.io/gitlab/license/kilianpaquier%2Freins?gitlab_url=https%3A%2F%2Fgitlab.com&style=for-the-badge)](https://gitlab.com/kilianpaquier/reins/-/blob/HEAD/LICENSE)
[![GitLab CICD](https://img.shields.io/gitlab/pipeline-status/kilianpaquier%2Freins?gitlab_url=https%3A%2F%2Fgitlab.com&branch=main&style=for-the-badge)](https://gitlab.com/kilianpaquier/reins/-/pipelines?ref=main)
[![Plumber Score](https://img.shields.io/endpoint?url=https%3A%2F%2Fscore.getplumber.io%2Fgitlab.com%2Fkilianpaquier%2Freins.json&style=for-the-badge)](https://score.getplumber.io/gitlab.com/kilianpaquier/reins)
<!-- END_KICKR_BADGES -->

</div>

---

Reins keeps AI agents on a short rein with defaults you can adopt piece by piece, from agent settings and sandboxes to rules, skills and plugins.

## Plugins

The `reins` plugin marketplace lists plugins for the major agent runtimes, and each plugin's README names the ones it supports.

| Name                                         | Kind           | Description                                                                                      |
| -------------------------------------------- | -------------- | ------------------------------------------------------------------------------------------------ |
| [dcg](plugins/dcg)                           | Hook           | Block destructive shell and git commands before they run                                         |
| [devkit](plugins/devkit)                     | Skills, Agents | AI-powered skills and agents for software development, code review, and documentation            |
| [exam-drill](plugins/exam-drill)             | Skill          | Endless certification drilling with real exam-format questions built from official documentation |
| [rules](plugins/rules)                       | Instructions   | Global AI agent behavior rules and per-language coding conventions                               |
| [schema-converter](plugins/schema-converter) | Skill          | A skill suite to transform JSON schemas into their language equivalents                          |

### Installation

**Native plugin**:

```sh
my-agent plugin marketplace add kilianpaquier/reins
my-agent plugin install <plugin_name>@reins
```

**APM plugin**:

```sh
apm marketplace add kilianpaquier/reins
apm install <plugin_name>@reins -g
```

**APM package**:

```sh
apm install kilianpaquier/reins/plugins/<plugin_path> -g
```

**Local clone**:

```sh
git clone https://gitlab.com/kilianpaquier/reins
my-agent --plugin-dir reins/plugins/<plugin_path> # load a plugin for a given session
apm install "$(pwd)/reins/plugins/<plugin_path>" -g # install a plugin on a machine based on local changes
```

**Skills CLI**:

```sh
npx skills add kilianpaquier/reins -g
```
