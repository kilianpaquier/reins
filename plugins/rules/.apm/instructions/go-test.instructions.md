---
alwaysApply: false
applyTo: "**/*_test.go,**/*_test.go.*"
description: Go test file conventions
globs: ["**/*_test.go", "**/*_test.go.*"]
paths: ["**/*_test.go", "**/*_test.go.*"]
trigger: glob
---

# Go tests

Follow these sources in order, and use the next one only for a point the one before it leaves out or leaves vague:

1. The `go:go` skill (spf13), which you invoke and never read online
2. [**Google** Go Style Guide](https://google.github.io/styleguide/go/guide)
3. [**Uber** Go Style Guide](https://github.com/uber-go/guide/blob/master/style.md)

The rules in this file win over all of them in a conflict.

## Package

- Write tests in the external package `package foo_test`, or in `package foo` where the project's existing tests do, and follow the file you extend in a directory that has both.

## Structure

- Write one `TestXxx` per func or method, or `TestXxx_Errors` for its errors and `TestXxx` for its successes, rather than one per topic (*e.g.* no `TestApply_Sections`).
- Write one `t.Run` subtest per case outside a table, named after the case in short snake_case.
- Start a subtest name with `error_` or `success_` for a function that returns an error (*e.g.* `error_invalid_json`), and add no prefix for any other (*e.g.* `empty_remote`).
- Name all the subtests of a test function the same way, and copy the way its existing subtests are named, if any.
- Follow the subtest order and layout of a sibling `_test.go` in the package, or put the error subtests first in a package without a sibling.
- Name a result after what the tested function returns (*e.g.* `matches` for `Glob`), or else `result` or `actual`, and compare it with `expected`.
- Give the tested function an `fstest.MapFS` for each `fs.FS` it takes, and keep `t.TempDir()` for functions that need a real directory (*e.g.* to write files).
- Pass `""` for a directory the function leaves unread.
- Use `t.Cleanup(cleanup)` to clean up and restore state.
- Call `t.Context()` on each subtest's own `t`, from Go 1.24 (`go` directive in `go.mod`).
- Write a short test string of several lines between double quotes with `\n`, and use backticks only for one that holds double quotes or is hard to read on one line.
- Indent a backtick string of several lines with the code around it, inside the call that uses it, where the format ignores leading spaces (*e.g.* `go.mod`, JSON).

## Assertions

- Use the project's test library, or the standard `testing` package in a project without a test library.
- Use `require.` (`t.Fatalf` without a test library) for what the rest of the test needs, such as no error, and `assert.` (`t.Errorf`) for every other check.
- Check an error that callers can test for with `assert.ErrorIs` (`errors.Is` without a test library), rather than by its message.

### Example

With [**Testify**](https://github.com/stretchr/testify):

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

- Put error rows in `t.Run("error", ...)`, then success rows in `t.Run("success", ...)`, for a test function with both, unless the file already splits them into `TestXxx_Errors` and `TestXxx`.
- Loop over the values themselves for table cases with a single value (*e.g.* a path, a URL), and over a `testcase` slice with `tc` for cases with several.
- Give the `testcase` struct one exported field per input, named after what the field holds, and an `Expected` field for a success.
- Leave out the field of an input that `Name` already holds, and split `Name` to get that input (*e.g.* the OS and the architecture in `linux_amd64`).
- Name a table subtest after the input that is different in each row, unchanged, or after a snake_case `Name` field if no such input exists or one is empty.
- Keep the field names, casing and case names of an existing table.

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
