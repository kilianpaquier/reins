# Prose

These rules apply to every human doc.

- The project's own writing rules (instruction files, style guide) win where they differ.
- The language conventions of [code-docs.md](code-docs.md) win for doc comments.

## Sentences

- Keep the author's phrasing when it is correct and clear, and replace only what the prose rules list, when they're loaded.
- State a caveat where it applies, or in the doc's caveat section when it applies to the whole tool.
- Link external concepts to their upstream docs instead of explaining them.

Shortening a span cuts words, never points.
For example, this one holds five points (hourly, on a command, in the background, used by the next run, no wait) in 39 words:

```md
The tool checks for a new release once an hour when you run a command.
If it finds one, it downloads it in the background, so the next run uses it, while the current run keeps going without waiting.
```

The rewrite keeps the five points in 24 words, with no chained clause:

```md
Once an hour, any command you run downloads the latest release in the background for the next run to use, without making you wait.
```

## Level of detail

A doc for people covers the outcome the reader sees and the steps they take, never how the tool works inside.

- Name a thing and describe an outcome as the reader sees them ("uploads are retried"), never by the mechanism ("a backoff loop wraps the transport").
- Leave out internals the reader never touches (libraries, protocols, sockets, config keys, internal paths, flags).
- Keep them when the reader must act or choose because of them, or when the doc's job is to explain them.
- Drop a detail the reader would act the same without, and one the heading, another page or the tool's own docs already give.
- Keep a section you write no longer than its sibling sections, and propose moving the cases beyond the reader's job to a reference section or page.
- Keep a caveat that ordinary use runs into, and leave out a rare edge case.
- Ask before leaving out an edge case that weakens a guarantee the doc makes.
- Say in the caveat's sentence what the reader can do about it, when they can do something.

## Examples, lists and tables

- Introduce an example, a list or a table with a sentence only when it adds something the heading and the content don't, never one that restates them.
- Never nest a list in a list, and turn the inner items into the sentences of a paragraph.
- Use a callout (note, warning) only for a caveat that blocks the reader, in the syntax of the sibling docs.
- Keep each example runnable and minimal.
- Show the call right after the sentence that states it, and explain only what the code doesn't show.
- Use real names from the code for branches, flags and paths, and placeholders the reader can spot for versions, hosts and secrets (`X.Y.Z`, `registry.example.com`).

For example, an introducing sentence that earns its place reads "This config keeps nightly backups for 30 days:" or "Here the service waits for its database, then starts:".
