# Second Brain for Claude Code

A git-synced [Obsidian](https://obsidian.md)-style vault that gives [Claude Code](https://claude.com/claude-code) a memory across your coding sessions. You use three commands:

| Command | When | What it does |
|---|---|---|
| `/ffind <project>` | Start of every work session | Pulls the vault and quietly loads the project's current state, its last 20 sessions and the newest session log. It answers in a line or two ("My App loaded, last session …, what are we doing?") instead of summarizing. |
| `/ssave` | End of every work session | Writes the session to the vault, then commits and pushes it. That covers the session log, the project's current state, decisions, bugs, reusable knowledge and the activity log. |
| `/wworld` | Now and then | A short status across all your projects: what's active, what's open, what's gone stale. |

Say **"go deeper"** after `/ffind` and Claude opens the older session logs, decisions and bugs.

Three more skills are for **building**. They sit on top of the [superpowers](https://github.com/obra/superpowers) plugin's brainstorming and writing-plans skills:

| Command | What it does |
|---|---|
| `/nnative [plan]` | Implements an approved plan: **one Haiku agent per task**, Claude checks every result itself, then **one fresh Opus agent reviews the whole branch** and Claude fixes the serious findings test-first. Never merges or pushes without you. |
| `/huge-brainstorming` | Designs a **whole new project or module** before any code, wide first. Goals come first, then sources (a reference system, documents), then keep/drop tables area by area that you answer one area per message. It ends with a general spec holding numbered **small build steps**, reviewed by fresh Opus agents in two rounds. Progress is saved in the draft, so it can span several sessions. A new module starts from the project's general spec. |
| `/nnext` | The automated mode, for a project with a **general spec** (one design of the whole project, in steps). Claude finds and explains the next step and waits for your go. Then Claude and a second Opus agent brainstorm it, write the spec (listing every call Claude made without you), get a **fresh** Opus review, write the plan, get another fresh review, and run `/nnative`. You check the result at the end. |

The usual guided way still works without them: say "brainstorm …", answer the questions, approve the spec and the plan, then `/nnative`. See `Knowledge/how-i-build-a-feature.md`, and add your project exceptions there.

The vault is written **for Claude to read**, not for you to maintain. You rarely open the notes yourself; you ask Claude.

## Setup (once per PC)

You need [Claude Code](https://claude.com/claude-code), git, and bash (on Windows, **Git Bash**, which comes with Git for Windows). For `/huge-brainstorming`, `/nnext` and `/nnative`, also install the [superpowers](https://github.com/obra/superpowers) plugin. Obsidian is optional; it's just a nice viewer for the notes.

1. **Get your own private copy.** On GitHub, click **Use this template** → create a **private** repository. Or clone this repo and point `origin` at your own private repo. Your vault will hold your project notes, so keep it private.
2. **Clone it** wherever you like, e.g. `~/second-brain`:
   ```bash
   git clone https://github.com/<you>/<your-vault>.git ~/second-brain
   ```
3. **Install the skills** (from the vault folder):
   ```bash
   cd ~/second-brain
   bash .claude/scripts/pc-sync.sh
   ```
   This copies the six skills (`/ffind`, `/ssave`, `/wworld`, `/huge-brainstorming`, `/nnext`, `/nnative`) into `~/.claude/skills/`. It also adds a short `## Second Brain` section to `~/.claude/CLAUDE.md` that tells Claude where your vault is.
4. **Fill in your facts.** Start Claude Code **in the vault folder** and say *"set up my second brain"*. Claude asks your name, timezone, role and repo URL, and fills `CRITICAL_FACTS.md`. (Or edit the `<fill in>` lines yourself.)
5. **Start a new Claude Code session** (skills load at session start) in any project folder, and work.

**Optional:** to stop Claude asking permission for every vault write, add the vault to `~/.claude/settings.json`, using your own path:
```json
{
  "permissions": {
    "allow": ["Edit(~/second-brain/**)", "Write(~/second-brain/**)"],
    "additionalDirectories": ["~/second-brain"]
  }
}
```

**A second PC:** clone the same private repo there and run `bash .claude/scripts/pc-sync.sh`. That's all.

## The routine

```
/ffind my-app          ← start: Claude loads the project, asks what to do
... work with Claude ...
/ssave                 ← end: everything written, committed, pushed
```

- **A new project:** just start working (`/ffind my-app` will say it isn't in the vault yet). At the end, `/ssave` creates `Projects/My App/` from `Templates/Project/` and adds it to `Projects/projects.md`.
- **Nicknames:** `Projects/projects.md` maps what you type to the project, e.g. `app`, `myapp` → `My App`. Add nicknames there.
- **Switching PCs:** run `/ssave` before you leave one PC; the next `/ffind` on the other PC pulls it.

## How it stays small and fast

- **Each project has one short `state.md`** (≤ ~40 lines): what it is, branch/commit, **Open: start here**, **standing rules**. `/ssave` rewrites it every time instead of appending, so it never bloats.
- **History lives elsewhere:** in per-session dev logs, the append-only `decisions.md` / `bugs.md` / `findings.md`, and the activity log. `/ffind` reads only the state, the last 20 activity lines and the newest log (a few thousand tokens), and goes deeper only when you ask.
- **`Recent Activity.md` keeps the last 20 sessions;** older entries move to `Dev Logs/Activity Archive/` automatically.

## Sync

- The vault is a plain git repo. `/ffind` and `/wworld` run `git pull` first; `/ssave` commits and pushes. Nothing ever force-pushes.
- The skills themselves are also synced. Their master copies are in `.claude/global-skills/`, and every `/ffind`, `/ssave` and `/wworld` runs `.claude/scripts/pc-sync.sh`, which re-copies any skill that changed. Edit a skill in the vault, push, and every PC gets it on its next command (from the following session).
- No remote yet? Everything still works locally; `/ssave` commits and tells you it couldn't push.

## What setup adds to your global CLAUDE.md

`pc-sync.sh` appends this to `~/.claude/CLAUDE.md` (with your vault's real path). If you already had a `## Second Brain` section, the script says so instead; replace that section with this:

```markdown
## Second Brain
<!-- second-brain-wiring v1: added by the vault's .claude/scripts/pc-sync.sh -->
My second-brain vault is at <your vault path>
Read from it when I ask about past decisions, patterns, or context.

I drive it with my own skills: `/ffind <project>` at the start of a work session, `/ssave` at the end, `/wworld` for the big picture, and `/nnext` / `/nnative` for building. Their master copies live in the vault and its `.claude/scripts/pc-sync.sh` installs them, so all my PCs stay the same. Each project's current state is in `Projects/<Folder>/state.md`. Don't preload `index.md` (a catalog for locating notes). The vault's own `CLAUDE.md` holds its note conventions.
```

## Layout

```
CLAUDE.md              conventions Claude follows when writing notes
CRITICAL_FACTS.md      you, your timezone, the vault, one line per project
Recent Activity.md     last 20 sessions
index.md               catalog of every note
Projects/projects.md   project names / nicknames → folders
Projects/<Folder>/     state.md · <Folder>.md · decisions.md · bugs.md (+ findings.md …)
Dev Logs/              one log per session (+ Activity Archive/)
Knowledge/             reusable patterns across projects
Inbox/                 raw dumps, emptied each session
Templates/             Dev Log.md, Project/
.claude/global-skills/ ffind · ssave · wworld · huge-brainstorming · nnext · nnative (the masters)
.claude/scripts/       pc-sync.sh · project-activity.sh
```
