---
applyTo: "**/*.go,**/*.go.*"
description: Go file conventions
globs: ["**/*.go", "**/*.go.*"]
paths: ["**/*.go", "**/*.go.*"]
trigger: glob
---

# Go

Look in these sources, in this order, only for a question that the rules of this file and the code around your change don't answer:

1. The `go:go` skill (spf13), which you invoke and never read online
2. [**Effective Go**](https://go.dev/doc/effective_go)
3. [**Google** Go Style Guide](https://google.github.io/styleguide/go/guide)
4. [**Go** Code Review Comments](https://go.dev/wiki/CodeReviewComments)
5. [**Uber** Go Style Guide](https://github.com/uber-go/guide/blob/master/style.md)

## Comments

- Write a GoDoc comment on every exported identifier (func, type, var, const) outside test files.
- Say in the first sentence of a func's GoDoc what the func returns ("reports whether" for a boolean), or what it does for a func called for its effect.
- Give each package other modules can import (neither `main` nor under `internal/`) its docs in a `doc.go`, and write none for the others.

### Example

Most identifiers need a single line:

```go
// Slug returns name in lowercase, with a hyphen in place of each space.
func Slug(name string) string { ... }

// IsHidden reports whether the last element of path starts with a dot.
func IsHidden(path string) bool { ... }

// Client sends requests to the registry API.
type Client struct { ... }
```

Put the special cases a caller must know in a second paragraph, after an empty `//` line, each with its own subject:

```go
// ReadConfig returns the configuration stored in the file at path.
//
// A missing file returns the default configuration.
// An invalid file returns an error that wraps [ErrInvalidConfig].
func ReadConfig(fsys fs.FS, path string) (Config, error) { ... }
```

Write the package docs like this, in `doc.go`:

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

- Make sure every goroutine can be stopped, with a `context.Context` or a done channel.
- Run parallel work that can't fail with `WaitGroup.Go`, from Go 1.25 (`go` directive in `go.mod`), and work that can fail with `errgroup.Group`, returning the first error.

## Declarations

- Name every variable and parameter with a word or a short lowercase acronym (*e.g.* `zr` for a `*zip.Reader`).
- Use a single letter only for a receiver, an index, a value `v`, a test's `t`, `b` or `m`, and a comparison func's `a, b`.
- Name a variable differently from the imports and types its own file uses (*e.g.* `tmpl` next to `text/template`).
- Name a func or type after what only it does and what it works on (*e.g.* `ParseHeader` rather than `ParseData`, `writeOutput` rather than `write`).
- Return only the values the callers of a func use, plus an error or an `ok`, and return two values as two results instead of making a struct for them.
- Name a return value only for a deferred call that must set the returned error.
- Give a func only parameters that every caller fills.
- Pass a few values as separate parameters (*e.g.* an `fs.FS` and its path), and keep types for data with a meaning of its own.
- Keep a type, its constructor and its main methods in one file, and make a func that mostly uses the fields of one type a method of that type.
- Keep every package variable private, sentinel errors aside, and let other packages read a private one through an exported func.
- Compute a costly value once with a variable in a func that returns a func, not a package variable (*e.g.* `catalog := sync.OnceValues(readCatalog)`, then `return func() { catalog() }`).
- Write struct tag names in snake_case (*e.g.* `json:"created_at"`), or copy them exactly from an external format that sets them (a schema, an API).
- Export a func only for non-test code that calls it from another package, or for a public API the request asks for.
- Write a one-line string that holds double quotes between backticks, instead of escaping them.

## Function bodies

- Split a function or method body into **steps**, each doing one thing (*e.g.* validate the input, read the file, write the result), with one blank line between two steps.
- Make one step of each call with its `if err != nil` check and its `defer`.
- Make one step of each loop that collects errors, with an `errs` slice that only this loop fills and the `errors.Join(errs...)` check right after the loop.
- Prefer `:=` to `=`, since a value that never changes is easier to follow, and use `=` where `:=` can't work or makes the code harder to read.
- Keep a variable in the same step as the loop or setup lines that fill it.
- Put the guard clauses at the start of a body in one step of their own.
- Leave no blank line right after `{`, right before `}` or between a call and its error check.
- Keep the final `return` in the last step, and put a blank line before it only if it takes several lines or uses the results of several steps (*e.g.* two files read in turn).

This body has a guard step, then one step per call:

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

	if err := os.WriteFile(path, content, 0o644); err != nil {
		return fmt.Errorf("write file: %w", err)
	}
	return nil
}
```

## Errors

- Wrap the error of a call with what failed and on which item (*e.g.* `"unmarshal '%s': %w"` for `json.Unmarshal`), unless that call is all the func or method does.
- Wrap an error without the name of the item if the error already gives that name, as most errors of the standard library do (*e.g.* `"write file: %w"` for `os.WriteFile`).
- Write the errors of a func or method without the name of the item it works on (*e.g.* a question, a file), since the caller adds the name once to every error.
- Return the error of a func or method of the project as it is if the caller has no name to add.
- Quote a value in an error or a log line with `'%s'` for a text and `'%v'` for any other value, and never with `%q`, since JSON logs escape double quotes.
- Handle an expected error (*e.g.* `errors.Is(err, fs.ErrNotExist)`) with a second `if` and an early `return` inside the `if err != nil` block, unless `&&` is easier to read.
- Log the error of a deferred cleanup (`Close`, `Rollback` and similar) where a logger is in scope, and ignore it elsewhere.
- Return the error of a deferred cleanup, through a named return, only for a failure that loses data (*e.g.* a buffered writer's `Close`).

## Linting

- Name the rule in every `//nolint:<rule>` directive.

## Allocations

- Declare a slice of unknown size before the loop with no capacity (`var s []T`, or `s := []T{}` if it's saved as JSON).
- Add `//nolint:prealloc` to a slice declared without capacity only after [**golangci-lint**](https://golangci-lint.run) flags it.
- Build a string in a loop with `strings.Builder` or `bytes.Buffer`.
- Join slices into a new one with `slices.Concat`.

## Struct literals

- Keep a literal that fits on one line on that line, and put every field of a longer one on its own line.
- Break a nested literal that is too long one level at a time, with one `Field: &Type{` opener per line.
- Break a slice that is too long into one element per line, and keep each element that fits on its line.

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
