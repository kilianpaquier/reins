---
alwaysApply: false
applyTo: "**/*.java,**/*.java.*"
description: Java conventions
globs: ["**/*.java", "**/*.java.*"]
paths: ["**/*.java", "**/*.java.*"]
trigger: glob
---

# Java

Follow the [**Google** Java Style Guide](https://google.github.io/styleguide/javaguide.html) alongside these rules, which override it on any conflict.

## Formatting

- Indent each block by 4 spaces in place of the guide's 2, and each continuation line by 4 as the guide does, unless the project's formatter config sets other widths.
- Put each annotation of a class, method or field on its own line above the declaration (*e.g.* `@Mock` above `private ConfigStore store;`), keeping parameter annotations inline.

## Comments

- Write Javadoc on every public or protected class, member and record component, skipping only a getter with nothing more to say and an `@Override` method.
- Open it with a summary fragment, a third-person verb phrase for a method ("Returns the customer ID."), capitalized and ending with a period.
- Add a `@param`, `@return` or `@throws` tag only when it says more than the signature and the name, and never with an empty description.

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
