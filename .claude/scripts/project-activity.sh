#!/usr/bin/env bash
# Print a project's last N activity entries (heading + summary line), oldest first.
# Usage: bash .claude/scripts/project-activity.sh "<label>[|<label>...]" [N]
#   e.g. bash .claude/scripts/project-activity.sh "My App"
#        bash .claude/scripts/project-activity.sh "My App|MyApp-old" 40
# Labels are matched literally against activity headings "## [YYYY-MM-DD] <label> — ...".
# Reads Dev Logs/Activity Archive/*.md (oldest months first) then Recent Activity.md.
set -euo pipefail
cd "$(dirname "$0")/../.."
labels="$1"; count="${2:-20}"
shopt -s nullglob
files=("Dev Logs/Activity Archive/"*.md "Recent Activity.md")
awk -v labels="$labels" '
  BEGIN { n = split(labels, L, "|") }
  function hit(s,   i) {
    if (substr(s, 1, 4) != "## [") return 0
    for (i = 1; i <= n; i++) if (index(s, "] " L[i] " —")) return 1
    return 0
  }
  want && /^## / { want = 0 }
  want && !/^[ \t]*$/ { print "  " $0; want = 0; next }
  hit($0) { print; want = 1 }
' "${files[@]}" |
awk -v keep="$count" '/^## /{c++} {a[NR]=$0; h[NR]=c} END{for(i=1;i<=NR;i++) if (h[i] > c-keep) print a[i]}'
