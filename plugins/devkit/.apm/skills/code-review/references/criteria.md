# Review criteria

Apply the criteria on top of the angles of the target.

- Apply every criterion but `reversibility` on every review, after the angles and in the same single read of each changed file.
- Skip each criterion marked code only on a plan or an instruction file.
- Apply once a criterion of the argument that is also in this list.
- Apply as worded a criterion of the argument that isn't in this list, and say so in the last line of the report.
- Keep every angle, the read-only rules and the rule on secrets in force, whatever the argument asks.
- Apply a criterion to the added or modified lines and to unchanged text whose meaning the change altered, and on a path target to all the text.
- Keep only a candidate whose scenario quotes the line and names the wrong outcome, and say what would prove a trigger you're not sure of.
- "Could be simpler" and "I would write it differently" are not wrong outcomes.
- Report one finding per cause, with every place where it occurs, and file it under the angle if an angle and a criterion both match the place.
- Use the name of the criterion as the group of its findings.

## Clarity

- Look for a name, comment, flag, literal or sentence that makes a reader misunderstand the behavior, such as a misleading name, a magic value or an unclear boolean argument.
- Wrong outcome: the reader misunderstands something you can name, and the next edit breaks it.

## Readability

- Look for a structure that hides the flow, such as deep nesting, a function over the linter's limits (80 lines without a linter), a long parameter list or a bullet with several facts.
- Wrong outcome: a reader can't follow a path you name without tracing it.

## Simplification

- Look for complexity the requirement doesn't need, such as an abstraction with a single implementation or an option nothing sets.
- Report an interface with one implementation, an extracted function with a single call that no linter limit asks for, and a check for a state that the types or the callers already rule out.
- Report dead code, such as a branch no input reaches, an unused symbol or a condition that is always true.
- Report added code or text that something existing or a shorter form replaces.
- Wrong outcome: a second place to update, or a branch no input reaches.
- Name the simpler way in the scenario.

## Minimal diff

- Code only.
- Look for lines the change reformats, reorders, renames or moves for no reason.
- Wrong outcome: the real change is hard to see and causes merge conflicts.

## Docs

- Look for a doc comment, README, reference, example, help text or changelog that the change makes false, and quote the outdated line.
- Wrong outcome: a user who follows that text gets a wrong result.

## Consistency

- Look for something the change does differently from the rest of the repository, such as error handling, naming, layout, config, test style or helpers.
- Read sibling files and search the repository to find the existing pattern.
- Put in the conventions group, or in the fit group for a plan, a finding about a pattern that the repository's rules state.
- Name in the scenario two sibling files that follow the existing pattern, for a pattern no rule states.
- Report the same thing done two ways inside the change.
- Leave to [standards.md](standards.md) a change that follows a standard its siblings don't, and a sibling pattern that breaks one, since the standard wins in both cases.
- Wrong outcome: a reader or a tool that counts on the pattern gets a different behavior here.

## Testability

- Code only.
- Look for code that a test can't check without editing it, such as a hidden clock, global state or a hard-wired network call.
- Report under the correctness angle a changed behavior whose break no test would catch.
- Wrong outcome: nobody sees the behavior break, since no test can check it.

## Portability

- Look for anything that fails on one of the runtimes, OSes, shells or tool versions of a repository that targets several.
- Wrong outcome: the change breaks on a supported platform.

## Error handling

- Look for a failure that the code hides, reports under the wrong name, retries without limit or leaves half done.
- Look in a plan for a step whose failure the next steps don't expect.
- Wrong outcome: nobody sees the failure, or it corrupts state.

## Observability

- Code only.
- Look for a failure or state change with no log, metric or error context, in a repository that already logs similar events.
- Wrong outcome: nobody can find the cause of an incident.

## Standards

- Code only.
- Look for the places where the change breaks the standards of its technology, and check unchanged text only as far as [standards.md](standards.md) says.
- Wrong outcome: the change breaks the rule of the official source, which you quote with its URL.

## Reversibility

- Apply the reversibility criterion only if the argument names it.
- Look for a step, migration or script that has no rollback, or that isn't safe to run twice.
- Wrong outcome: nobody can undo a failed or repeated run.
