---
name: huge-brainstorming
description: The owner's wide brainstorm for designing a whole new project, or a new module of an existing one, before any code. Goals first, then sources, then keep/drop tables area by area. It ends with one general spec holding an ordered list of small build steps, reviewed by fresh Opus agents in two rounds, and hands over to /nnext. It saves progress in the draft as it goes, so it can resume in a later session. Use when the owner types /huge-brainstorming, or asks to design a new project or a new module as a whole.
---

# /huge-brainstorming [project name | module <name>]

Designs **a whole project or module**, wide first. (`superpowers:brainstorming` goes deep on one feature, one question at a time.) Its output, the **general spec with its build steps**, is what `/nnext` works through, one small step at a time.

Run it from the project's code folder (or the folder where the new project will live). If the vault's `Knowledge/how-i-build-a-feature.md` (vault path in `~/.claude/CLAUDE.md` § Second Brain) hasn't been read this session, read it first for the project exceptions.

The argument: $ARGUMENTS

**Mode:**
- **New project:** no general spec exists yet.
- **New module:** the project has a general spec (its path is in the vault's `Projects/<Folder>/state.md`, Standing rules).

Decide from the argument and the repo; ask in one line if unclear.

## 0. Resume or start
- **The draft:**
  - new project → `docs/superpowers/specs/YYYY-MM-DD-<project>-general-design.md`;
  - new module → `docs/superpowers/specs/YYYY-MM-DD-<module>-module-design.md`;
  - or the project's own docs location if the Knowledge note says so.
- **Resuming:** if a draft with `Status: draft (huge-brainstorming in progress)` already exists, read it whole. Tell the owner in two lines where it stands, and continue from the first unfinished stage in its Progress section.
- **The Progress section** sits at the top of the draft and holds:
  - the stage checklist (0–6 below);
  - areas done and still open;
  - owner questions waiting for an answer;
  - Claude's calls so far.
- **Save the draft to disk after every answered table and every stage.** If the session might end, say so: `/ssave` then records the project as "huge-brainstorming in progress, stage N, draft at <path>".

## 1. Goals first (new project only)
**Before any architecture question,** ask in **one message**:
- what it is for, and who uses it;
- what "done" looks like for the first version;
- constraints: stack, hosting, budget, deadline, and any document that binds the scope (a bid, a ToR, a client brief);
- non-goals;
- **what the owner wants from building it** (e.g. learning DDD), and later plans (selling it, one install per customer, splitting into services).

Write the answers as §1 Goals. Every later architecture call must name the goal it serves.

Why: if an architecture choice is "settled" before the goals are known, it often has to be reversed once they are (e.g. a cross-module shortcut that blocks a later split into services).

## 2. Sources
- **New project:**
  - ask for reference systems (e.g. an older system in the same domain), documents and any existing code, and read them;
  - record in a **Sources** section what each one contributes, with paths;
  - check domain facts (laws, tax rates, regulations) on the web with the source URL, or mark them as open. Never invent them.
- **New module:** read the project's **general spec**, its architecture and conventions, the live `decisions.md` and the code layout.
  - The goals are the project's. Ask only module-specific goals, in one line, if unclear.
  - The module must fit the existing conventions; any deviation needs the owner's explicit OK.

## 3. Breadth pass: keep/drop tables, area by area
1. **List the areas:**
   - new project → modules and capabilities;
   - new module → its data, rules, screens, permissions, and links to other modules.

   The owner adds, removes or reorders.
2. **Per area, one table:** `# | Item | Recommendation (keep / drop / later, and how) | Deciding question`. The owner can answer a whole area in one message ("1 yes, 3 drop, rest as u think").
3. **"do as u think"** means your recommendation stands. Record it as one of **Claude's calls**.
4. **For every area that holds records,** walk the lifecycle: create, change, undo/cancel, future-dated changes, expiry, end and restart (e.g. rehire), deletion and retention, history/audit. Reviews most often find exactly these missing.
5. **Depth:** the areas built first get decided in detail (data model, rules). Later areas stay at decision level; they get their full spec when `/nnext` reaches them.
6. **Save the draft after each area.**

## 4. Write the general spec
**Status:** `draft (huge-brainstorming in progress)`.

Sections:
1. Progress
2. Purpose and goals
3. Scope / out of scope / not planned
4. Sources
5. Technology
6. Architecture (modules, solution layout, conventions, boundaries)
7. Data model (first areas in detail)
8. Cross-cutting, as they apply: identity and access, audit, files, API, frontend, testing, setup
9. Later areas (decision level)
10. **Decisions** table (`Decision | Choice`)
11. **Calls Claude made**
12. **Open questions**
13. **Build steps**

**Build steps:** numbered **small** steps, in order. Each gives:
- what it delivers;
- what it depends on;
- its size (S/M; split anything bigger).

Step 1 should prove the riskiest foundation (e.g. "the identity store and the main database commit together"). **No milestones and no implementation plan:** the owner builds one step at a time.

**New module:** same structure minus the project-level sections, plus a **Fit with the general spec** section. Add a line to the **general spec's** build steps pointing at the module's steps.

## 5. Review: fresh Opus agents, two rounds
1. **Round 1:** a **fresh** Opus agent (Agent tool, `model: "opus"`), given:
   - the draft;
   - the goals;
   - the sources (paths);
   - for a module, the general spec.

   It reviews **every section** against the goals and returns:
   - gaps (missing lifecycle cases first);
   - contradictions;
   - architecture that doesn't serve a stated goal;
   - steps that are too big or out of order;
   - anything unclear.

   Each finding is Critical / Important / Minor, plus a list of questions only the owner can answer.
2. **Fix the clear findings.** Gather the contested points and the owner questions.
3. **Round 2:** another **fresh** Opus agent on the contested points only, asked for **a firm recommendation per point** (this tends to withdraw weak findings).
4. **Owner questions:** send them to the owner in **one batch**, each with your recommendation. Anything they leave open, you decide and record as a Claude's call.
5. Revise the spec and save it.

## 6. Handover
- Set the status to `ready, awaiting owner approval`. The owner may approve section by section.
- Commit the spec. If the folder isn't a git repo yet, offer `git init` (and say the owner creates the remote).
- **For `/ssave`** (say this in the report, so the save records it):
  - a new project gets its vault entry, and its `state.md` names the general spec path under Standing rules, with build step 1 as Open #1;
  - a new module updates the project's `state.md` the same way.
- **Report:** spec path, decision count, the **Calls Claude made**, open questions, and step 1. Next: the owner approves, then `/nnext`.
- **Do not** write a plan or start implementing.
