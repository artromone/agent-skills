#!/usr/bin/env bash
# Run from any project. The script location identifies the agent-skills checkout.
set -euo pipefail
slug=${1:-}
if [[ $# != 1 || ! $slug =~ ^ar-[a-z][a-z0-9]*(-[a-z0-9]+)*$ ]]; then
  echo 'Usage: start-candidate.sh ar-skill-name' >&2
  exit 2
fi
root=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
branch="candidate/$slug"
tree="$(dirname "$root")/$(basename "$root")-candidate-$slug"
if git -C "$root" show-ref --verify --quiet "refs/heads/$branch"; then
  echo "Existing candidate branch: $branch. Inspect git worktree list before continuing." >&2
  exit 1
fi
if [[ -e "$tree" || -e "$root/skills/$slug" ]] || git -C "$root" cat-file -e "HEAD:skills/$slug" 2>/dev/null; then
  echo 'A matching directory already exists. Inspect it before continuing.' >&2
  exit 1
fi
git -C "$root" worktree add -b "$branch" "$tree" HEAD
mkdir "$tree/skills/$slug"
printf 'Write %s/SKILL.md\nReview branch %s\n' "$tree/skills/$slug" "$branch"
