#!/usr/bin/env bash
# Copy the kit's template into a new project folder and start a git repo there.
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "usage: $0 <new-project-folder>"
  exit 1
fi

target="$1"
kit_dir="$(cd "$(dirname "$0")" && pwd)"

if [ -e "$target" ] && [ -n "$(ls -A "$target" 2>/dev/null)" ]; then
  echo "error: $target already exists and is not empty"
  exit 1
fi

mkdir -p "$target"
cp -R "$kit_dir/template/." "$target/"
cd "$target"
git init -q

echo "Created $(pwd) from the hackathon kit."
echo "Next: open Claude Code here and fill in CLAUDE.md, docs/PRD.md, docs/TEAM_PLAN.md and docs/PRIZES.md, then run /research-plan."
