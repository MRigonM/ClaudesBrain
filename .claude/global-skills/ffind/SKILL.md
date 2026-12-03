---
name: ffind
description: The owner's start-of-session command for their second-brain vault. "/ffind <project>" quietly loads that project's context (its state.md, last 20 activity entries, newest dev log) and asks what to do; "/ffind <anything else>" searches the vault. Use when the owner types /ffind or asks to load a project from the vault.
---

# /ffind <name>

The owner runs this at the start of a work session, usually from a project's code folder, not from the vault. The vault's path on this PC is in `~/.claude/CLAUDE.md` § Second Brain; below it is `$VAULT`. Run the commands in bash (Git Bash on Windows).

The argument is the name: $ARGUMENTS

## Steps

1. **Sync (one call):** `git -C "$VAULT" pull --ff-only -q; bash "$VAULT/.claude/scripts/pc-sync.sh"`
   - If the pull fails (no remote yet, offline, diverged), mention it in one line and carry on with what is on disk.
   - `UPDATED:` lines mean this PC's skills were behind and are now updated. After your reply, add one line: the new version applies from the next session.
   - `GLOBAL-CLAUDE-MD: …`: replace the `## Second Brain` section of `~/.claude/CLAUDE.md` with the block in `$VAULT/README.md`, using this vault's path. Say so in one line.
2. **Resolve the name** with the table in `$VAULT/Projects/projects.md`.
   - If it is ambiguous, ask in one line.
   - If it is not a project, do the **vault search** below and stop.
3. **Read only these:**
   - `$VAULT/Projects/<Folder>/state.md` (whole file; it's short).
   - The last 20 activity entries: `bash "$VAULT/.claude/scripts/project-activity.sh" "<label(s)>"`.
   - The newest dev log: `ls "$VAULT/Dev Logs" | grep -E " — <Folder>\.md$" | sort | tail -1`, then read it.
4. **Read nothing else:** not `index.md`, the overview note, decisions, bugs, findings, archives, `state-history.md` or the vault `CLAUDE.md`.
5. **Reply in one or two lines, with no project summary.** For example: *"My App loaded. Last session 2026-11-09: login page, not merged. What are we doing?"*

## When the owner says "go deeper" / "look deeper into the project activity"
- Open the dev logs linked from those 20 entries, newest first, as far as needed.
- Then `Projects/<Folder>/<Folder>.md` (overview), the live `decisions.md` and `bugs.md`.
- `findings.md`, `*-archive.md` and `state-history.md` only for a specific older design or symptom.
- Older activity: run the script with a bigger count, e.g. `… "My App" 60`.

## While working
- Before proposing a design, grep the project's `decisions.md` / `findings.md` / `bugs.md` for the topic, in case it was already decided, measured or ruled out.
- **When the session builds something:**
  - "what's next" / "do it automated" → the `nnext` skill;
  - "native" / "run it like last time" → the `nnative` skill;
  - designing a whole new project or module → the `huge-brainstorming` skill;
  - brainstorm, spec or plan with the owner answering → superpowers as usual.

  Before any of them, read `$VAULT/Knowledge/how-i-build-a-feature.md` once: the frame and the project exceptions.

## Vault search (the name is not a project)
Grep note titles and contents under `$VAULT` (skip `.obsidian/` and `.claude/`), and try related terms if there are few hits. Return each hit with its folder, note type and a short relevant excerpt, grouped by type when there are many. Then offer to open any of them.

If nothing matches and it sounds like a project, say in one line that it isn't in the vault yet and that `/ssave` at the end of the session will create it (ask what to call the folder if it isn't obvious).
