---
applyTo: "**/*_test.*,**/*.test.*,**/*.spec.*,**/test_*.py,**/*Test.java,**/*Test.java.*,**/src/test/**/*.java,**/src/test/**/*.java.*,**/*.bats"
description: Language-neutral test file conventions
globs: ["**/*_test.*", "**/*.test.*", "**/*.spec.*", "**/test_*.py", "**/*Test.java", "**/*Test.java.*", "**/src/test/**/*.java", "**/src/test/**/*.java.*", "**/*.bats"]
paths: ["**/*_test.*", "**/*.test.*", "**/*.spec.*", "**/test_*.py", "**/*Test.java", "**/*Test.java.*", "**/src/test/**/*.java", "**/src/test/**/*.java.*", "**/*.bats"]
trigger: glob
---

# Tests

These rules apply to test files in any language and win over the code rules, and the test rule file of a language (*e.g.* Go tests) wins over them in a conflict.

## Cases

- Review the tests of the code you change before you add a test, and correct, merge or delete each test that repeats a use case or covers a use case that is gone.
- Write one test per use case, which is something a user could say in one sentence (*e.g.* "a forced run rewrites an edited file").
- Add a new input to the test that already covers its use case, as a table row if the steps are the same and the values are short.
- Write one row per input a user can really give (*e.g.* each form of a URL, each file prefix), even if several rows run the same code, and one row per kind of wrong input.
- Write a separate test, outside any table, for an input that needs an `if`, a file or mocks that the other rows don't.
- Keep one short test per public function, even a one-line one, and write none for a getter, a constant, code nothing can reach or a wrapped error no caller checks.
- Test what your code does rather than what a library does, except for a few rows on library behaviour that your docs promise.
- Call the public functions in new tests, as a user of the code would, and keep the tests that private functions already have.
- Test a behaviour on the function that does it, and test on its callers only that they call it and what their own docs promise (*e.g.* an error, a returned field).
- Add an item that must stay to a test of items left out (*e.g.* a normal file next to an ignored one).

## Layout

- Mark the phases of a test `Arrange`, `Act` and `Assert`, capitalized and without a period, in the file's comment syntax (`// Arrange`, `# Arrange`), and skip the marker of an empty phase.
- Put one blank line between the phases of a test, and split a long `Arrange` into steps under a single `Arrange` marker.
- Put a blank line in `Assert` before you read a value back to check it (*e.g.* a written file), if three or more asserts come before.
- Write a value directly in the call that uses it (*e.g.* a context, a file's content), and make a variable only for a value used twice outside a table or a long input of `Act`.
- Write each value of a table in its row rather than in a variable, even a string that several rows repeat.
- Write every expected value and assertion directly in its test, instead of computing the value the way the code does.
- Use a file or a plain value as test data rather than a helper that builds it.
- Control time with a fake clock rather than a real wait (*e.g.* `testing/synctest` in Go).
- Keep the text that the tested code prints out of the user's terminal, by sending the text to a variable or to an output that drops everything (*e.g.* `io.Discard` in Go).
