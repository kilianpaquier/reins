# rules

Rules that tell AI agents how to work with you and how to write code in each language.
They install on several agent runtimes, as a plugin or as an [**Agent Package Manager**](https://microsoft.github.io/apm/producer/write-primitives/) (**APM**) package.

## Instructions

- How an agent works with you, from your request to its reply, with its plans, its reviews, its use of **git** and its safety limits
- Code and config in any language
- Agent docs, such as AGENTS.md, rule files and skills
- **Docker**
- **Docker Compose**
- **GitLab** CI
- **Go**
- **Go** CLIs built with [**Cobra**](https://github.com/spf13/cobra)
- **Go** tests
- **Java**
- **Java** tests
- **Markdown**
- Shell scripts
- Shell CLIs
- [**Terraform**](https://developer.hashicorp.com/terraform) and [**OpenTofu**](https://opentofu.org)
- Tests in any language
- **TypeScript** and **JavaScript**

## Precedence

Each rule file adds to the one its arrow points to, and wins when the two disagree:

```mermaid
flowchart BT
    AgentDocs["agent-docs"]
    Code["code"]
    Global["global"]
    Go["go"]
    GoCobra["go-cobra"]
    GoTest["go-test"]
    Java["java"]
    JavaTest["java-test"]
    Markdown["markdown"]
    Shell["shell"]
    ShellCLI["shell-cli"]
    Test["test files<br/>"]
    Tools["docker<br/>docker-compose<br/>gitlab-ci<br/>terraform"]
    TypeScript["typescript"]

    Code -->|extends| Global
    Markdown -->|extends| Global

    AgentDocs -->|extends| Markdown

    Go -->|extends| Code
    Test -->|extends| Code
    Java -->|extends| Code
    Shell -->|extends| Code
    TypeScript -->|extends| Code
    Tools -->|extends| Code

    GoCobra -->|extends| Go
    GoTest -->|extends| Go
    GoTest -->|extends| Test

    JavaTest -->|extends| Test
    JavaTest -->|extends| Java

    ShellCLI -->|extends| Shell
```

## Installation

**Native plugin (limited compatibility)**:

```sh
my-agent plugin marketplace add kilianpaquier/reins
my-agent plugin install rules@reins
```

**APM package (recommended)**:

```sh
apm install kilianpaquier/reins/plugins/rules -g --target <claude|copilot|...>
```

**APM plugin**:

```sh
apm marketplace add kilianpaquier/reins
apm install rules@reins -g --target <claude|copilot|...>
```

**Local clone**:

```sh
git clone https://gitlab.com/kilianpaquier/reins
apm install "$(pwd)/reins/plugins/rules" -g --target <claude|copilot|...> # install the plugin on a machine based on local changes
```

## Compatibility table

> [!note]
> The plugin loads these rules only on **Antigravity** and **Devin**.
>
> On any other runtime, install the **APM package**, which puts the rules where the runtime reads them.

| Agent Runtime   | Manifest                     | Native `rules/` component             |
| --------------- | ---------------------------- | ------------------------------------- |
| **APM**         | `apm.yml`                    | `.apm/instructions/*.instructions.md` |
| **Antigravity** | `plugin.json`                | `rules/*.md`                          |
| **Claude Code** | `.claude-plugin/plugin.json` | -                                     |
| **Codex**       | `.claude-plugin/plugin.json` | -                                     |
| **Copilot**     | `plugin.json`                | -                                     |
| **Devin**       | `.claude-plugin/plugin.json` | `rules/*.md`                          |
