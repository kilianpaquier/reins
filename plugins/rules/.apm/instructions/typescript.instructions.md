---
alwaysApply: false
applyTo: "**/*.ts,**/*.ts.*,**/*.tsx,**/*.tsx.*,**/*.js,**/*.js.*,**/*.jsx,**/*.jsx.*,**/*.mjs,**/*.mjs.*"
description: TypeScript / JavaScript conventions
globs: ["**/*.ts", "**/*.ts.*", "**/*.tsx", "**/*.tsx.*", "**/*.js", "**/*.js.*", "**/*.jsx", "**/*.jsx.*", "**/*.mjs", "**/*.mjs.*"]
paths: ["**/*.ts", "**/*.ts.*", "**/*.tsx", "**/*.tsx.*", "**/*.js", "**/*.js.*", "**/*.jsx", "**/*.jsx.*", "**/*.mjs", "**/*.mjs.*"]
trigger: glob
---

# TypeScript / JavaScript

Follow the [**Google** TypeScript Style Guide](https://google.github.io/styleguide/tsguide.html) alongside these rules, which win in a conflict.

## Functions and exports

- Use named exports only, and export functions as arrow functions (`export const parse = (...) => { }`).
- Name files in `kebab-case`, unless the framework has its own convention ([**React**](https://react.dev) and [**Next.js**](https://nextjs.org) components).

## Types

- Write enum values as SCREAMING_SNAKE_CASE strings.
- Give a value of unknown type the `unknown` type and narrow it, instead of using `any`.
- Declare an object type with an `interface`, and use `type` only for unions, intersections, tuples and mapped types.
- Narrow a value with a type guard, and use `as` or a non-null `!` only for a reason that is obvious or written in a comment above it.
- Mark a class property `readonly` if nothing changes it after the constructor.

## Async

- Await or return every promise, or mark one you ignore on purpose with `void`.

## Expressions

- Use `??` or `??=` to replace `null` or `undefined` with a default, and `||` only for a default that must also replace `0`, `""` or `false`.

## Style

- Write no semicolons ([**ESLint**](https://eslint.org)/[**Prettier**](https://prettier.io) `semi: false`).
- Put braces around every `if`, `else`, `for` and `while` body, even a single statement.
- Write plain control flow, without labels, labeled `break`/`continue` or any other goto-style jump.
- Sort imports alphabetically within each group (**ESLint** `sort-imports`).
- Import a symbol you use only as a type with `import type` (**ESLint** `consistent-type-imports`).

## Comments

- Write [**JSDoc**](https://jsdoc.app) on every exported function, starting with a verb in the third person ("Returns...", not "Return...").
- Add a `@param`, `@returns` or `@throws` tag only to say more than the signature and the name, and leave types in braces out of every tag, since TypeScript already has them.
- Put a hyphen between a **JSDoc** tag's name and its description (`@param maxLength - Length past which the name is cut with an ellipsis.`).

### Example

```typescript
/**
 * Formats the user's display name, or their email when they have none.
 *
 * @param maxLength - Length past which the name is cut with an ellipsis.
 *
 * @returns The display name, never empty.
 *
 * @throws A `RangeError` when `maxLength` is below 1.
 */
export const formatName = (user: User, maxLength: number): string => { ... }
```

## Tests

- Use the project's test framework ([**Bun**](https://bun.sh) test, [**Jest**](https://jestjs.io), [**Vitest**](https://vitest.dev)).
- Name test files `*.test.ts`, and write the tests with `describe` and `test`.
- Mock with `spyOn`, and restore the mocks in `afterEach` the way the framework does (*e.g.* `mock.restore()` **Bun**, `jest.restoreAllMocks()` **Jest**, `vi.restoreAllMocks()` **Vitest**).

### Example

For synchronous code:

```typescript
describe("myFunction", () => {
  afterEach(() => restoreMocks()) // framework-specific teardown

  test("should return processed value", () => {
    // Arrange
    spyOn(dep, "read").mockReturnValue("raw")

    // Act
    const result = myFunction("input")

    // Assert
    expect(result).toEqual("processed")
  })
})
```

For asynchronous code, `await` it in an `async` test:

```typescript
describe("myFunction", () => {
  afterEach(() => restoreMocks()) // framework-specific teardown

  test("should return processed value", async () => {
    // Arrange
    spyOn(dep, "fetch").mockResolvedValue({ ok: true, data: "raw" })

    // Act
    const result = await myFunction("input")

    // Assert
    expect(result).toEqual("processed")
  })
})
```
