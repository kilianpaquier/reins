# Delegation

- Split a bigger change into pieces that each do one thing, written in the briefs and not in the plan, and build one by one those that touch the same files.
- Give a piece to `devkit:executor` if the plan shows all its edits, or else to `devkit:implementer`, with the path of `SKILL.md` to read its "Follow these rules" list.
- Give each agent the path of the plan (or its text if it has no file), the piece to build, what the user asked after the plan, what already fails and the changes made before the build.
- Pass the design of step 3, the user's constraints and the checks to run to a devkit agent in place of the plan, for a build that has no plan.
- Choose the model of a devkit agent yourself wherever the runtime allows that choice, since the agent may otherwise run on yours.
- Use the fastest model for `devkit:researcher`, `devkit:executor` and `devkit:verifier`, and the mid tier for `devkit:implementer` or to verify what `devkit:implementer` built.
- Check the evidence of a `blocked` or `needs context` report, then resume the agent with your decision or with counter-evidence, and ask the user only for a decision that is theirs alone.
- Change something before you resume a stuck agent (the missing context, a corrected piece, or `devkit:implementer` instead of `devkit:executor`).
- Start `devkit:verifier` once after the last piece, only for a build given to agents, with the plan, its pieces, every report, the checks to run and the changes made before the build.
- Resume the agent that built a piece once, with every `devkit:verifier` finding it can fix within the plan, and ask the user about a finding whose fix would change the plan.
- Read the `devkit:verifier` findings and `git diff --stat` before you report the build done, and reread a file only for a finding you doubt.
