#!/usr/bin/env sh
set -eu
cap="${MAX_LINES:-50}"
base="${PRUNE_BASE:-main}"
count=$(git branch --merged "$base" | grep -v "$base" | head -n "$cap" | wc -l | tr -d ' ')
printf '# HELP git_prunable_branches Merged branches under cap\n'
printf '# TYPE git_prunable_branches gauge\n'
printf 'git_prunable_branches{base="%s"} %s\n' "$base" "$count"