---
alwaysApply: false
applyTo: "**/*.go,**/*.ts,**/*.tsx,**/*.js,**/*.jsx,**/*.mjs,**/*.py,**/*.rs,**/*.java,**/*.tf,**/*.tofu,**/*.hcl,**/*.nix,**/*.toml,**/*.yml,**/*.yaml,**/*.tmpl,**/*.just,**/*.mk,**/Justfile,**/justfile,**/Makefile,**/Dockerfile*,**/*.*sh,**/bin/*"
description: Language-neutral code and config conventions
globs: ["**/*.go", "**/*.ts", "**/*.tsx", "**/*.js", "**/*.jsx", "**/*.mjs", "**/*.py", "**/*.rs", "**/*.java", "**/*.tf", "**/*.tofu", "**/*.hcl", "**/*.nix", "**/*.toml", "**/*.yml", "**/*.yaml", "**/*.tmpl", "**/*.just", "**/*.mk", "**/Justfile", "**/justfile", "**/Makefile", "**/Dockerfile*", "**/*.*sh", "**/bin/*"]
paths: ["**/*.go", "**/*.ts", "**/*.tsx", "**/*.js", "**/*.jsx", "**/*.mjs", "**/*.py", "**/*.rs", "**/*.java", "**/*.tf", "**/*.tofu", "**/*.hcl", "**/*.nix", "**/*.toml", "**/*.yml", "**/*.yaml", "**/*.tmpl", "**/*.just", "**/*.mk", "**/Justfile", "**/justfile", "**/Makefile", "**/Dockerfile*", "**/*.*sh", "**/bin/*"]
trigger: glob
---

# Code

A language rule file overrides these language-neutral rules for code and config files where the two conflict.

## Design

- Extract a function once a second call site needs it, and an interface once a second implementation exists.
- Handle the errors a signature can return, and trust the invariants its types and callers guarantee.
- Make one bulk request where a request per item would do.
- Order struct fields, interface methods, object keys and HCL blocks alphabetically, unless a language rule file sets another order or the file already follows one.
- Start a runtime message lowercase, without an ending period, unless it opens on a proper name or an acronym, even when the end user reads it.
- Count as a runtime message an error value, a log line, a logging helper's message and any status or failure line a program prints (*e.g.* `echo "..." >&2`).
- Capitalize the text a user reads as interface (*e.g.* help and usage text, a command's short description, a prompt), with an ending period only on a full sentence.
- Break an embedded program (jq, awk, regex, pipeline) at its stages, one per line.
- Parse a structured value (semver, URL, date, path) with its parser, and match other text with string functions, keeping a regex for a pattern they can't express.
- Silence a check (`//nolint`, `@ts-ignore`, `any`) only for a confirmed false positive that a language rule file allows or the user agreed to.

## Safety

- Validate input crossing a trust boundary (user input, network payload, file content).
- Build SQL, shell commands and paths from parameters, argument arrays or a path join checked against its base directory, never from concatenated untrusted input.
- Ship a regex with backtracking constructs on untrusted input only with the user's approval.

## Testing

- Fix a bug test-first where the repository tests that kind of file, watch the test fail for the reported reason, and after 3 failed attempts, stop and report what each showed.
- Test behaviour through the public entry points, one behaviour per test, and leave getters, constants and unreachable paths untested.
- Write a table test for 2 or more cases that run the same steps on a few lines of literal values, and give a case needing a condition, a fixture or its own mocks its own test.
- Mark the phases `Arrange`, `Act` and `Assert`, capitalized and without a period, in the file's comment syntax (`// Arrange`, `# Arrange`), and drop the marker of an empty phase.
- Build multi-line inputs (config, fixtures, mocks) in `Arrange`, and inline a short value in the `Act` call when it fits on one line (*e.g.* a context, a literal).

## Comments

- Comment only a checked, non-obvious fact (a hidden constraint, a subtle invariant, a bug workaround), above the block, once, at the definition, and outside any embedded program.
- Put design rationale in the change request description, and describe the code as it is rather than what it replaced.
- Write a statement comment lowercase, list items inside it included, with periods between its sentences but none after the last, and a trailing one a space after its code.
- Write a doc comment, a config key's description included, capitalized unless the language opens it with its symbol's name, and end each of its sentences with a period.
- Wrap a comment only past the formatter's limit, at a transition word.
- Write every doc comment a language rule file requires, even for an obvious fact, and give it one bullet per case when it enumerates cases (*e.g.* enum values).
- Prefer an if/else or a switch over a ternary when a branch needs its own comment, placed directly above that branch.
