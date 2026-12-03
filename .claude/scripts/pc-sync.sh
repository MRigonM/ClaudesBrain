#!/usr/bin/env bash
# Install or update this vault's skills on this PC, and wire ~/.claude/CLAUDE.md to this vault.
# Safe to run any time; /ffind, /ssave and /wworld run it first. Prints nothing when already in sync.
#   UPDATED: ...                 a file on this PC was installed or updated (applies from the next Claude session)
#   GLOBAL-CLAUDE-MD: ...        ~/.claude/CLAUDE.md has an older "## Second Brain" section to replace by hand
set -euo pipefail
VAULT="$(cd "$(dirname "$0")/../.." && pwd)"
CH="$HOME/.claude"
MARKER="second-brain-wiring v1"

sync_file() {
  local src="$1" dst="$2"
  if ! diff -q --strip-trailing-cr "$src" "$dst" >/dev/null 2>&1; then
    mkdir -p "$(dirname "$dst")"
    cp "$src" "$dst"
    echo "UPDATED: ${dst#"$CH"/}"
  fi
}

for dir in "$VAULT/.claude/global-skills/"*/; do
  name="$(basename "$dir")"
  for f in "$dir"*; do sync_file "$f" "$CH/skills/$name/$(basename "$f")"; done
done

if ! grep -q "$MARKER" "$CH/CLAUDE.md" 2>/dev/null; then
  if grep -q "^## Second Brain" "$CH/CLAUDE.md" 2>/dev/null; then
    echo "GLOBAL-CLAUDE-MD: ~/.claude/CLAUDE.md has an older '## Second Brain' section; replace it with the block in README.md § What setup adds to your global CLAUDE.md"
  else
    path="$(cygpath -w "$VAULT" 2>/dev/null || echo "$VAULT")"
    mkdir -p "$CH"
    cat >> "$CH/CLAUDE.md" <<EOF

## Second Brain
<!-- $MARKER: added by the vault's .claude/scripts/pc-sync.sh -->
My second-brain vault is at $path
Read from it when I ask about past decisions, patterns, or context.

I drive it with my own skills: \`/ffind <project>\` at the start of a work session, \`/ssave\` at the end, \`/wworld\` for the big picture, and \`/nnext\` / \`/nnative\` for building. Their master copies live in the vault and its \`.claude/scripts/pc-sync.sh\` installs them, so all my PCs stay the same. Each project's current state is in \`Projects/<Folder>/state.md\`. Don't preload \`index.md\` (a catalog for locating notes). The vault's own \`CLAUDE.md\` holds its note conventions.
EOF
    echo "UPDATED: CLAUDE.md (Second Brain section added, vault at $path)"
  fi
fi
