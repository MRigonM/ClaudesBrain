---
date: 2026-12-03
type: pattern
tags: [pattern, workflow, superpowers, brainstorming, spec, plan, native, haiku, opus, meta]
ai-first: true
---

## For future Claude
How the owner builds a feature with Claude. There are two modes: **guided** (superpowers brainstorming → spec → plan, with the owner answering and approving, then `/nnative`) and **automated** (`/nnext`: Claude + a second Opus agent take the next step of the project's general spec through spec, a fresh Opus review, plan, a fresh Opus review and `/nnative`). **The steps live in the skills** (`nnative`, `nnext`; masters in `.claude/global-skills/`). This note holds the frame, the why and the **project exceptions** the skills check: keep that last section up to date.

Requires the **superpowers** plugin for Claude Code (brainstorming, writing-plans, systematic-debugging, subagent-driven-development).

---

# How I build a feature

## The session frame (every project)
1. Open Claude **in the project's code folder** and run `/ffind <project>`.
2. Give **one big prompt** describing what this session should do.
3. The work runs in one of the two modes below.
4. `/ssave` at the end.

## Guided mode (superpowers, with the owner answering)
1. "brainstorm" in the prompt → `superpowers:brainstorming`. The owner answers the questions.
2. Claude asks to write the spec → `docs/superpowers/specs/YYYY-MM-DD-<topic>-design.md`, then asks whether it's OK.
3. Yes → `superpowers:writing-plans` → `docs/superpowers/plans/YYYY-MM-DD-<topic>.md`, then asks whether to implement.
4. Implement → usually **`/nnative`**. Subagent-driven (`superpowers:subagent-driven-development`) only when Claude recommends it and the owner agrees, e.g. when tasks depend closely on each other's names and types.
5. The owner hand-checks, then "merge to master and push" (squash; branch kept locally).

Bugs: `superpowers:systematic-debugging`.

## Designing a whole project or module → `/huge-brainstorming`
Before any steps exist, a new project (or a new module of one) is designed **wide first**:
- goals first;
- sources (a reference system, documents, code);
- keep/drop tables area by area, each row with a recommendation and one question;
- one general spec ending in **numbered small build steps**;
- two review rounds by **fresh** Opus agents;
- owner questions in one batch;
- handover to `/nnext`.

Progress is saved in the draft, so it can run over several sessions. A **new module** starts from the project's general spec instead of goals and sources.
- **Why goals first:** architecture decided before the goals are known tends to be reversed once they are.
- **Why steps, not milestones:** small steps can each get their own spec, plan and review; milestones turn into big plans.

## Automated mode → `/nnext`
For a project with a **general spec** (one design of the whole project, broken into steps, usually from an early big brainstorm). Name its path in the project's `state.md` under Standing rules.
- "what do we have next?" → Claude names the step and explains it.
- If the general spec's logic still holds, the owner lets it run: an Opus pair brainstorm → spec (with a **"Calls Claude made"** section) → **fresh** Opus spec review → plan → **fresh** Opus plan review → `/nnative` → report.
- **Why fresh reviewers:** the brainstorm partner already agreed with the spec and tends not to question it; a fresh one catches more.

## Why Native looks the way it does
- **Haiku implements, Opus reviews.** Cheap implementation, and one strong review of the whole branch.
- **One Haiku per task, not per plan.** A Haiku agent given a whole multi-task plan can run out of context partway and still report "all tests pass".
- **Claude checks every hand-back** (git log, files, its own test run, git status) and never relays a subagent's report as fact.
- **Test projects run one after another** when they share a database: parallel runs can time out.
- **Never merge or push without the owner.**

## Project exceptions (the skills check these)
<!-- One line per project that works differently. Examples:
- **[[Projects/Legacy App/Legacy App]]:** the owner implements and checks in by hand; `/nnative` doesn't run and `/nnext` stops after the plan.
- **[[Projects/My App/My App]]:** specs and plans live outside the repo at `<path>`.
-->
