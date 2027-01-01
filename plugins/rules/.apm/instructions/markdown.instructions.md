---
applyTo: "**/*.md,**/*.md.*"
description: Markdown file conventions
globs: ["**/*.md", "**/*.md.*"]
paths: ["**/*.md", "**/*.md.*"]
trigger: glob
---

# Markdown

Follow the default [**markdownlint** rules](https://github.com/DavidAnson/markdownlint/blob/main/doc/Rules.md) alongside these rules, which win in a conflict.

## Human docs

Run the `devkit:doc` skill, where it is available, before every edit of a README, a CONTRIBUTING or a docs page, even for one word, and even if the skill ran for the last request.

- Write an intro or an explanation as paragraphs of connected sentences.
- Put steps, requirements, limitations and technical facts (paths, limits, defaults, files) in lists, with one sentence per item and a single level.
- Use a table for facts the reader looks up by two things (option and platform, resource and condition), with at most one table per section.
- Give sibling sections the same form.
- Write as the author's opinion (*e.g.* "we recommend", "I prefer") only what the user stated.
- Use the heading style and decoration the document already has.
- Edit a page without starting a build, a render or a server, since a page is prose, not code.

## Sentences

- Write a tool, product or brand name in **bold** every time in running text, list items and table cells, and plain in a heading or a code span.
- Link the first mention of an external tool to its site, with the link around the bold name.
- Leave a platform every developer uses without a link (an operating system, **git** and its hosts, a shell, an editor, **Docker**).
- Write identifiers, flags, environment variables, config keys, paths and short commands in backticks, and an idea in plain words ("the config directory").
- Call a value by its product name (**Visual Studio Code**, not `vscode`).
- Describe an option by what it does, and leave its key to the page that lists the options.
- Bold a label that introduces a block (*e.g.* `**APM package**:` above a code block), and the first term of each item in a list of definitions, but no other bullet label.

## Blocks and links

- Put a command that takes several lines or is a key step such as installation in a fenced block with its language.
- Put output or file content shown as an example in a fenced block.
- Put a link on the words that name the page's subject, inside a sentence that says something by itself, and not on "deep dive", "here" or "see".
- Link to the section that holds the fact rather than to the top of its page, and never to a source file of the repository.
- Write links inline as `[text](url)`, and a URL that must stay visible as `<url>`.

## Layout

- Put each sentence you write or reword on its own line, and leave the lines you don't touch as they are.
- Reword a sentence that is too long before you break it, and break it with a plain newline, without adding a period or a capital:

  ```md
  The cache keeps each response for an hour and serves it while the upstream is down, and once an entry expires, the cache refreshes it in the background from the closest healthy replica, so a slow or unreachable upstream never blocks a request that a stale entry can still answer.
  ```

  The new version rewords the facts instead of only cutting them, in two sentences that each fit on one line:

  ```md
  The cache serves each response for up to an hour, even when the upstream is down.
  Once an entry expires, the cache refreshes it from the closest healthy replica and keeps answering with the old copy until the new one arrives.
  ```

- Write a heading in sentence case as a noun phrase, with no link and no skipped level.
- Give every section more than a single sentence (*e.g.* a second one, a list, a table, a code block).
- Keep a table cell to one clause, and a table header to a short noun phrase.
- Use `-` for unordered lists and `1.`, `2.`, `3.` for ordered ones.
- Put a comment at the end of a line one space after the text before it, without lining it up with the comments of other lines.
- Align the `|` of a table vertically by padding cells and separator row to the column width, and align nothing else.

| Column A     | Column B       |
| ------------ | -------------- |
| short        | a longer value |
| longer value | another value  |
