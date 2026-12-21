---
alwaysApply: false
applyTo: "**/*.go,**/*.go.*"
description: Go file conventions
globs: ["**/*.go", "**/*.go.*"]
paths: ["**/*.go", "**/*.go.*"]
trigger: glob
---

# Go

Follow these sources in order. A source that is missing, or too vague to settle the case, is completed by the next one for that point only:

1. The `go:go` skill (spf13), invoked, never consulted online
2. [**Effective Go**](https://go.dev/doc/effective_go)
3. [**Google** Go Style Guide](https://google.github.io/styleguide/go/guide)
4. [**Go** Code Review Comments](https://go.dev/wiki/CodeReviewComments)
5. [**Uber** Go Style Guide](https://github.com/uber-go/guide/blob/master/style.md)

The rules in this file override all of them on any conflict.

## Comments

- Write a GoDoc comment on every exported identifier (func, type, var, const) outside test files.
- Write the package docs in `doc.go`, only for a package other modules can import (neither `main` nor under `internal/`).

### Example

Single-line, for most identifiers:

```go
// FunctionName does something with input and returns result.
func FunctionName(input string) (string, error) { ... }

// TypeName represents something.
type TypeName struct { ... }
```

Multiline when extra context is needed, separating paragraphs with `//`:

```go
// FunctionName does something with input and returns result.
//
// It also handles the edge case where input is empty.
// In that case, it returns an error.
func FunctionName(input string) (string, error) { ... }
```

The package-level doc, in `doc.go`:

```go
/*
Package mypkg provides utilities for doing something.

Optional additional paragraphs describing the package further.

Example:

  func main() {
    result, err := mypkg.FunctionName("input")
    // handle err
  }
*/
package mypkg
```

## Concurrency

- Give every goroutine a cancellation path (`context.Context` or a done channel).
- Fan out in a request path with `errgroup.Group`, propagating the first error, rather than with a naked `go`.

## Declarations

- Name every variable and parameter with a word or a short lowercase acronym (*e.g.* `zr` for a `*zip.Reader`).
- Keep a single letter only for a receiver, an index, a value `v`, a test's `t`, `b` or `m`, and a comparison func's `a, b`.
- Name a variable differently from the imports and types its own file uses (*e.g.* `tmpl` next to `text/template`).
- Name a return only when a deferred call must set the returned error.
- Write struct tag names in snake_case (*e.g.* `json:"created_at"`), or verbatim when an external format (a schema, an API) sets them.
- Keep a func unexported until non-test code outside its package calls it, unless the request asks for a public API.

## Function bodies

- Split a function or method body into **steps**, one action of its job each (*e.g.* validate the input, read the file, write the result), with one blank line between two steps.
- Keep in one step a call with its `if err != nil` check and `defer`, as well as a variable with the loop or setup lines that fill it.
- Put the guard clauses opening a body in one step of their own.
- Leave no blank line right after `{`, right before `}` or between a call and its error check.
- Attach the final `return` to the last step, and put a blank line before a `return` that spans several lines or uses what several steps produced (*e.g.* two files read in turn).

A body split into a guard step, a marshal step and a write step:

```go
func writeJSON(path string, data any) error {
	if path == "" {
		return errors.New("missing path")
	}

	content, err := json.Marshal(data)
	if err != nil {
		return fmt.Errorf("marshal: %w", err)
	}

	if err := os.MkdirAll(filepath.Dir(path), 0o755); err != nil {
		return fmt.Errorf("create directory: %w", err)
	}
	return os.WriteFile(path, content, 0o644)
}
```

## Errors

- Log the error of a deferred cleanup (`Close`, `Rollback` and similar) when a logger is in scope, and ignore it otherwise.
- Propagate it through a named return only when the failure loses data (*e.g.* a buffered writer's `Close`).

## Linting

- Name the rule in every `//nolint:<rule>` directive.

## Allocations

- Declare a slice whose size isn't known before the loop with no capacity (`var s []T`), and add `//nolint:prealloc` only when [**golangci-lint**](https://golangci-lint.run) flags it.
- Build a string in a loop with `strings.Builder` or `bytes.Buffer`.

## Struct literals

- Keep a literal that fits on one line on one line, its fields comma-separated.
- Once it wraps, put every field on its own line, with no line holding two fields and no partially wrapped field list.
- Break a nested literal that doesn't fit level by level, one `Field: &Type{` opener per line.
- Break a slice that doesn't fit with one element per line, each element compact when it fits.

```go
// bad: partial grouping across wrapped lines
Config: pkg.Options{
	Name: "foo", Tags: []string{"a", "b"},
	Owner: "bar", Path: "p", Region: "r",
},

// good: every field its own line once wrapped
Config: pkg.Options{
	Name:   "foo",
	Tags:   []string{"a", "b"},
	Owner:  "bar",
	Path:   "p",
	Region: "r",
},
```
