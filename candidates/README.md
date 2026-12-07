# Plugin candidates

This directory holds experimental plugins proposed from observed workflows. Keep each candidate on a dedicated local branch until its maintainer reviews it.

1. Establish two distinct successful runs with the same purpose and stable steps. Identify changing inputs and the expected output. Use evidence from the current task or authorized records. Keep private hostnames, raw logs, user data and credentials in their originating projects.
2. Locate the maintainer's agent-skills checkout, check its origin and current branch, then inspect existing candidate directories and branches for an equivalent tool. If the destination is unknown, ask for the checkout location. Run its `maintenance/start-candidate.sh <slug>`. This forks the checkout's committed HEAD into a sibling worktree without switching the primary project. If an equivalent candidate exists, inspect it and reuse it where appropriate.
3. In the new worktree implement a runnable plugin under `candidates/<slug>/`. Use the intended host's actual entry point or manifest. Give it a narrow interface and document inputs, output, required tools and permissions. Package only the observed operation. For example, a Kubernetes diagnostic should accept explicit context, namespace and workload and inherit existing client authentication. A recorded sequence containing a deployment is not standing authorization to deploy.
4. Exercise the entry point with sanitized fixtures or a dry run. Test representative success and failure, inspect the diff for sensitive material and commit just the candidate in its branch. Leave it uninstalled and unpublished. Ask the user to review, including the branch, worktree path, command to try, checks run, required access and known limitations. Let the maintainer decide on promotion.

This is an agent-driven workflow. It runs when an agent with the standing instructions and repository access recognizes a repeated task. It does not collect background activity.
