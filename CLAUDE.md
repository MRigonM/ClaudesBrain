# CLAUDE.md — Second Brain vault

> Read this file before doing anything in this vault. It travels with the vault through git, so every PC follows the same rules.

---

## What this vault is

A coding second brain for one developer (**the owner**): each project's current state, session logs, decisions, bugs and reusable knowledge. It is written for **Claude to read and reason over**, not for human review: the owner calls Claude to retrieve, connect and continue work.

It is driven by three skills (masters in `.claude/global-skills/`, installed on each PC by `.claude/scripts/pc-sync.sh`):

1. **`/ffind <project>`** at the start of every work session → loads the project's context quietly and asks what to do.
2. Work on the project in the same session (usually started in the project's code folder, not in this vault).
3. **`/ssave`** at the end → everything is written, committed and pushed.

`/wworld` is occasional, for the big picture. For building, three more skills (they need the **superpowers** plugin):
- **`/huge-brainstorming`**: designs a whole new project or module wide first → a general spec ending in small build steps, reviewed by fresh Opus agents in two rounds; resumable across sessions.
- **`/nnext`**: automated. It takes the next step of a project's general spec through an Opus pair brainstorm → spec → fresh Opus review → plan → fresh Opus review → `/nnative`.
- **`/nnative`**: runs an approved plan with a Haiku agent per task; Claude checks each one; one fresh Opus reviews the branch; nothing is merged without the owner.

Their frame and per-project exceptions: [[Knowledge/how-i-build-a-feature]]. What each skill does is defined in its own `SKILL.md`; this file holds the vault's conventions.

---

## First-time setup (when `CRITICAL_FACTS.md` still has `<fill in>` placeholders)

If the owner opens Claude in this vault and asks to set it up (or the placeholders are still there):
1. Run `bash .claude/scripts/pc-sync.sh` and report what it installed.
2. Ask, in one message: the owner's name, timezone (IANA, e.g. `Europe/Berlin`), role/company (optional), and the git remote URL of their own private copy of this vault (optional).
3. Fill `CRITICAL_FACTS.md`. If a remote was given and `origin` points elsewhere, run `git remote set-url origin <url>` (ask first if `origin` already points to the owner's own repo).
4. Explain the routine in three lines: `/ffind <project>` → work → `/ssave`; new projects are created by `/ssave`; skills load from the **next** session.

---

## PC sync check

`/ffind`, `/ssave` and `/wworld` run `.claude/scripts/pc-sync.sh` themselves. Run it by hand on a new PC, or after editing a skill's master copy:

- **No output** → in sync.
- **`UPDATED: …`** → files were installed or updated on this PC; they apply from the **next** Claude session.
- **`GLOBAL-CLAUDE-MD: …`** → `~/.claude/CLAUDE.md` has an older `## Second Brain` section; replace it with the block in [[README]].

**Changing a skill:** edit `.claude/global-skills/<name>/SKILL.md`, commit and push. Every PC picks it up on its next `/ffind`, `/ssave` or `/wworld`.

---

## AI-first note rules

Every note Claude writes must follow these:

1. **Self-contained context:** each note explains itself; don't rely on backlinks alone.
2. **"For future Claude" preamble:** a 2–3 sentence summary at the top, so Claude can judge relevance in 10 seconds.
3. **Rich frontmatter:** `type`, `date`, `tags`, `ai-first: true`, plus type-specific fields.
4. **Recency markers:** attach dates to external facts ("X was true as of 2026-05").
5. **Sources verbatim:** every external claim has its source URL inline.
6. **Wikilinks:** every project, pattern, tool or concept uses `[[wikilinks]]`.
7. **Confidence levels:** mark claims `stated | high | medium | speculation` where it matters.

---

## Folder map

| Folder / file | Purpose |
|---|---|
| `Projects/projects.md` | The project name table: what the owner may type → folder → exact activity label. |
| `Projects/<Folder>/` | Per project: `state.md` (current state, **replaced** on every save), `<Folder>.md` (overview), `decisions.md`, `bugs.md`, and when needed `findings.md`, `*-archive.md`, `state-history.md`. |
| `Dev Logs/` | One log per session: `YYYY-MM-DD — <Folder>.md` (`b`, `c`… for more that day). |
| `Dev Logs/Activity Archive/` | Activity-log entries older than the last 20, one file per month (`YYYY-MM.md`). |
| `Recent Activity.md` | Rolling activity log: the last 20 sessions, one heading + one line each. |
| `Knowledge/` | Reusable patterns and solutions across projects. |
| `Inbox/` | Raw dumps: errors, snippets, questions. Should be empty at session end. |
| `Templates/` | `Dev Log.md` and `Project/` (the files a new project starts with). |
| `CRITICAL_FACTS.md` | Owner, timezone, vault + sync, one line per project. **Small on purpose; never project state.** |
| `index.md` | Catalog of every note. Update it when a note is added or removed; read it only to locate a note. |
| `Dashboard.md` | Obsidian Dataview dashboard (optional plugin). |
| `.claude/` | Tooling, not notes: `global-skills/`, `scripts/pc-sync.sh`, `scripts/project-activity.sh`. |
| `.obsidian/` | Obsidian app state. Never read or write it as notes. |

---

## Project files

- **`state.md` is the heart of the workflow.**
  - It holds: what the project is, repo, branch + commit, working tree, **Open: start here** (numbered, most urgent first) and **Standing rules**.
  - Keep it under ~40 lines. `/ssave` rewrites it; it never appends.
  - An open item leaves only when it is done, decided against or dropped by the owner (the dev log says which).
- **Append-only logs:**
  - `decisions.md` holds entries that **decide** something; `findings.md` holds entries that **report** something (verifications, audits, review triage); `bugs.md` holds bugs.
  - Always append to the live file, with the date and the WHY. Ambiguity resolves toward `decisions.md`.
- **When a log grows large:** move superseded, abandoned or fixed entries verbatim to `decisions-archive.md` / `bugs-archive.md`. Read archives only when an old design or a familiar symptom is in question.
- **When `state.md` history is worth keeping:** old states can be moved verbatim to `state-history.md`. Never read it by default.

---

## Activity log: append, then trim (part of every save)

1. Append to `Recent Activity.md`: `## [YYYY-MM-DD] <label> — <Title>` + one summary line ending `→ [[Dev Logs/...]]`. The label must match `Projects/projects.md` exactly, or `/ffind` won't see the entry. Detail belongs in the dev log, not here.
2. If the file now has more than **20 entries**, move the oldest verbatim into `Dev Logs/Activity Archive/<YYYY-MM>.md` (create it if needed) until 20 remain.

Vault-maintenance sessions (not a project) use the label `Vault` and the dev log `YYYY-MM-DD — Vault.md`.

---

## Frontmatter

```yaml
---
date: YYYY-MM-DD
type: <note-type>
tags: [<type>, ...]
ai-first: true
---
```

Note types: `project` | `state` | `decision` | `pattern` | `devlog` | `bug` | `reference`

---

## Write consent

Inside `/ssave`, running the command is consent. Otherwise, ask once per session before the first vault write ("OK to edit the vault this session?"); a yes covers the rest of the session. Deleting notes, merging notes and bulk restructuring always need their own explicit confirmation.

## Note rules

- `[[wikilink]]` every related note.
- For decisions: always record WHY, not just what.
- No bloated notes: one idea per note when possible.

## What NOT to save

- Anything personal or secret (passwords, keys, tokens).
- Trivial tasks already solved and forgotten.
- Notes you'll never query again.

## Do not touch

- `Inbox/README.md`: placeholder file.
