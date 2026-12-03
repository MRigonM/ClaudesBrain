---
date: 2026-12-03
type: reference
tags: [reference, critical]
ai-first: true
---

## For future Claude
Always-needed facts: owner, timezone, vault, and one line per project. **Keep this file small.** A project's current state lives in its own `Projects/<Folder>/state.md`, never here. If any `<fill in>` placeholder is left, ask the owner for it once and fill it in.

---

# Critical Facts

## Owner
- **Name:** <fill in>
- **Role / company:** <fill in, or "none">

## Timezone
- **IANA timezone:** <fill in, e.g. Europe/Berlin>

## Vault
- **Purpose:** coding knowledge base only, no personal notes.
- **Location:** each PC's path is in that PC's `~/.claude/CLAUDE.md` § Second Brain (written by `.claude/scripts/pc-sync.sh`).
- **Git remote:** <fill in: the owner's own private repo>. All PCs share the vault through it: `/ffind` and `/wworld` pull first, `/ssave` commits and pushes. Never force-push.

## Projects
One line each; open `Projects/<Folder>/state.md` for the current state. `/ssave` adds a line when it creates a project.
