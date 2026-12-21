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
and the [**Google** Java Style Guide](https://google.github.io/styleguide/javaguide.html) alongside these rules, which override them on any conflict.

## Structure

- Match the project's test framework, and use **JUnit** Jupiter (`org.junit.jupiter.api`) when it has none.
- Name a test class after the class it tests with a `Test` suffix (*e.g.* `JsonReaderTest`), in the same package under `src/test/java/`.
- Group the tests of each tested method in a `@Nested` inner class named after it in UpperCamelCase (*e.g.* `Parse` for `parse()`), even when the class has one method.
- Name each test method in plain lowerCamelCase after the behaviour it checks (*e.g.* `throwsOnInvalidJson`, `returnsDefaultNameWhenUnset`), with no `test` prefix and no underscore.
- Use `@TempDir` for file I/O, and `@AfterEach` for teardown and state restore.
- Prefer literal fixtures (`src/test/resources/` files, inline values) over builder helpers, and write every expected value and assertion inline in its test method.

## Assertions and mocks

- Match the project's assertion library, and use **AssertJ** `assertThat` when it has none.
- Catch an expected exception with `catchThrowable(() -> ...)` in `Act`, and assert it in `Assert` with `assertThat(thrown).isInstanceOf(...)`.
- Mock with **Mockito** through `@ExtendWith(MockitoExtension.class)` and `@Mock` fields, whose default strict stubs fail a test that leaves a stub unused.

### Example

A file fixture:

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

A mocked dependency:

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

A table test is a `@ParameterizedTest` fed by a `@ValueSource`, a `@CsvSource` or a `@MethodSource` of `argumentSet` rows, with the error rows and the success rows in separate methods.
Each method parameter is named after what it holds, and `expected` for a success:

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
