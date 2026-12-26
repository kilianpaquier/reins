# rules

Global AI agent behavior rules and per-language coding conventions, shipped as a plugin for several agent runtimes
and as an [**Agent Package Manager**](https://microsoft.github.io/apm/producer/author-primitives/) package.

## Instructions

- Global AI agent behavior (precedence, request, investigation, design, dependencies, safety, plans, delegation, review, corrections, replies, prose, git, files and environment)
- Code and config (design, safety, bug fixes, comments)
- Agent docs (AGENTS.md, rule files, skills)
- Docker
- Docker Compose
- GitLab CI
- Go
- Go Cobra CLI
- Go tests
- Java
- Java tests
- Markdown
- Shell
- Shell CLI
- Terraform / OpenTofu
- Tests (cases, layout)
- TypeScript / JavaScript

## Precedence

A rule file that extends another one completes it, and overrides it where they conflict:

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
> A plugin's `rules/` component is only defined in the **Cursor**, **Antigravity** and **Devin** formats.
>
> Use the **APM package** install for the other runtimes instead, it writes each runtime's own instruction file(s) in the right place.

| Agent Runtime    | Manifest                     | Native `rules/` component             |
| ---------------- | ---------------------------- | ------------------------------------- |
| **APM**          | `apm.yml`                    | `.apm/instructions/*.instructions.md` |
| **Antigravity**  | `plugin.json`                | `rules/*.md`                          |
| **Claude Code**  | `.claude-plugin/plugin.json` | -                                     |
| **Codex**        | `.claude-plugin/plugin.json` | -                                     |
| **Copilot**      | `plugin.json`                | -                                     |
| **Cursor**       | `.cursor-plugin/plugin.json` | `rules/*.mdc`                         |
| **Devin**        | `.claude-plugin/plugin.json` | `rules/*.md`                          |
