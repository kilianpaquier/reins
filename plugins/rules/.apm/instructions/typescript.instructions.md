---
alwaysApply: false
applyTo: "**/*.ts,**/*.ts.*,**/*.tsx,**/*.tsx.*,**/*.js,**/*.js.*,**/*.jsx,**/*.jsx.*,**/*.mjs,**/*.mjs.*"
description: TypeScript / JavaScript conventions
globs: ["**/*.ts", "**/*.ts.*", "**/*.tsx", "**/*.tsx.*", "**/*.js", "**/*.js.*", "**/*.jsx", "**/*.jsx.*", "**/*.mjs", "**/*.mjs.*"]
paths: ["**/*.ts", "**/*.ts.*", "**/*.tsx", "**/*.tsx.*", "**/*.js", "**/*.js.*", "**/*.jsx", "**/*.jsx.*", "**/*.mjs", "**/*.mjs.*"]
trigger: glob
---

# TypeScript / JavaScript

Follow the [**Google** TypeScript Style Guide](https://google.github.io/styleguide/tsguide.html) alongside these rules, which override it on any conflict.

## Functions and exports

- Export functions as arrows: `export const parse = (...) => { }`.
- Use named exports only.
- Name files `kebab-case`, unless the framework's convention says otherwise ([**React**](https://react.dev) and [**Next.js**](https://nextjs.org) components).

## Types

- Write enum values as SCREAMING_SNAKE_CASE strings.
- Type an unknown value as `unknown` and narrow it, rather than `any`.
- Declare an object type with an `interface`, keeping `type` for unions, intersections, tuples and mapped types.
- Narrow a value with a type guard, and use `as` or a non-null `!` only when the reason is obvious or stated in a comment above it.
- Mark a class property that's never reassigned after the constructor `readonly`.

## Async

- Await, return or deliberately `void` every promise.

## Expressions

- Default a nullish value with `??` or `??=`, keeping `||` for a fallback that must also replace `0`, `""` or `false`.

## Style

- Write no semicolons ([**ESLint**](https://eslint.org)/[**Prettier**](https://prettier.io) `semi: false`).
- Brace every `if`, `else`, `for` and `while` body, a single statement included.
- Write plain control flow, with no labeled statement, labeled `break`/`continue` or goto-style jump.
- Sort imports alphabetically within each group (**ESLint** `sort-imports`).
- Import a symbol used only as a type with `import type` (**ESLint** `consistent-type-imports`).

## Comments

- Write [**JSDoc**](https://jsdoc.app) on every exported function, opening with a third-person verb phrase ("Returns…", not "Return…").
- Add a `@param`, `@returns` or `@throws` tag only when it says more than the signature and the name, with no type in braces, since TypeScript carries the types.
- Separate a tag's name from its description with a hyphen (`@param maxLength - Length past which the name is cut with an ellipsis.`).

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

- Match the project's framework ([**Bun**](https://bun.sh) test, [**Jest**](https://jestjs.io), [**Vitest**](https://vitest.dev)).
- Name test files `*.test.ts`, structured with `describe` and `test`.
- Mock with `spyOn`, and put the framework's teardown in `afterEach` (*e.g.* `mock.restore()` **Bun**, `jest.restoreAllMocks()` **Jest**, `vi.restoreAllMocks()` **Vitest**).

### Example

Synchronous code:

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

Asynchronous code, awaited in an `async` test:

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
