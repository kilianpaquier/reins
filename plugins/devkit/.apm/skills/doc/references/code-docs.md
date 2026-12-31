# Code doc comments

Describe what the code promises to the person who calls it, and leave out how it works inside.

## Learn the conventions first

Take syntax, tags, placement and link format from these sources, in order, since they change with the language.

1. The project's instruction files for that language (*e.g.* a `go.instructions.md`, a style guide).
2. The existing doc comments of the same package or module, which show what the project already does.
3. The language's official documentation guide.

Follow the earlier one in that list for a point where two of them disagree, and say so in the report.

## Content

- Say in the first sentence what the symbol returns, or what it does for a symbol callers use for its effect, and name the symbol where the language asks for it.
- Write easy words in easy sentences, and name things as the caller writes or sees them (*e.g.* "the `{{ define }}` blocks" rather than "the named templates").
- Make sure a caller who has never read the body understands the first sentence, and stop there for a symbol whose name and signature tell the rest.
- Say after the first sentence what a caller can't guess, such as where the symbol does something other than what its name suggests.
- Write at most one sentence for a private symbol, and at most three for a public one, where the last two prevent a caller's mistake (*e.g.* on a default or an error).
- Give each sentence a subject of its own, such as a parameter or a case ("An empty path returns an error."), instead of adding facts with "It also ...".
- Tell the caller what they must do as an order ("Don't close it yourself"), and say what is not an error or not guaranteed.
- Name the simpler choice next to a symbol that is rarely the right one.
- Say how the symbol differs from a sibling symbol (*e.g.* "Unlike Load, a missing file returns the default configuration instead of an error").
- Link to other symbols with the language's own link syntax instead of repeating what they do.
- Put a package or module overview where the language expects it, with a short example that runs as written.
- Mark a deprecated symbol the way the language does, and say what to use instead.

## What stays out

- Leave out how the code works inside (algorithm, data structures, call order), and put only a fact that isn't obvious in a comment inside the code.
- Leave out why you chose the design, and give the reason in the change description.
- Leave out a list of what the body contains (*e.g.* the entries of a returned map), since such a list soon becomes false.
- Leave out a step-by-step workflow, and write it in a README or a docs page.
- Leave out, in the text and in the example, the other functions a caller runs before or after the symbol.

A doc comment the language requires may have several sentences, unlike an inline comment.
Each sentence after the first must still tell the caller something the signature doesn't.

## Review

- Reread the doc comments of every symbol a change touches and of the public API of its callers, and fix any sentence the change made false.
