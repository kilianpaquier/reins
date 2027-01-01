---
description: |
  Use before writing the pieces of a plan, or before giving a piece of a build to a devkit agent.
license: MIT
name: delegate
user-invocable: false
---

# Delegate

Choose who builds each piece of a change, then stay the one who decides and checks.
Each agent reads the plan and the files again, which costs time and tokens, and an agent is worth that cost only for a long piece.

## 1. Choose

- Split the change into pieces that each do one thing, or take the pieces of the approved plan.
- Build a piece yourself by default (the main session), and always the READMEs, the docs pages and the `devkit:doc` pass.
- Give a piece to an agent only if building the piece takes much longer than explaining the piece (*e.g.* the same edit in many files, a new package with its tests).
- Give pieces that touch the same files to a single agent, and run agents at the same time only for pieces that share no file.
- Choose `devkit:executor` for a piece whose every edit is written in the plan, and `devkit:implementer` for any other piece.
- Add `devkit:verifier` once, after the last piece, only if an agent builds a piece.
- Start the `Technical details` of a plan with agents by an order to run the `devkit:delegate` skill, since a session cleared on approval knows only the plan.

Done when each piece has its builder, and each agent is worth its cost.

## 2. Build

- Give each agent the plan (its path, or its text without a file), the piece to build, what the user asked after the plan, what already fails and the changes made before the build.
- Give each agent the design, the user's constraints and the checks to run, for a build that has no plan.
- Tell each `devkit:implementer` to write the doc comments of its code, and each agent to leave the READMEs and the docs pages to you.
- Check the proof in a `blocked` or `needs context` report, then resume the agent with your decision or with the reason why the agent is wrong, and ask the user only what they alone can decide.
- Change something before you resume a stuck agent (*e.g.* the missing context, a corrected piece, or `devkit:implementer` instead of `devkit:executor`).
- Give `devkit:verifier` the plan, or the design and the user's constraints for a build that has no plan.
- Give `devkit:verifier` the pieces, every report, the checks to run and the changes made before the build.
- Resume each agent only once after the `devkit:verifier` report, with all the findings the agent can fix within the plan, and ask the user about the other findings.
- Read the `devkit:verifier` findings, the whole `git diff`, uncut, and each untracked file, and check the build against the rule files, before you report the build done.

Done when every piece is built, every report has its answer and every `devkit:verifier` finding is fixed or asked about.
