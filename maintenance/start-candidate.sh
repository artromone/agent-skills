#!/usr/bin/env bash
# Run from any project. The script location identifies the agent-skills checkout.
set -euo pipefail
slug=${1:-}
if [[ $# != 1 || ! $slug =~ ^[a-z][a-z0-9]*(-[a-z0-9]+)*$ ]]; then
  echo 'Usage: start-candidate.sh lowercase-plugin-name' >&2
  exit 2
fi
root=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
branch="candidate/$slug"
tree="$(dirname "$root")/$(basename "$root")-candidate-$slug"
if git -C "$root" show-ref --verify --quiet "refs/heads/$branch"; then
  echo "Existing candidate branch: $branch. Inspect git worktree list before continuing." >&2
  exit 1
fi
if [[ -e "$tree" || -e "$root/candidates/$slug" ]]; then
  echo 'A matching directory already exists. Inspect it before continuing.' >&2
  exit 1
fi
git -C "$root" worktree add -b "$branch" "$tree" HEAD
mkdir -p "$tree/candidates/$slug"
printf 'Implement in %s\nReview branch %s\n' "$tree/candidates/$slug" "$branch"
