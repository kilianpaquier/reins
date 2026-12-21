---
alwaysApply: false
applyTo: "**/*_test.go,**/*_test.go.*"
description: Go test file conventions
globs: ["**/*_test.go", "**/*_test.go.*"]
paths: ["**/*_test.go", "**/*_test.go.*"]
trigger: glob
---

# Go tests

Follow these sources in order. A source that is missing, or too vague to settle the case, is completed by the next one for that point only:

1. The `go:go` skill (spf13), invoked, never consulted online
2. [**Google** Go Style Guide](https://google.github.io/styleguide/go/guide)
3. [**Uber** Go Style Guide](https://github.com/uber-go/guide/blob/master/style.md)

The rules in this file override all of them on any conflict.

## Package

- Write tests in the external package `package foo_test`.
- Use `package foo` where the project's existing tests do, matching the file you extend when a directory has both.

## Structure

- Write one `t.Run` subtest per case outside a table, named after the case in short snake_case.
- Prefix that name with `error_` or `success_` when the tested function returns an error (*e.g.* `error_invalid_json`), and leave it plain otherwise (*e.g.* `empty_remote`).
- Keep one naming scheme per test function, the one its subtests already share if any.
- Match the subtest order and layout of a sibling `_test.go` in the package, and with none, put the error subtests first.
- Name a result after what the tested function returns (*e.g.* `matches` for `Glob`), else `result` or `actual`, and compare it with `expected`.
- Put one blank line between phases, and split a long `Arrange` into steps under its single marker.
- Use `t.Cleanup(cleanup)` for teardown and state restore, and `t.TempDir()` for file I/O.
- From Go 1.24 (`go` directive in `go.mod`), call `t.Context()` on each subtest's own `t`.
- Prefer literal fixtures (`testdata/` files, inline values) over builder helpers, and write every expected value and assertion inline in its test case.

## Assertions

- Match the project's test library, and use the stdlib `testing` when it has none.
- Use `require.` (or an equivalent fail-fast) for preconditions, and `assert.` for the assertions themselves.

### Example

Stdlib:

```go
package files_test

import (
	"os"
	"path/filepath"
	"strings"
	"testing"

	"gitlab.com/org/project/internal/files"
)

func TestReadJSON(t *testing.T) {
	t.Run("error_invalid_json", func(t *testing.T) {
		// Arrange
		path := filepath.Join(t.TempDir(), "bad.json")
		if err := os.WriteFile(path, []byte("{invalid}"), 0o644); err != nil {
			t.Fatalf("write fixture: %v", err)
		}

		// Act
		var content map[string]any
		err := files.ReadJSON(path, &content)

		// Assert
		if err == nil || !strings.Contains(err.Error(), "unmarshal") {
			t.Errorf("expected an error containing 'unmarshal', got %v", err)
		}
	})
}
```

[**Testify**](https://github.com/stretchr/testify):

```go
package files_test

import (
	"os"
	"path/filepath"
	"testing"

	"github.com/stretchr/testify/assert"
	"github.com/stretchr/testify/require"

	"gitlab.com/org/project/internal/files"
)

func TestReadJSON(t *testing.T) {
	t.Run("error_invalid_json", func(t *testing.T) {
		// Arrange
		path := filepath.Join(t.TempDir(), "bad.json")
		require.NoError(t, os.WriteFile(path, []byte("{invalid}"), 0o644))

		// Act
		var content map[string]any
		err := files.ReadJSON(path, &content)

		// Assert
		assert.ErrorContains(t, err, "unmarshal")
	})
}
```

### Tables

- When a test function has error and success rows, nest them in `t.Run("error", ...)` then `t.Run("success", ...)`, unless the file splits them into `TestXxx_Errors` and `TestXxx`.
- Range over the bare values when each case holds one (*e.g.* a path, a URL).
- Otherwise, range over a `testcase` slice by `tc`, with one exported field per input named after what it holds, and `Expected` for a success.
- Name the subtest after the value that tells the rows apart, unchanged, and add a snake_case `Name` field only when none does or one is empty.
- Keep the field names, casing and case names of a table the file already has.

```go
func TestParseDuration(t *testing.T) {
	t.Run("error", func(t *testing.T) {
		for _, raw := range []string{"3", "3x"} {
			t.Run(raw, func(t *testing.T) {
				// Act
				_, err := time.ParseDuration(raw)

				// Assert
				assert.Error(t, err)
			})
		}
	})

	t.Run("success", func(t *testing.T) {
		type testcase struct {
			Expected time.Duration
			Raw      string
		}
		cases := []testcase{
			{Raw: "3s", Expected: 3 * time.Second},
			{Raw: "2m", Expected: 2 * time.Minute},
		}
		for _, tc := range cases {
			t.Run(tc.Raw, func(t *testing.T) {
				// Act
				duration, err := time.ParseDuration(tc.Raw)

				// Assert
				require.NoError(t, err)
				assert.Equal(t, tc.Expected, duration)
			})
		}
	})
}
```
