# README, CONTRIBUTING and docs pages

Badges, the title and a generated table of contents are layout, so leave them alone and work on the content.
Keep a table of contents written by hand in step with the sections.

## Reader path

The repository decides the structure.

- Lead the reader from what the project is and whether they need it, to how to start, how to use it for their tasks, then the reference.
- Keep an existing structure that already leads the reader from the intro to the reference.
- Propose a new structure for a part that breaks the reader path, and ask before you change that part.
- Put the default way and the common tasks before the configuration and the rare cases.
- Ask before you rename a section, since other docs and sites may link to it.

Follow these rules for the content you write.

- Start the content with an intro of one to three sentences that says what the project is and why the reader would use it.
- End the getting started section on something the reader can see working, and number its steps if they must run in order.
- Name a new section after what the reader wants to do or know (*e.g.* "Rotating credentials"), rather than with a general name such as "Usage" or "Advanced".
- Write about a limitation only if the code or an issue shows it, and leave out a section for a limitation nothing shows.
- Order the columns of a new options table name, required, default, description, and keep the order of an existing one.

## Kinds of content

A README may hold every kind of content, but each section holds only one.

| Kind        | Serves                | Holds                                        |
| ----------- | --------------------- | -------------------------------------------- |
| Tutorial    | a newcomer learning   | one guided path that works end to end        |
| How-to      | someone with a goal   | the steps for that goal and their caveats    |
| Reference   | someone looking it up | complete, dry facts, often a table           |
| Explanation | someone asking why    | the reasoning, the tradeoffs, the background |

A how-to that grows a parameter table, or setup steps that start to explain the design, mix two kinds.

- Propose moving a part that doesn't fit its section to a section of its kind, with a one-sentence link in its place, and ask before you move the part.
- Keep a single sentence that says why next to the rule it explains.
- Propose splitting a README that grows into several long guides, into the docs site or into separate files linked from the README, and ask before you split it.

## Sets of items

A set is a group of similar items such as skills, commands or options.

- Give an item of a set that needs a paragraph a heading of its own, named after the item, so that the reader can find it, link to it and jump to it.
- Write an item of a set that needs one sentence as a bullet that names the item inside the sentence ("The `--verbose` flag prints every request").
- Cover the same points for every item of a set (what it does, when you use it, how you start it), and vary the wording from one item to the next.
- Give every item of the set the same form, the one the longest item needs.

## CONTRIBUTING

It is for contributors, so write only what a first change needs, and leave out what a user needs.

- Say how to set up the project.
- Say how to run the checks and regenerate files.
- Say how a change gets its version and its release.
- Say where each kind of file goes.

## Docs site pages

- Use the frontmatter and the shortcodes of the sibling pages.
- Translate the text, instead of paraphrasing it, to update the other languages of a page.
