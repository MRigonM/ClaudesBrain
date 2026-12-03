---
name: ssave
description: The owner's end-of-session command for their second-brain vault. "/ssave" writes this session to the vault (dev log, the project's state.md, decisions/findings/bugs, knowledge notes, activity log, index), then commits and pushes it so every PC stays in sync. Use when the owner types /ssave or asks to save the session to the vault.
---

# /ssave

The owner runs this at the end of every work session, usually from a project's code folder. The vault's path on this PC is in `~/.claude/CLAUDE.md` § Second Brain; below it is `$VAULT`. Run the commands in bash (Git Bash on Windows).

- Running it is the owner's consent for its own writes: don't ask again.
- Run it **inline**. Use subagents only if the session produced 6+ substantial items to write.

## Steps

1. **Sync (one call):** `git -C "$VAULT" pull --ff-only -q; bash "$VAULT/.claude/scripts/pc-sync.sh"`. This picks up other PCs' saves before writing. Handle the output as `/ffind` does:
   - on `UPDATED:`, tell the owner in one line the new version applies from the next session;
   - on `GLOBAL-CLAUDE-MD: …`, replace the `## Second Brain` section of `~/.claude/CLAUDE.md` with the block in `$VAULT/README.md`.
2. **Read the conventions** if not already read this session:
   - `$VAULT/CLAUDE.md` (note rules, frontmatter, the decisions/findings/bugs split, the activity-log format);
   - `$VAULT/Projects/projects.md` (the project's folder and **exact activity label**).

   If `$VAULT/CRITICAL_FACTS.md` still has `<fill in>` placeholders, ask the owner for them once, in one message, and fill them in.
3. **Write what the session produced.** Search before creating; extend an existing note rather than duplicate one.
   - **Dev log, always:** `Dev Logs/YYYY-MM-DD — <Folder>.md` (suffix `b`, `c`… for another session that day), from `Templates/Dev Log.md`.
   - **`Projects/<Folder>/state.md`, always for a project session: rewrite it, don't append.** Keep its shape (see `Templates/Project/state.md`):
     - frontmatter `date` and `last-session`;
     - an "as of" date in the title;
     - what / repo / branch + commit / working tree;
     - **Open: start here** (numbered, most urgent first);
     - **Standing rules**.
     - Keep it under ~40 lines. An open item leaves only when it is done, decided against or dropped by the owner; say which in the dev log.
   - **Decisions / findings / bugs:** append to the live `decisions.md` (decides something), `findings.md` (reports something: verifications, audits, triage; create it when first needed) or `bugs.md`, with dates and the WHY.
   - **Knowledge:** a reusable pattern goes in a `Knowledge/` note (new or extended).
   - **Overview note** `<Folder>.md`: only when the project's shape changed (architecture, how to run it).
   - **`CRITICAL_FACTS.md`:** only when an owner/vault fact or a project's one-liner changes. **Never project state.**
4. **Activity log (append, then trim):**
   - Append to `Recent Activity.md`: `## [YYYY-MM-DD] <exact label> — <Title>` + one summary line ending `→ [[Dev Logs/...]]`.
   - If the file now has more than 20 entries, move the oldest entries verbatim into `Dev Logs/Activity Archive/<YYYY-MM of each entry>.md` (create the month file if needed) until 20 remain.
5. **`index.md`:** add a catalog line for each new note and remove deleted ones. No project state in the index.
6. **New project** (the session was about a project not yet in `Projects/projects.md`):
   - copy `Templates/Project/` to `Projects/<Folder>/`, rename `Project.md` to `<Folder>.md`, and fill the placeholders;
   - add a row to `Projects/projects.md` (names the owner may type, folder, activity label), a one-liner to `CRITICAL_FACTS.md`, and the index entries.
7. **Commit and push** (`git -C "$VAULT"`):
   - `add -A`, then commit `Save the <Project> <MM-DD> session: <short summary>` (body: why; end with the attribution line from the session's git instructions, if any).
   - If a remote is configured, `push`. If it is rejected: `pull --rebase`, then push again; on a conflict, stop and report. If there is no remote, say so once (see README § Sync).
   - Never force-push or skip hooks.
8. **Report briefly:** the files written, the commit hash, and whether the push succeeded.
