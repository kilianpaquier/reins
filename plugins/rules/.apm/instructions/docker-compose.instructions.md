---
alwaysApply: false
applyTo: "**/docker-compose.yml,**/docker-compose.yml.*,**/docker-compose.yaml,**/docker-compose.yaml.*,**/compose.yml,**/compose.yml.*,**/compose.yaml,**/compose.yaml.*,**/docker-compose.*.yml,**/docker-compose.*.yml.*,**/docker-compose.*.yaml,**/docker-compose.*.yaml.*,**/compose.*.yml,**/compose.*.yml.*,**/compose.*.yaml,**/compose.*.yaml.*"
description: Docker Compose conventions
globs: ["**/docker-compose.yml", "**/docker-compose.yml.*", "**/docker-compose.yaml", "**/docker-compose.yaml.*", "**/compose.yml", "**/compose.yml.*", "**/compose.yaml", "**/compose.yaml.*", "**/docker-compose.*.yml", "**/docker-compose.*.yml.*", "**/docker-compose.*.yaml", "**/docker-compose.*.yaml.*", "**/compose.*.yml", "**/compose.*.yml.*", "**/compose.*.yaml", "**/compose.*.yaml.*"]
paths: ["**/docker-compose.yml", "**/docker-compose.yml.*", "**/docker-compose.yaml", "**/docker-compose.yaml.*", "**/compose.yml", "**/compose.yml.*", "**/compose.yaml", "**/compose.yaml.*", "**/docker-compose.*.yml", "**/docker-compose.*.yml.*", "**/docker-compose.*.yaml", "**/docker-compose.*.yaml.*", "**/compose.*.yml", "**/compose.*.yml.*", "**/compose.*.yaml", "**/compose.*.yaml.*"]
trigger: glob
---

# Docker Compose

Follow these sources in order, and use the next one only for a point the one before it leaves out or leaves vague:

1. The `docker-skills:docker-compose-patterns` skill, which you invoke and never read online
2. [**Compose** specification](https://github.com/compose-spec/compose-spec/blob/main/spec.md)

The rules in this file win over all of them in a conflict.

## File

- Name the file `compose.yaml`, the name the [**Compose** application model](https://docs.docker.com/compose/intro/compose-application-model/) prefers.
- Leave out the `version:` field, which is obsolete since **Compose** v2.

## Services

Write the keys you need in this order, then any other key alphabetically:

1. `build` / `image`
2. `container_name`
3. `restart`
4. `environment`
5. `volumes`
6. `ports`
7. `depends_on`
8. `healthcheck`

- Set `restart: unless-stopped` on a service that keeps running, and `restart: on-failure` on a container that runs once, such as a migration.
- Write `environment:` as a map:

```yaml
environment:
  POSTGRES_PASSWORD: ${POSTGRES_PASSWORD}
  POSTGRES_USER: app
```

## depends_on

- Use `condition: service_healthy` for a service that must accept connections before another one starts (database, broker), with a `healthcheck:` block if its image has no `HEALTHCHECK`.
- Use `condition: service_started` for a service that keeps running and doesn't have to be ready before another one starts.
- Use `condition: service_completed_successfully` for a container that runs once and must succeed before another one starts (migration, seed, init):

```yaml
depends_on:
  db:
    condition: service_healthy
  migrate:
    condition: service_completed_successfully
```
