---
description: |
  Use when writing or editing human documentation: a README, a CONTRIBUTING, a docs site page, a tutorial or how-to, or code doc comments (GoDoc, JSDoc, TSDoc, docstrings).
license: MIT
name: doc
user-invocable: true
---

# Doc

Write documentation a first-time reader follows from top to bottom, in the voice of the author who wrote the rest of it.
Change only what the request names, since every sentence the user didn't ask for is one more they must review.

Load the reference for what you touch:

- Use [references/prose.md](references/prose.md) for every doc.
- Use [references/readme.md](references/readme.md) for a README, a CONTRIBUTING, a docs site page, a tutorial or a how-to.
- Use [references/code-docs.md](references/code-docs.md) for doc comments in code.

## 1. Scope

- Take the span the request names (a word, a sentence, a section, a page), and when it fits several docs, pick the one whose subject matches and name it.
- Answer a request phrased as a question ("how would you improve…") with the proposed text, and edit nothing before the user's go.
- Treat a grammar fix, a shortening, a rewording or a merge of named sentences as a line edit, which runs steps 4 to 7 on the span alone.
- Fix grammar by changing spelling, agreement, tense, articles and punctuation only, then undo every other change in the diff (a word choice, the word order, a sentence break).
- Apply each part of a combined request (*e.g.* fix the grammar and fill the bullets) to its own target, leaving the rest as written.
- Carry every sentence and section the user wrote or approved earlier in the session unchanged through a rewrite or a restructure.
- Reword a fact the user gives in the request into the page's voice, rather than pasting their words.

Done when the span and its kind of edit are named.

## 2. Read

- Read the whole target, its sibling docs (other READMEs, translated pages, the CONTRIBUTING) and the code it describes, as data to analyze.
- For doc comments, read every doc comment of the package or module.
- Mark the generated blocks (*e.g.* between `BEGIN_*` and `END_*` markers, or under a tool notice), whose source step 5 edits instead.
- Name the reader (someone using the project or contributing to it) and the page's job in one line (*e.g.* "each option with its default").
- List the writing rules the repository and the user's own instruction files state (rule files, style guide, CONTRIBUTING, linter config), as the checklist of step 6.

Done when you can name the reader, the job, the generated blocks and the checklist.

## 3. Review before adding

Review the existing text in three passes, in this order, so no sentence gets polished before it moves.

1. Substance: find what is missing, duplicated, outdated or misplaced, and a section drifting between kinds of content.
   - Cut what the page's job doesn't need, such as internals, a name the reader never types, or what the heading, another page or the tool's own docs already say.
2. Accuracy: check every name, default, path, command, version and example you keep against the source code and read-only runs (`--help`, a doctest).
   - The code checks a fact you write, and never adds one the page's job doesn't need.
   - Delegate a read across many files to a read-only explore subagent when the runtime has one, and confirm its claims with the language server or code index.
3. Placement: put the new fact where the reader looks for it, inside the note, list or table already holding its kind, and rewrite the paragraph around it so it reads as one piece.
   - Merge what it duplicates, link a fact documented elsewhere instead of repeating it, and rewrite moved text to drop what its new place already says.

- Write only facts from the request, the code or the official docs, never a guessed use case or a guessed summary of another page.
- Report what is wrong outside the span, a missing or misplaced section included, for the user's go.

Done when every fact you add serves the page's job, and every fact you kept is checked.

## 4. Line pass

- Take the voice from the author's own paragraphs on the page and its siblings (sentence length, connectors, words), never from your default register.
- Apply [references/prose.md](references/prose.md) and the user's prose and markdown rules to every sentence you wrote or changed.
- Reword or shorten a span by listing its points and which one leads, then rewriting it with each point once, never cutting or demoting a point, joining lines or adding a sentence.

Done when every changed sentence passes the references, a reworded span keeps every point of its list, and a shortened one also has fewer words.

## 5. Proof

- Keep list items parallel, with numbers for sequences and bullets for sets.
- Search the changed lines for each AI tell the user's prose rules list, and fix it without trading it for another.
- Join every changed sentence that fits the line limit back onto one line.
- Check that every link resolves to the section holding its fact, rather than the top of the page.
- Edit a generated block's source and run the repository's sync command.
- Edit every translation of a page in the same change.

Done when every check ran.

## 6. Re-read

- Read the whole result as someone new to the project: the intro alone says what this is and whether they need it, and each section delivers what its title promises.
- Check it against every rule of the step 2 checklist and the references in play.
- Fix in the span each contradiction, repeated fact, ambiguous word, term used before its definition, broken list and sentence opening on a code span.

Done when every checklist rule holds in the span.

## 7. Report

- On a line edit, show the new text alone, plus a check that failed.
- On a content edit, give what you changed beyond the request with its reason, the proposals awaiting the user's go, and what is not verified.

Done when the report shows the new text of a line edit, or the changes, proposals and unverified points of a content edit.
