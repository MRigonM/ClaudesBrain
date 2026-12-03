---
name: nnative
description: The owner's way to implement an approved superpowers plan ("Native"). One Haiku agent per plan task, each checked by Claude itself; one fresh Opus review of the whole branch; Claude fixes Critical/Important findings test-first; never merges or pushes. Use when the owner types /nnative, says "run it native", "do native", "run it like last time", or when /nnext reaches implementation.
---

# /nnative [plan path]

Runs an approved implementation plan the way the owner wants: **Haiku implements, Claude checks every hand-back itself, one fresh Opus agent reviews the whole branch**. Run it from the project's code folder. If the vault's `Knowledge/how-i-build-a-feature.md` (vault path in `~/.claude/CLAUDE.md` § Second Brain) hasn't been read this session, read it first for the project exceptions.

The argument, if any, is the plan path: $ARGUMENTS

## 0. Preconditions
1. **Project exceptions:**
   - **A project the Knowledge note marks as implemented by hand:** don't run; offer to walk the owner through the plan task by task instead.
   - Other exceptions are in the Knowledge note.
2. **Plan:** the given path, or else the newest file in `docs/superpowers/plans/` (ask the owner to confirm which). Read it whole, plus the spec it names.
3. **Branch:** if on `master`/`main`, create and switch to `feature/<topic>` (topic from the plan's file name). Otherwise stay on the current branch and say which.
4. **The owner's own edits:** run `git status`. Any uncommitted change that existed before this run is **theirs**: note it, never stage or commit it (`git add` only the task's own files).
5. **Baseline:** run the test suite once, test projects **one after another** (never in parallel), and record the counts and any failures that already exist. Those are not this run's fault and must not be "fixed" silently.

## 1. Per plan task (in order)
1. Dispatch **one Haiku agent per task** (Agent tool, `model: "haiku"`), with only:
   - that task's plan lines, verbatim;
   - the spec sections they cite;
   - the paths of the files involved;
   - these rules, verbatim:
     > Work test-first: write the failing test, see it fail, make it pass. Touch only the files this task names. Commit once when the task is done, with a message that says why. Before committing anything that differs from the plan, write the deviation and its reason at the top of your reply. Do not stage files you didn't change. If you run out of room or get stuck, stop and say exactly where you are. Do not report success you didn't verify.
2. **Check the hand-back yourself.** Never relay it as fact.
   - `git log -1 --stat`: one commit, only the task's files.
   - The files and tests the task lists all exist.
   - Run the task's tests yourself. Check the count and timing are plausible: too few or too fast means tests are missing.
   - `git status`: nothing of the owner's staged, no half-applied edits left.
3. **On a gap:**
   - a small one → fix it yourself, test-first;
   - otherwise → send a new Haiku agent the exact gap;
   - **the same task failing twice → stop and ask the owner.**
4. **Ledger:** keep a running list of every deviation (Haiku's and yours) for the report.

## 2. Whole-branch review
1. Run the full suite again, one test project after another.
2. Dispatch **one fresh Opus agent** (Agent tool, `model: "opus"`) as reviewer:
   - give it the spec path, the plan path, the base commit and the branch;
   - ask it to read the whole diff against both and return findings as **Critical / Important / Minor**, each with file:line and why;
   - tell it not to fix anything.
3. **Verify each Critical/Important finding** before acting (reproduce it, or read the code). Fix the real ones **test-first** yourself, one commit each, and re-run the affected tests, then the full suite.
4. **Minors:** don't fix them unless trivial and safe; list them as deferred.

## 3. Report (then stop)
- **Branch and commits** (`git log --oneline <base>..HEAD`); test counts before → after.
- **Deviations ledger.**
- **Review:** the counts (e.g. 0 / 2 / 5), what was fixed (commits), the deferred minors.
- **The hand check for the owner:** the spec's hand-check section, or else what to click and try.
- **Never merge or push.** Wait for the owner. On "merge to master and push": squash-merge the branch into `master`/`main` with a message that says why, keep the branch locally, push, report the hash.

## Stop and ask the owner instead of pushing on when
- the plan doesn't match the code (missing types, wrong paths, different behaviour);
- a review finding changes the scope or contradicts the spec;
- the baseline suite was already broken in a way that hides this run's results;
- the same task fails twice.
