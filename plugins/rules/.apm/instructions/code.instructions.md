---
applyTo: "**/*.go,**/*.ts,**/*.tsx,**/*.js,**/*.jsx,**/*.mjs,**/*.py,**/*.rs,**/*.java,**/*.tf,**/*.tofu,**/*.hcl,**/*.nix,**/*.toml,**/*.yml,**/*.yaml,**/*.tmpl,**/*.just,**/*.mk,**/Justfile,**/justfile,**/Makefile,**/Dockerfile*,**/*.*sh,**/bin/*"
description: Language-neutral code and config conventions
globs: ["**/*.go", "**/*.ts", "**/*.tsx", "**/*.js", "**/*.jsx", "**/*.mjs", "**/*.py", "**/*.rs", "**/*.java", "**/*.tf", "**/*.tofu", "**/*.hcl", "**/*.nix", "**/*.toml", "**/*.yml", "**/*.yaml", "**/*.tmpl", "**/*.just", "**/*.mk", "**/Justfile", "**/justfile", "**/Makefile", "**/Dockerfile*", "**/*.*sh", "**/bin/*"]
paths: ["**/*.go", "**/*.ts", "**/*.tsx", "**/*.js", "**/*.jsx", "**/*.mjs", "**/*.py", "**/*.rs", "**/*.java", "**/*.tf", "**/*.tofu", "**/*.hcl", "**/*.nix", "**/*.toml", "**/*.yml", "**/*.yaml", "**/*.tmpl", "**/*.just", "**/*.mk", "**/Justfile", "**/justfile", "**/Makefile", "**/Dockerfile*", "**/*.*sh", "**/bin/*"]
trigger: glob
---

# Code

These rules apply to code and config files in any language, and a language rule file wins over them in a conflict.

## Design

- Write correct code that is simple and easy to read, keep the speed of the code you change, and put speed first only where the request asks for it.
- Keep a value in one variable from where it's made to where it's used (*e.g.* write `files[index]` rather than `file := files[index]`).
- Build an object in one place and set each field once, with its final value, instead of changing or restoring a field later.
- Loop over the items themselves, unless an index is faster, and handle a special item outside the loop.
- Name every variable and parameter with a full word, loop indexes aside (*e.g.* `queue` rather than `q`).
- Add code to an existing file, and create a file only for a part of the program with a job of its own.
- Write new code inside the function that already does the work, and add a function only for lines that two places need.
- Copy a few lines rather than share a function that must check which function called it, or that takes a parameter only some of its callers need.
- Write one loop for lists whose items all go through the same steps, and one loop per list where the steps differ (*e.g.* one list needs one more check).
- Simplify a function that is over the linter's limits (80 lines without a linter), *e.g.* with early returns, and move out one whole step only if it's still too long.
- Add an interface only once a second implementation exists.
- Handle every error a function can return, and trust what its types and callers already guarantee.
- Pass the error of a background task on to the code that shows errors to the end user.
- Make one bulk request instead of one request per item.
- Use a library or the standard library instead of running a command, outside a shell script, and ask before you add such a command.
- Check a value's type with the language's own means (*e.g.* a type switch in Go, `instanceof` in Java), and never write or propose reflection unless the user asks for it.
- Order struct fields, interface methods, object keys and HCL blocks alphabetically, unless a language rule file, the request or the file already sets another order.
- Start a runtime message lowercase, without an ending period, unless it starts with a proper name or an acronym, even for a message the end user reads.
- Count as a runtime message an error value, a log line, a logging helper's message and any status or failure line a program prints (*e.g.* `echo "..." >&2`).
- Capitalize the interface text an end user reads (*e.g.* help and usage text, a command's short description, a prompt), and end only full sentences with a period.
- Write a program embedded in another (jq, awk, regex, pipeline) with one stage per line.
- Read a structured value (semver, URL, date, path) with its parser, and other text with string functions, and keep regexes for patterns they can't express.
- Silence a check (`//nolint`, `@ts-ignore`, `any`) only for a confirmed false positive that a language rule file allows or the user agreed to.

## Safety

- Validate input that crosses a trust boundary (user input, network payload, file content).
- Build SQL, shell commands and paths from parameters, argument arrays, or a path join checked against its base directory, never by joining untrusted input into a string.
- Write a regex with backtracking constructs for untrusted input only with the user's approval.

## Bug fixes

- Use a test to find a bug if it helps, then delete it once the bug is fixed, or rewrite it if it's worth keeping.
- Stop after 3 failed attempts to fix a bug, and report what each attempt showed.

## Comments

- Run the `devkit:doc` skill, where the skill is available and only in the main session, on every new or changed doc comment, in a separate turn after the last code edit and before you reply.
- Comment only a fact that you've checked and that isn't obvious (a hidden constraint, a subtle guarantee, a bug workaround).
- Write a comment once, where the thing it explains is defined, above the block and outside any embedded program.
- Put the reasons for a design in the change request description, and describe the code as it is, not what it replaced.
- Write a statement comment lowercase, even in its list items, with periods between its sentences and none after the last.
- Put a comment at the end of a line one space after the text before it, without lining it up with the comments of other lines.
- Write a doc comment, or a config key's description, capitalized unless the language starts it with its symbol's name, and end each sentence with a period.
- Name the subject of each comment sentence, such as the symbol, a parameter or a case ("An empty path returns an error."), instead of adding facts with "It also ...".
- Wrap a comment only past the formatter's limit, at a transition word.
- Write every doc comment a language rule file requires, even for an obvious fact, with one bullet per case for a type that lists cases (*e.g.* enum values).
- Prefer an if/else or a switch to a ternary for a branch with its own comment, and put the comment directly above that branch.
