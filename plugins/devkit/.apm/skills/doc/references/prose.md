# Prose

These rules apply to every human doc.

- Follow first the project's own writing rules (instruction files, style guide) and, for doc comments, the language conventions of [code-docs.md](code-docs.md).

## Sentences

- Write easy words in easy sentences that the reader understands on the first read, in doc comments too.
- Keep the author's words that are correct and clear, and replace only what the prose rules list, where they're loaded.
- Write a caveat where it applies, or in the doc's caveat section for one about the whole tool.
- Link to the official docs of an outside idea instead of explaining it.

Shorten a span by cutting words and keeping every point.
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

A doc for people says what the reader sees and the steps they take, and leaves out how the tool works inside.

- Name a thing or a result as the reader sees it ("uploads are retried") rather than by how it works ("a backoff loop wraps the transport").
- Leave out internals the reader never touches (libraries, protocols, sockets, config keys, internal paths, flags).
- Keep the internals the reader must act on or choose from, and the internals the doc's job is to explain.
- Drop a detail that changes nothing for the reader, or that the heading, another page or the tool's own docs already give.
- Give a new feature one sentence and one example, and keep its section no longer than its siblings.
- Propose moving cases beyond the reader's job to a reference section or page.
- Keep a caveat that readers meet in ordinary use, leave out a rare edge case, and ask first about one that weakens a guarantee the doc makes.
- Say in the sentence of a caveat what the reader can do about it, if anything.

## Examples, lists and tables

- Introduce an example, a diagram, a list or a table only with a sentence that adds something to the heading and the content.
- Keep a list to a single level, and write inner items as the sentences of a paragraph.
- Use a callout (note, warning) only for a caveat that blocks the reader, in the syntax of the sibling docs.
- Keep each example short, and make sure it runs.
- Show a configuration example with its parent keys, so that the reader can paste the example as it is.
- Show a call right after the sentence that talks about it, and explain only what the code leaves out.
- Use real names from the code for branches, flags and paths, and obvious placeholders for versions, hosts and secrets (`X.Y.Z`, `registry.example.com`).

These two introducing sentences add something: "This config keeps nightly backups for 30 days:" and "Here the service waits for its database, then starts:".
