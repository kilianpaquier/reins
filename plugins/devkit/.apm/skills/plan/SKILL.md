---
description: |
  Use before writing or changing a plan: in plan mode, or when asked for a plan or for no edits yet.
license: MIT
name: plan
user-invocable: false
---

# Plan

Write a plan that the user can approve quickly, and that agents can build in a session cleared on approval.

- Take the change to plan from the conversation.
- Write the plan in the runtime's plan file in plan mode, and in the reply outside plan mode.

## 1. Design

- Find every place the change applies to (files, runtimes, values already in use), and check each fact in the code and the official docs, before you design the change.
- Design the change as the steps the program runs, in the user's own words, then remove each new function, type, option, parameter and file that no step needs.
- Plan the smallest version that is useful on its own (*e.g.* one config file before one per directory).
- Start from the plan file, not from the earlier session, to build or change an existing plan.
- Read again only the files that the plan or the user's correction names, unless the correction starts the design over.
- Fix every bug you know of in the design before you show the plan, instead of listing the bug as a guess or a limit.
- Run step 1 of the `devkit:delegate` skill for a change that does several things, to choose who builds each piece.

Done when the design has only what the request needs.

## 2. Write

Write the plan in these parts, in this order, and move into them what plan mode asks for (*e.g.* its verification section goes in `Technical details`):

1. Write a title that says what changes, then one sentence on what the user gets, with an example for anything new.
2. Explain in `Context` why the change is needed and how things work today, in about five lines.
3. Show in `Design` the call tree and signatures for code, or the steps in order for the rest, then the code or rules that matter most, in a `diff` block with the old and new lines.
4. List in `Breaking changes`, only if there are any, what stops working for the users (*e.g.* an old config file, a renamed flag) and what they must do.
5. List in `Your choices` only what the user asked for, picked or refused, in the user's words.
6. List in `My guesses` every choice you made for the user, and no unchecked fact, starting with the ones they may refuse, with its reason, then one line each on tests, docs and what is left for later.
7. Write `Pieces`, only if an agent builds a piece, as a table with the columns `Piece`, `Files`, `Agent`, `Model` and `Waits for`.
8. Give in `Technical details`, in about 15 lines, only what the agents can't find in the other parts (*e.g.* where a line goes, an easy mistake, the checks to run).

- Keep all the parts before `Technical details` to about 60 lines, code, tables and blank lines included, without counting `My guesses` or the text of a changed rule or skill.
- Put everything the user should decide or could refuse before `Technical details`, since the user may stop reading there.
- Say what a function, file or setting does where the plan first names it, since the user may not have the code in mind.
- Read the calls in the code before you draw a call tree, and put one function per line, under each function whose body calls that function, in the order of the calls.
- Keep in a call tree only the functions that change and the functions that lead to a change.
- Draw an option or a callback under the function that runs the option or the callback, and leave fields, files and groups of functions out of a call tree.
- Write after a call tree the signature of each new function or type, and the old and new signatures of a changed one, with a short comment on what the code does and no doc comment.
- Draw one call tree per way to reach the changed code, with `+` for a new function, `-` for a removed one, `~` for a changed or moved one, and the length of each function:

  ```diff
   Generate # 12 lines
  ~├── parse # moved before render, 40 lines
  +│   └── readHeader # 15 lines
  ~├── render # from 79 to 68 lines
  -└── clean # 9 lines

  -func parse(path string) (Header, error)
  +func parse(fsys fs.FS, path string) (Header, error) // reads the file from fsys
  +func readHeader(line string) Header // splits a line into its fields
  ```

- Name in the line on tests each test you change, merge or delete, and a new test only for a use case that no test covers.
- Leave out of the plan any list of the callers and files the change affects, since the call tree already shows them.
- Say each fact once, in the part of the plan where the reader needs the fact.

Done when the plan has every part the change needs.

## 3. Show

- Check the code of the plan against the language rule file before you show the plan.
- Read the plan again before you show the plan, to check the text against everything the user asked, corrected or refused, and to use simpler and fewer words.
- Show the plan in a separate turn, once every edit of the plan file has worked, since the user sees the old plan after a failed edit.
- Show the whole plan again after a question or a correction, by editing only the parts that change, and keep the plan as short as before.

Done when the user approves the plan.
