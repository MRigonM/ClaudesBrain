---
date: 2026-12-03
type: reference
tags: [reference, projects, aliases]
ai-first: true
---

## For future Claude
The project name table used by `/ffind` and `/ssave`. It maps what the owner may type to the project folder and to the exact label(s) used in activity-log headings. `/ssave` adds a row when it creates a project. Keep it small: one row per project, no state.

---

| Owner may say | Folder `Projects/<Folder>/` | Activity label(s) |
|---|---|---|

<!-- Example row (delete once you have a real project):
| My App, app, myapp | `My App` | `My App` |
Several labels: `My App\|MyApp-old` (escape the pipe inside the table). -->

- Vault-maintenance sessions are not a project: activity label `Vault`, dev log `YYYY-MM-DD — Vault.md`, no `state.md`.
- Each activity heading's label must match this table exactly (`## [YYYY-MM-DD] <label> — <title>`), or `/ffind` won't see the entry.
