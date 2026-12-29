# Delegation

- Split a bigger change into pieces that each do one thing, written in the briefs and not in the plan, and build one by one those that touch the same files.
- Keep READMEs, docs pages and the doc pass of step 6 for yourself, and tell each agent to leave them to you.
- Give a piece to `devkit:executor` if the plan shows all its edits, or else to `devkit:implementer`, with the path of `SKILL.md` to read its "Follow these rules" list.
- Give each agent the path of the plan (or its text if it has no file), the piece to build, what the user asked after the plan, what already fails and the changes made before the build.
- Pass the design of step 3, the user's constraints and the checks to run to a devkit agent in place of the plan, for a build that has no plan.
- Run a subagent that reads, looks up, makes exact edits or checks them on the fastest model, and any other on the mid tier, where you can choose and no rule says otherwise.
- Check the proof in a `blocked` or `needs context` report, then resume the agent with your decision or with why it's wrong, and ask the user only what they alone can decide.
- Change something before you resume a stuck agent (the missing context, a corrected piece, or `devkit:implementer` instead of `devkit:executor`).
- Start `devkit:verifier` once after the last piece, only for a build given to agents, with the plan, its pieces, every report, the checks to run and the changes made before the build.
- Resume the agent that built a piece once, with every `devkit:verifier` finding it can fix within the plan, and ask the user about a finding whose fix would change the plan.
- Read the `devkit:verifier` findings and the whole `git diff`, uncut, and check the diff against the rule files, before you report the build done.
