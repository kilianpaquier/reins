---
applyTo: "**/cmd/**/*.go,**/cmd/**/*.go.*,**/cmd/*.go,**/cmd/*.go.*,**/internal/cobra/**/*.go,**/internal/cobra/**/*.go.*"
description: Go Cobra CLI conventions
globs: ["**/cmd/**/*.go", "**/cmd/**/*.go.*", "**/cmd/*.go", "**/cmd/*.go.*", "**/internal/cobra/**/*.go", "**/internal/cobra/**/*.go.*"]
paths: ["**/cmd/**/*.go", "**/cmd/**/*.go.*", "**/cmd/*.go", "**/cmd/*.go.*", "**/internal/cobra/**/*.go", "**/internal/cobra/**/*.go.*"]
trigger: glob
---

# Go Cobra CLI

Follow the [**Cobra** user guide](https://github.com/spf13/cobra/blob/main/site/content/user_guide.md) alongside these rules, which win in a conflict.

## Structure

- Keep CLI code in its own package (*e.g.* `internal/cobra/`), with one file per command and its `_test.go`.
- Test a command from the external package (*e.g.* `package cobra_test`), unless the existing tests use `package cobra` or the test needs a private name.
- Name constructors `{name}Cmd() *cobra.Command`, and pass shared state as parameters.
- Add all the subcommands in a single top-level `Execute()`.

## Commands

- Write the code of a command in `RunE` rather than in `Run`.
- Set `SilenceErrors: true` and `SilenceUsage: true` on the root command.
- Print the error in `Execute()`, and add the usage only for an unknown flag or command (`usage` in the example).
- Use `PersistentPreRunE` for setup that every command needs (logger, working dir), and `PreRunE` for the checks of one command.

## Flags

- Set flag constraints with `MarkFlagRequired()` and the other `MarkFlags*` methods.
- Declare each flag name as a package-level constant, in the file of the command that declares the flag, and reuse it in other files and tests.
- Name what a command or flag acts on in help text as the end user knows it (*e.g.* "project configuration"), not the file that stores it (`config.yml`).
- Read flag defaults from the environment with the helpers `getenv()` and `coalesce()` instead of `viper`, and add these helpers to a CLI package that lacks them.
  - The `getenv` helper turns a kebab-case flag name into a `SCREAMING_SNAKE_CASE` env var.
  - The `coalesce` helper returns the first non-empty string, so that a flag default is `coalesce(getenv(flagName), hardcodedDefault)`.

## Example

```go
func Execute() {
	root := rootCmd()
	root.AddCommand(fooCmd())

	if err := root.Execute(); err != nil {
		subcmd, _, _ := root.Find(os.Args[1:])
		usage(root, subcmd, err) // print cmd usage for unknown flag / command errors
		os.Exit(1) //nolint:revive
	}
}

func rootCmd() *cobra.Command {
	logLevel := "info"
	cmd := &cobra.Command{ /* ... */ }
	cmd.PersistentFlags().StringVar(&logLevel, flagLogLevel, coalesce(getenv(flagLogLevel), logLevel), "Set the logging level")
	return cmd
}

// usage prints err, then cmd usage when err is an unknown flag or command.
func usage(root, cmd *cobra.Command, err error) { /* ... */ }
```
