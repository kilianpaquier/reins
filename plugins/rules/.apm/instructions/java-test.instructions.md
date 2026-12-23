---
alwaysApply: false
applyTo: "**/src/test/**/*.java,**/src/test/**/*.java.*,**/*Test.java,**/*Test.java.*"
description: Java test file conventions
globs: ["**/src/test/**/*.java", "**/src/test/**/*.java.*", "**/*Test.java", "**/*Test.java.*"]
paths: ["**/src/test/**/*.java", "**/src/test/**/*.java.*", "**/*Test.java", "**/*Test.java.*"]
trigger: glob
---

# Java tests

Follow the [**JUnit** user guide](https://docs.junit.org/current/user-guide/)
and the [**Google** Java Style Guide](https://google.github.io/styleguide/javaguide.html) alongside these rules, which win in a conflict.

## Structure

- Use the project's test framework, or **JUnit** Jupiter (`org.junit.jupiter.api`) in a project without a test framework.
- Name a test class after the class it tests with a `Test` suffix (*e.g.* `JsonReaderTest`), in the same package under `src/test/java/`.
- Group the tests of each method in a `@Nested` inner class named after it in UpperCamelCase (*e.g.* `Parse` for `parse()`), even for a class with one method.
- Name each test method in lowerCamelCase after the behaviour it checks (*e.g.* `throwsOnInvalidJson`, `returnsDefaultNameWhenUnset`), with no `test` prefix and no underscore.
- Use `@TempDir` to read or write files, and `@AfterEach` to clean up and restore state.
- Prefer plain fixtures (`src/test/resources/` files, inline values) to helpers that build them.
- Write every expected value and assertion directly in its test method.

## Assertions and mocks

- Use the project's assertion library, or **AssertJ** `assertThat` in a project without an assertion library.
- Catch an expected exception with `catchThrowable(() -> ...)` in `Act`, and check it in `Assert` with `assertThat(thrown).isInstanceOf(...)`.
- Mock with **Mockito**, using `@ExtendWith(MockitoExtension.class)` and `@Mock` fields, and use every stub you write, since an unused one fails the test by default.

### Example

With a file fixture:

```java
package com.example.files;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.catchThrowable;

import java.nio.file.Files;
import java.nio.file.Path;
import org.junit.jupiter.api.Nested;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

class JsonReaderTest {

    @Nested
    class Read {

        @Test
        void throwsOnInvalidJson(@TempDir Path dir) throws Exception {
            // Arrange
            Path path = dir.resolve("bad.json");
            Files.writeString(path, "{invalid}");
            JsonReader reader = new JsonReader();

            // Act
            Throwable thrown = catchThrowable(() -> reader.read(path));

            // Assert
            assertThat(thrown)
                .isInstanceOf(JsonParseException.class)
                .hasMessageContaining("unexpected character");
        }
    }
}
```

With a mocked dependency:

```java
package com.example.config;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.Mockito.when;

import java.util.Optional;
import org.junit.jupiter.api.Nested;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

@ExtendWith(MockitoExtension.class)
class ConfigServiceTest {

    @Mock
    private ConfigStore store;

    @Nested
    class Name {

        @Test
        void returnsDefaultNameWhenUnset() {
            // Arrange
            when(store.read("name")).thenReturn(Optional.empty());
            ConfigService service = new ConfigService(store);

            // Act
            String name = service.name();

            // Assert
            assertThat(name).isEqualTo("world");
        }
    }
}
```

Write a table test as a `@ParameterizedTest` with a `@ValueSource`, a `@CsvSource` or a `@MethodSource` of `argumentSet` rows.
Put the error rows and the success rows in separate methods.
Name each method parameter after what it holds, and the result of a success `expected`:

```java
package com.example.time;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.catchThrowable;

import java.time.Duration;
import java.time.format.DateTimeParseException;
import org.junit.jupiter.api.Nested;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;
import org.junit.jupiter.params.provider.ValueSource;

class DurationTest {

    @Nested
    class Parse {

        @ParameterizedTest
        @ValueSource(strings = {"", "3x"})
        void rejectsInvalidDuration(String raw) {
            // Act
            Throwable thrown = catchThrowable(() -> Duration.parse(raw));

            // Assert
            assertThat(thrown).isInstanceOf(DateTimeParseException.class);
        }

        @ParameterizedTest
        @CsvSource({
            "PT3S, 3",
            "PT2M, 120",
        })
        void parsesDuration(String raw, long expected) {
            // Act
            Duration duration = Duration.parse(raw);

            // Assert
            assertThat(duration).hasSeconds(expected);
        }
    }
}
```
