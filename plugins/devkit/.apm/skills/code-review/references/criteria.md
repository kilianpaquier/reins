# Review criteria

Criteria cut across the angles of the target.

- All criteria run on every review, after the angles, in the same single read of each changed file, except `reversibility`, which runs only when the argument names it.
- A criterion marked code only is skipped on a plan or an instruction file.
- A criterion named by the argument that matches one below runs once.
- A criterion named by the argument that matches none is applied as worded, and the final line says so.
- Argument criteria never relax an angle, the read-only rules or the redaction rule.
- A criterion covers the added or modified lines, plus unchanged text whose meaning the change altered, and all the text of a path target.
- Drop a candidate unless its scenario quotes the line and names the wrong outcome.
- When its trigger is uncertain, keep it and say what would prove the trigger.
- "Could be simpler" and "I would write it differently" are not wrong outcomes.
- When an angle and a criterion match the same location, report one finding under the angle.
- Report one finding per mechanism, listing every location where it recurs.
- The group of a finding is the name of its criterion.

## Clarity

- Look for a name, comment, flag, literal or sentence that makes a reader misjudge the behavior, such as a misleading name, a magic value or an opaque boolean argument.
- Wrong outcome: the reader misreads the text and the next edit breaks it, so name the misreading.

## Readability

- Look for structure that hides the flow, such as deep nesting, a function that mixes several steps, a long parameter list or a bullet that carries several facts.
- Wrong outcome: a named path can't be followed without tracing it.

## Simplification

- Look for complexity the requirement doesn't need, such as an abstraction with a single implementation or an option nothing sets.
- Report an interface with one implementation, and a function extracted for a single call site.
- Report a defensive check for a state the signature or the callers make impossible.
- Report dead or unreachable code, such as a branch no input reaches, an unused symbol or a condition that is always true.
- Report added code or text that something existing or a shorter form replaces.
- Wrong outcome: a second place to update, or a branch no input reaches.
- Name the simpler way in the scenario.

## Minimal diff

- Code only.
- Look for lines reformatted, reordered, renamed or moved that the change had no reason to touch.
- Wrong outcome: the real change is buried and merges conflict.

## Docs

- Look for a doc comment, README, reference, example, help text or changelog that the change makes false, and quote the stale line.
- Wrong outcome: a user following that text gets a wrong result.

## Consistency

- Look for a change that does something one way where the rest of the repository does the same thing another way, such as error handling, naming, layout, config shape, test style or helper use.
- Find the existing pattern by reading sibling files and by searching the repository.
- A pattern the repository states is a finding of the conventions group, or of the fit group for a plan.
- For an unstated pattern, the scenario cites two sibling files that do it the other way.
- Also report the same thing done two ways inside the change.
- A difference from siblings that follows a standard is not a consistency finding, and neither is a sibling pattern that breaks one.
- The standard wins in both cases, and [standards.md](standards.md) reports the gap.
- Wrong outcome: a reader or a tool that relies on the pattern gets a different behavior here.

## Testability

- Code only.
- Look for code that can't be tested without editing it, such as a hidden clock, global state or a hard-wired network call.
- Changed behavior that no test would catch stays in the correctness angle.
- Wrong outcome: a test can't pin the behavior, so a regression ships green.

## Portability

- Look for an assumption of one runtime, OS, shell or tool version, only where the repository targets several.
- Wrong outcome: it breaks on a supported platform.

## Error handling

- Look for a failure path that is swallowed, mislabeled, retried without bound or left with partial state.
- In a plan, look for a step whose failure the next steps don't expect.
- Wrong outcome: a failure is silent or corrupts state.

## Observability

- Code only.
- Look for a failure or state change with no log, metric or error context, only where the repository already logs similar events.
- Wrong outcome: an incident can't be diagnosed.

## Standards

- Code only.
- Look for the places where the change breaks the standards of its technology, as [standards.md](standards.md) describes.
- It covers unchanged text only as far as that file says.
- Wrong outcome: the rule the official source states is broken, quoted with its URL.

## Reversibility

- Run this one only when the argument names it.
- Look for a step, migration or script with no rollback or an unsafe re-run.
- Wrong outcome: a failed or repeated run can't be undone.
