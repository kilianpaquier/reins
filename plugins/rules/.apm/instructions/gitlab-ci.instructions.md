---
applyTo: "**/.gitlab-ci.yml,**/.gitlab-ci.yml.*,**/.gitlab-ci.yaml,**/.gitlab-ci.yaml.*,**/.gitlab/**/*.yml,**/.gitlab/**/*.yml.*,**/.gitlab/**/*.yaml,**/.gitlab/**/*.yaml.*"
description: GitLab CI conventions
globs: ["**/.gitlab-ci.yml", "**/.gitlab-ci.yml.*", "**/.gitlab-ci.yaml", "**/.gitlab-ci.yaml.*", "**/.gitlab/**/*.yml", "**/.gitlab/**/*.yml.*", "**/.gitlab/**/*.yaml", "**/.gitlab/**/*.yaml.*"]
paths: ["**/.gitlab-ci.yml", "**/.gitlab-ci.yml.*", "**/.gitlab-ci.yaml", "**/.gitlab-ci.yaml.*", "**/.gitlab/**/*.yml", "**/.gitlab/**/*.yml.*", "**/.gitlab/**/*.yaml", "**/.gitlab/**/*.yaml.*"]
trigger: glob
---

# GitLab CI

Follow the [**GitLab** CI/CD YAML reference](https://docs.gitlab.com/ci/yaml/)
and the [**GitLab** CI/CD variables](https://docs.gitlab.com/ci/variables/) alongside these rules, which win in a conflict.

## To Be Continuous

Use a [**To Be Continuous**](https://gitlab.com/to-be-continuous) component for a job that needs a tool or workflow:

1. Pick the `{component}` in this list:
   - Languages and builds: `bash`, `golang`, `gradle`, `maven`, `node`, `python`, `rust`.
   - Clouds and infrastructure: `ansible`, `aws`, `azure`, `docker`, `gcloud`, `helm`, `terraform`.
   - Workflows: `pre-commit`, `renovate`, `semantic-release`, `sonar`.
2. Take the `{template}` of the component, which is the component name, or `semrel` for `semantic-release`.
3. Take the latest release tag of the component, and read its `inputs` in `https://gitlab.com/to-be-continuous/{component}/-/raw/<tag>/templates/gitlab-ci-{template}.yml`.
4. Include the component as `$CI_SERVER_FQDN/to-be-continuous/{component}/gitlab-ci-{template}@<tag>`.

## Includes

- Include an external template with `include: - component:` instead of `project:`, `remote:` or `template:`, with its parameters in `inputs:` and its ref pinned to a tag:

```yaml
- component: gitlab.com/org/template/job@1.5.0
  inputs:
    some-input: value
```

- Use `include: - local:` only for pipeline files in the same repository.

## Jobs

Write the keys you need in this order, then any other key alphabetically:

1. `extends`
2. `stage`
3. `image`
4. `environment`
5. `needs`
6. `dependencies`
7. `rules`
8. `variables`
9. `before_script`
10. `script`
11. `after_script`
12. `artifacts`
13. `cache`
14. `allow_failure`
15. `interruptible`

- Name jobs in `kebab-case`, with `:` between a job's group and its name (*e.g.* `semantic-release:dry-run`).
- Set `interruptible: true` for all jobs through `default:`, and `interruptible: false` on release jobs.
- Name variables in `SCREAMING_SNAKE_CASE`, and keep secrets in masked or protected CI/CD variables.

## Rules

- Write `rules:` with `if`/`when` pairs, instead of `only:`/`except:`.
- Block a job in one case with an explicit `when: never`.
- End the `rules:` with `when: on_success` for a job that should run in every case you don't block, or with `when: never` for one that runs only in the cases you list (deploy, release).

This job always runs, except on merge requests:

```yaml
rules:
  - if: '$CI_PIPELINE_SOURCE == "merge_request_event"'
    when: never
  - when: on_success
```

This job runs only on the default branch:

```yaml
rules:
  - if: '$CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH'
    when: on_success
  - when: never
```
