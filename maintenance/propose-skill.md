# Propose a skill

Use a dedicated local branch to prepare a skill for maintainer review.

1. Establish two distinct successful runs with the same purpose and stable steps. Identify changing inputs and the expected output. Use evidence from the current task or authorized records. Keep private hostnames, raw logs, user data and credentials in their originating projects.
2. Locate the maintainer's agent-skills checkout, check its origin and branch, and inspect `skills/` and existing proposal branches for an equivalent skill. Reuse an existing skill where appropriate. For a new skill, run `maintenance/start-candidate.sh ar-skill-name` from the checkout. This creates a sibling worktree from the checkout's committed HEAD.
3. In the new worktree, write `skills/ar-skill-name/SKILL.md` with the matching name and a description of when to use it. Document the inputs, expected outcome, tools and permissions. For example, a Kubernetes diagnostic should take an explicit context, namespace and workload. Add the skill to the README catalog and configuration example.
4. Try the skill on representative success and failure cases using sanitized fixtures or a dry run. Run `python3 maintenance/check.py`, inspect the diff for sensitive material and commit the proposal on its branch. Give the maintainer the branch, worktree path, example request, checks run, required access and known limitations for review.

This is an agent-driven workflow. It runs when an agent with the standing instructions and repository access recognizes a repeated task. It does not collect background activity.
