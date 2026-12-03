---
name: nnext
description: The owner's automated build mode for a project that has a general spec. Finds and explains the next step, then, on the owner's go, Claude and a second Opus agent brainstorm it, Claude writes the spec, a fresh Opus reviews it, Claude writes the plan, a fresh Opus reviews that, and /nnative implements it. Reports back without merging. Use when the owner types /nnext, asks "what do we have next?", or says to do the next step automated.
---

# /nnext

The owner's automated mode. Use it only when the project has a **general spec**: one design of the whole project, broken into steps (e.g. a foundation design written in an early brainstorm). Run it from the project's code folder, normally after `/ffind <project>`. If the vault's `Knowledge/how-i-build-a-feature.md` (vault path in `~/.claude/CLAUDE.md` § Second Brain) hasn't been read this session, read it first.

The owner steps in **twice**: to say go after the explanation, and at the end to check and merge. Everything between runs on its own, except the stop conditions below.

## 1. What's next (then wait)
1. **Find the general spec:**
   - the path named in the project's `state.md` (Standing rules);
   - else search `docs/superpowers/specs/` for a foundation / general / overall design;
   - if there are several or none, ask the owner. **No general spec → say so and suggest the guided mode** (`superpowers:brainstorming` with the owner answering).
2. **Find the next step:** use the project's `state.md` "Open: start here", the general spec's step list, the latest specs/plans in `docs/superpowers/`, and `git log`. The next step is the first one in the spec's order that isn't built and isn't blocked.
3. **Tell the owner in 3–5 lines:**
   - what the step is;
   - why it comes now;
   - what it touches (modules, tables, screens);
   - the open questions the general spec leaves.
4. **Wait.**
   - The owner may say go, change the step, or ask to brainstorm it **with them**. That switches to the guided mode: `superpowers:brainstorming` as usual, and this skill ends.
   - If they hand-check, merge or decide anything first, do that and come back to step 3.

## 2. Opus pair brainstorm
1. **Write down the step's design questions**, each with your proposed answer and why. Base them on:
   - the general spec section;
   - the project's `decisions.md` (grep for the topic);
   - `state.md`'s standing rules;
   - the code as it is.
2. **Dispatch a second Opus agent** (Agent tool, `model: "opus"`). Give it the same sources (paths and the relevant excerpts) and your question list, and ask it to challenge each answer: agree, or disagree with a better option and the reason. It must check claims against the code and the general spec, not take them on trust.
3. **Discuss** through SendMessage with the same agent, **up to 3 rounds**, until each question is settled.
4. **Stop and ask the owner** when:
   - you two still disagree on something that matters;
   - an answer would change the general spec's logic;
   - the step turns out to depend on something not built.

   Give the options and a recommendation.

## 3. Spec
1. Write it where `superpowers:brainstorming` would, in the same format: `docs/superpowers/specs/YYYY-MM-DD-<topic>-design.md`, or the project's own docs location if the Knowledge note says so.
2. **Near the top, a "Calls Claude made" section:** every choice made without the owner, one line each, with the option rejected. He reads these first.
3. **At the end, a "Hand check" section:** what the owner should click or try to accept the step.
4. **Review by a fresh Opus agent** (new Agent call, `model: "opus"`, **not** the brainstorm partner). Give it the spec, the general spec and the relevant code; it returns Critical / Important / Minor findings against both and the code. Fix the real ones; note any rejected ones in the spec with one line why.
5. Commit the spec on the feature branch (create `feature/<topic>` from `master`/`main` if not on one).

## 4. Plan
1. Write it with `superpowers:writing-plans` from the approved spec, in its usual location and format. Tasks must be small enough for **one Haiku agent each**.
2. **Review by a fresh Opus agent** (new Agent call, `model: "opus"`). Check:
   - the plan covers the whole spec;
   - the tasks are in a workable order;
   - each task is self-contained (its paths, names and types are all stated);
   - test-first throughout.

   Fix the real findings. Commit the plan.

## 5. Implement
Invoke the `nnative` skill with the plan path. (For a project the Knowledge note marks as implemented by hand: stop here and hand the owner the plan.)

## 6. Report (then stop)
- **The step**, and links to its spec and plan.
- **The "Calls Claude made" list**, for the owner to read first.
- **The reviews:** the spec review, plan review and branch review counts, and what was fixed.
- **Deferred minors.**
- **The hand check**, from the spec's section.
- **Never merge or push.** Wait for the owner ("merge to master and push" → as in `/nnative`).
