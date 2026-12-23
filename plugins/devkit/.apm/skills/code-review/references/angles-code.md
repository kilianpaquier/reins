# Code angles

Each group lists what to look for in the changed files, which you read whole.
A candidate becomes a finding only once you can name what goes wrong and in which case.

## Correctness

- Read every touched function line by line, even its unchanged lines, since a change often breaks something the old lines counted on.
- Say what each removed line guaranteed, and find where the new code guarantees the same, or report that nothing does.
- Follow the callers and callees of each changed function, using the trace from the Prepare step.
- Check that arguments, return values, errors and side effects still match what the callers and callees expect.
- Look for the usual bugs of the language, such as off-by-one bounds, nil or null access, shadowed variables, integer overflow and resource leaks.
- Look for state shared across goroutines or async tasks.
- Check that the tests would fail if the changed behavior broke, since a test that passes either way proves nothing.
- Report a test someone deleted, skipped or loosened to make a check pass, and a bug fix with no test that fails without it.
- Report a silenced lint or type error (`//nolint`, `@ts-ignore`, `any`), unless the repository or a language rule allows it for a confirmed false positive.
- Look for a changed public contract (a flag, an option, an endpoint, an output format, a schema, a migration) that breaks users outside the repository, since callers inside it don't show them.

## Security

- Follow untrusted input (request data, files, environment, command arguments) to where the code uses it, and look for missing validation or escaping.
- Check authentication and authorization on every new or changed entry point.
- Look for injection in SQL, shell commands, templates, paths and deserialization, and for server-side request forgery, where the server fetches a URL built from untrusted input.
- Report SQL, shell commands or paths built by joining untrusted input into a string, where parameters, argument arrays or a path-join function would work.
- Report a regex with backtracking that runs on untrusted input, since it allows a denial of service.
- Look for unsafe defaults, such as permissions that are too wide, verification turned off or debug modes left on.
- Report only the place of a secret in the diff, and never quote its value.

## Design

- Check that the change stays within the existing limits between packages, modules or layers.
- Look for code that repeats an existing helper or another part of the change, and name the existing one.
- Question each new dependency whose job an existing one already does, or a single function could do.
- Report a lockfile edited by hand, and a version range or `latest` where the repository pins versions.
- Report anything the request didn't ask for, such as a feature, refactor, abstraction, setting or option, and code kept only for compatibility with removed code.

## Conventions

- Report only a clear break of a rule in the repository's instruction files, their test conventions included for test files, and quote the rule and its file.
- Check that every symbol the change adds or modifies has the doc comment its language requires.
- Check each commit subject of a change request against [**Conventional Commits**](https://www.conventionalcommits.org/en/v1.0.0/).
- Check that the description of a change request gives the problem and why the change fixes it.
- Review config and CI files (pipelines, Dockerfiles, manifests) like code, and check version pinning where the repository's rules require it.

## Efficiency

- Look for costs such as work repeated in a hot path, one query or request per item instead of a bulk call, or a collection that grows without limit.
- Report only a cost you can name, and leave out style preferences about performance.

## Not findings

- Skip anything a linter, formatter or type checker in the repository's CI already catches.
- Skip a guess that names no cause and no wrong outcome, and a style preference that no repository rule states.
- Skip a standard that a repository rule overrides, or that its source gives only as a preference.
