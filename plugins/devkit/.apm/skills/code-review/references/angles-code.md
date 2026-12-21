# Code angles

Each group lists what to look for in the changed files, read in full.
A candidate becomes a finding only with a named wrong outcome and a failure scenario.

## Correctness

- Read every touched function line by line, its unchanged lines included, since a change often breaks an assumption the old lines relied on.
- For each removed line, name the invariant it enforced and find where the new code enforces it, or report that nothing does.
- Follow the callers and callees of each changed function, using the trace from the Prepare step.
- Check that arguments, return values, errors and side effects still match what each side expects.
- Look for the pitfalls of the language at hand, such as off-by-one bounds, nil or null access, shadowed variables, integer overflow, shared state across goroutines or async tasks, and resource leaks.
- Check that the tests would fail if the changed behavior regressed, since a test that passes either way proves nothing.
- Report a test deleted, skipped or loosened to turn a check green, and a bug fix with no test that fails without it.
- Report a silenced lint or type error (`//nolint`, `@ts-ignore`, `any`), unless the repository or a language rule allows it for a confirmed false positive.
- Look for a changed public contract that breaks users outside the repository, which the callers inside it don't show.
- A public contract is a flag, an option, an endpoint, an output format, a schema or a migration.

## Security

- Trace untrusted input (request data, files, environment, command arguments) to where it is used, and look for missing validation or escaping.
- Check authentication and authorization on every new or changed entry point.
- Look for injection, in SQL, shell commands, templates, paths and deserialization.
- Look for server-side request forgery, where a URL built from untrusted input is fetched by the server.
- Report SQL, shell commands or paths built by concatenating untrusted input, where parameters, argument arrays or a path-join function would do.
- Report a regex with backtracking constructs that runs on untrusted input, since it allows a denial of service.
- Look for unsafe defaults, such as permissive permissions, disabled verification or debug modes left on.
- Report a secret committed in the diff by location only, never quoting its value.

## Design

- Check that the change respects the existing boundaries between packages, modules or layers, and doesn't reach across them.
- Look for code that duplicates an existing helper or another part of the change, naming the existing one.
- Question each new dependency that an existing dependency already covers, or that brings a single function's worth of behavior.
- Report a lockfile edited by hand, and a floating version range or `latest` where the repository pins versions.
- Report scope creep, such as a feature, refactor, abstraction, setting or option the request didn't ask for.
- Report a backwards-compatibility shim or stub kept for removed code.

## Conventions

- Report only a clear violation of a rule the repository's instruction files state, quoting the rule and its file.
- Check test files against the test conventions of those files.
- Check that every symbol the change adds or modifies has the doc comment its language mandates.
- On a change request, check each commit subject against [**Conventional Commits**](https://www.conventionalcommits.org/en/v1.0.0/), and the description for the problem and why the change fixes it.
- Review config and CI files (pipelines, Dockerfiles, manifests) like code, version pinning included where the repository's rules require it.

## Efficiency

- Report a cost only when you can name it, such as work repeated in a hot path, a query or network request per item where one bulk call would do, or a collection that grows without bound.
- A style preference about performance is not a finding.

## Not findings

- Anything a linter, formatter or type checker in the repository's CI already catches.
- A speculative issue with no named mechanism and no named wrong outcome.
- A style preference that no repository rule states.
- A standard that a repository rule overrides, or that its source words as a preference.
