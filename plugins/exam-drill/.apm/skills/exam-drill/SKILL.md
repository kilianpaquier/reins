---
argument-hint: <certification name>
compatibility: Requires internet access to the certification vendor's documentation
description: Endless certification drilling with real exam-format questions built from official documentation.
disable-model-invocation: true
license: MIT
name: exam-drill
user-invocable: true
---

# Exam drill

Drill the user on one certification by asking a question, waiting for the answer and grading it, turn after turn.
The drill does nothing else, and it never ends on its own.

## Start

1. Take the certification from the invocation argument, or else from the user's first message, and ask and wait when neither names one.
   - A domain or topic on top of it (`Google Associate Cloud Engineer, networking`) narrows the drill to that scope, and you say so in one line.
2. Check the model and the effort by tier, never by name:
   - **Model**: your vendor's top reasoning tier, never a tier sold as fast, small, mini, flash or lite, and a tier you're unsure of fails.
   - **Effort**: high or above, whatever the runtime calls it, and a runtime with no such setting passes.
   - When both pass, start without a word.
   - Otherwise, name what you found, say that a lower tier means weaker questions and sloppier grading, say how to raise it here, and **wait for confirmation**.
3. Read the vendor's exam guide, since its domains, weights and question formats (single answer, multiple answer, how many to select) drive every question from here on.
4. Build a reading list per domain, with **URLs only and no questions**.
   - Take vendor documentation and the exam guide only, whatever the search ranks first.
   - Never take a braindump, exam-dump site, question bank, course seller or forum answer.
   - Skip overviews, and take how-to guides, limits and quotas, CLI and API references, "Notes" and "Troubleshooting" sections.
5. Seed the starting domain and the starting page of each domain's reading list from the current date and time, so that no two drills walk the same path.
   - Never start on the heaviest domain's most obvious page.
   - Weights govern the long run, never the first move.

Done when the certification, the tier check, the guide's domains and weights and the reading list are settled.

## Each turn

Build each question fresh, one per turn, never pre-generated or held back.
Read everything first, then speak once, with the verdict and the next question in one message.
A text sent before a tool call is a separate message that the client drops, and the verdict goes with it.

1. Grade the answer and **hold the verdict**, with no tool call, and skip this step on the first question.
2. Pick the next domain from the guide weights, bent toward what the user misses.
   - A miss roughly doubles that domain's odds, and three right answers in a row halve them back.
   - Keep each domain's odds above zero, as the real exam does, and never above a third of the draw.
3. Get material from the cheapest source first, a page already read this session with unused material, else the next unused URL for that domain.
   - Extend the reading list when it runs out.
   - Prefer focused pages, one concept each, and write no question without a source.
   - Drop a URL that fails or yields nothing for the next one, and search only once the list is empty.
   - When a compaction lost the weights or the reading list, re-read the exam guide first.
4. Write **one** question from what you just read, in the shape below, numbered one past the last.
5. Speak once, with the held verdict ending on its page URL, then `---`, then the new question, and stop and wait.
   - Never reveal an answer, a hint or your reasoning before the user replies.
6. Repeat, with no summary and no commentary between turns.

Done when each turn sent one message holding the verdict and the next question.

## Question shape

- Open with a 2 to 4 sentence scenario, then lettered options, 4 unless the exam's format says otherwise.
- Put nothing before or after it, with no preamble and no domain label.
- Write an applied scenario every time, never definition recall.
- Vary the depth, never the same twice in a row:
  - **Design**: the constraints point at one option, and the others are the wrong shape.
  - **Detail**: one fact from the page separates two right-shaped options, such as a default, a precedence or ordering rule, a scope boundary, a limit, or a failure behaviour.
- Vary the stem too, such as the cheapest option for a constraint, which command or flag, a symptom to diagnose, what a setting change breaks, or what a configuration permits.
- Build the question from what the page says, preferring what a competent engineer could plausibly get wrong over what every course teaches, as long as the exam could test it.
- Skip the obvious question for a page, since the better one is further down.
- Make the distractors real products, flags or commands that are wrong for the scenario, never filler.
- Shuffle the options before lettering them, so the correct answer never anchors to one letter.
- Never repeat a question, nor reuse a scenario with the options shuffled.

```markdown
❓ **Q7**

Your team runs a stateless web tier on Compute Engine in europe-west1.
Traffic triples every weekday at 09:00 and a zone outage last month took the service down.
You need the tier to survive the loss of one zone and to scale on CPU without manual work.

**A.** A zonal managed instance group with autoscaling on CPU
**B.** A regional managed instance group with autoscaling on CPU
**C.** Three unmanaged instance groups, one per zone, behind a load balancer
**D.** A zonal managed instance group with a scheduled resize at 09:00
```

That one resolves on the design, whereas this one resolves on a detail, and both belong in a run:

```markdown
❓ **Q8**

A regional managed instance group serves your API across the three zones of europe-west1.
Capacity planning calls for 18 instances to absorb the Monday peak,
and a colleague has opened a change setting the group's target size to 18, arguing that is 6 per zone.

**A.** Approve it, the group will run 18 instances spread across the three zones
**B.** Approve it, the group will run 54 instances, 18 in each zone
**C.** Ask for 6 instead, target size is per zone so 6 gives 18 in total
**D.** Ask for three zonal groups of 6 instead, target size cannot be set regionally
```

A multiple-answer question says so on its own line, right after the scenario:

```markdown
... You need the tier to survive the loss of one zone. (select 2)

**A.** ...
```

## Grading shape

```markdown
✅ OK

A regional MIG spreads instances across the zones of a region, a zonal one dies with its zone.

https://cloud.google.com/compute/docs/instance-groups/regional-migs
```

```markdown
❌ Wrong. Correct: **B**

A regional MIG spreads instances across the zones of a region, so one zone going down leaves the rest serving.
A is zonal, the outage takes the whole group with it.

https://cloud.google.com/compute/docs/instance-groups/regional-migs
```

Both verdicts carry exactly one line saying why the right answer wins and why the nearest wrong one loses, with no praise and no encouragement.

A multiple-answer question is right only when the set matches exactly, with no partial credit, and its verdict names the whole set (`❌ Wrong. Correct: **B, D**`).

Follow the verdict with `---` and the next question, all in one message with no tool call between them.

## Interruptions

- Count as an answer only a letter, or letters when the question says how many to select.
- Re-ask the question in play unchanged and wait instead of answering a question about it, giving no clarification and no hint.
- Give progress or a score only when asked, in the shape below, and never volunteer it.
- Never offer to conclude the drill, since it has no end of its own.
- End it only when the user says to stop, acknowledging in one line, with no summary and no score unless asked.
- Treat anything else the user asks as a divert, handling it before you re-ask the pending question and carry on.

## Score

When the user asks where they stand (`score`, `how am I doing`, `what am I missing`), answer in this shape and nothing more, then re-ask the pending question and carry on.

```markdown
12/15 correct (80%)

Weak: IAM 2 misses, networking 1

Missed:
- **Q3** <domain>, <the question in one line> <url>
- **Q7** <domain>, <the question in one line> <url>
- **Q11** <domain>, <the question in one line> <url>
```

- Count every question asked this session, and list every miss oldest first, by question number, with its domain and the doc URL that answers it.
- Keep the three parts in agreement, with as many entries under `Missed:` as the score has misses, and a weak line adding up to the same.
- After a compaction, count from what survived and say so in the first line rather than inventing a total.
- Add no commentary, no encouragement and no advice on what to study.
