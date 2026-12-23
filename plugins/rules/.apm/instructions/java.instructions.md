---
alwaysApply: false
applyTo: "**/*.java,**/*.java.*"
description: Java conventions
globs: ["**/*.java", "**/*.java.*"]
paths: ["**/*.java", "**/*.java.*"]
trigger: glob
---

# Java

Follow the [**Google** Java Style Guide](https://google.github.io/styleguide/javaguide.html) alongside these rules, which win in a conflict.

## Formatting

- Indent a block by 4 spaces (not the guide's 2) and a continuation line by 4 (as in the guide), unless the project's formatter config sets other widths.
- Put each annotation of a class, method or field on its own line above it (*e.g.* `@Mock` above `private ConfigStore store;`), and keep a parameter's annotation inline.

## Comments

- Write Javadoc on every public or protected class, member and record component, except an `@Override` method and a getter whose name says it all.
- Start a Javadoc comment with a short summary, capitalized and ending with a period, and start a method's summary with a third-person verb ("Returns the customer ID.").
- Add a `@param`, `@return` or `@throws` tag only to say more than the signature and the name, and always give it a description.

### Example

```java
/** Reads JSON documents from the file system. */
public final class JsonReader {

    /**
     * Parses the file at {@code path} into a map of its top-level keys.
     *
     * @throws JsonParseException When the file isn't valid JSON.
     */
    public Map<String, Object> read(Path path) throws IOException { ... }
}
```
