---
name: wworld
description: The owner's big-picture command for their second-brain vault. "/wworld" gives a short status across all their projects (owner facts, recent activity, every project's state.md): active threads, what is open, what is stale. Use when the owner types /wworld or asks for an overall status from the vault.
---

# /wworld

Occasional and big-picture. The vault's path on this PC is in `~/.claude/CLAUDE.md` § Second Brain; below it is `$VAULT`. Run the commands in bash (Git Bash on Windows).

## Steps

1. **Sync (one call):** `git -C "$VAULT" pull --ff-only -q; bash "$VAULT/.claude/scripts/pc-sync.sh"`. Handle the output as `/ffind` does:
   - on `UPDATED:`, tell the owner in one line the new version applies from the next session;
   - on `GLOBAL-CLAUDE-MD: …`, replace the `## Second Brain` section of `~/.claude/CLAUDE.md` with the block in `$VAULT/README.md`.
2. **Read only these:**
   - `$VAULT/CRITICAL_FACTS.md` (if it still has `<fill in>` placeholders, ask the owner for them once and fill them in)
   - `$VAULT/Recent Activity.md`
   - every `$VAULT/Projects/*/state.md`

   Not `index.md` or anything else unless asked.
3. **Reply briefly:**
   - **Current priorities:** the active projects, newest first, one line each with the last session's date.
   - **Open threads:** the top "Open: start here" item per active project.
   - **Stale / needs attention:** projects untouched for 3+ weeks, and anything waiting on the owner or on someone else.
   - **Today so far:** activity entries dated today, if any.

   No more than one screen; the owner asks for detail with `/ffind <project>`. If there are no projects yet, say so and explain the routine in two lines (`/ffind <project>` → work → `/ssave`).
