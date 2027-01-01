---
applyTo: "**/Dockerfile,**/Dockerfile.*,**/*.dockerfile,**/*.dockerfile.*"
description: Dockerfile conventions
globs: ["**/Dockerfile", "**/Dockerfile.*", "**/*.dockerfile", "**/*.dockerfile.*"]
paths: ["**/Dockerfile", "**/Dockerfile.*", "**/*.dockerfile", "**/*.dockerfile.*"]
trigger: glob
---

# Dockerfile

Follow these sources in order, and use the next one only for a point the one before it leaves out or leaves vague:

1. The `docker-skills:docker-build-strategies` skill, which you invoke and never read online
2. **Docker** [building best practices](https://docs.docker.com/build/building/best-practices/)

The rules in this file win over all of them in a conflict.

## Stages

- Write a multi-stage build, with a comment banner above each stage and a name for it (`AS <stage>`):

```dockerfile
#############################
#        STAGE BUILD        #
#############################
FROM golang:1.23.4 AS build
```

- Build on the image of the language.
- Run on the smallest image that works, the first that fits in this order:
  1. `scratch`: a static binary that needs no shared libs or CA certs.
  2. `gcr.io/distroless/static-debian12:nonroot`: a static binary that needs CA certs (*e.g.* to make HTTPS calls).
  3. `gcr.io/distroless/base-debian12:nonroot`: a binary that needs glibc (*e.g.* a Go binary built with CGO).
  4. `alpine`: a program that needs a runtime environment (*e.g.* a JRE for Java).

## Instructions

- Set `WORKDIR /app` in every stage.
- Declare `ARG` before its first use.
- Write a multi-file `COPY` with one path per line, each line ending with `\`.
- Write `ENTRYPOINT` as a JSON array (`ENTRYPOINT [ "/app/binary" ]`), and prefer it to `CMD` for a binary.
- Set a non-root `USER` in the run stage, as a number on `scratch` (`USER 65534`), and skip it on `distroless:nonroot`, which is already non-root.
- Leave `WORKDIR`, `ENTRYPOINT`, `CMD` and `USER` out of an image made to be added on top of another (*e.g.* a sandbox kit mixin).

## Labels

Use the [**OCI**](https://opencontainers.org) image spec labels, with `authors` and `vendor` first, then the others alphabetically:

```dockerfile
LABEL org.opencontainers.image.authors="name <email>"
LABEL org.opencontainers.image.vendor="name"

LABEL org.opencontainers.image.description="..."
LABEL org.opencontainers.image.documentation="..."
LABEL org.opencontainers.image.licenses="MIT"
LABEL org.opencontainers.image.source="..."
LABEL org.opencontainers.image.title="..."
LABEL org.opencontainers.image.url="..."
```

## Build args

Declare these build args in the build stage, and add `ARG CGO_ENABLED=0` in a Go project:

```dockerfile
ARG GIT_COMMIT
ARG GIT_REF_NAME
ARG VERSION=v0.0.0
```
