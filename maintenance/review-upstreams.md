# Review upstream changes

Give a repository-aware agent the following request:

> Read maintenance/sources.md and review upstream changes since each recorded commit. Return a decision report. Leave the skills and their recorded baselines untouched until I choose which items to adopt or skip.

For each listed public repository, fetch its current default branch into a temporary directory. Resolve its tip once and use that full SHA throughout the comparison. Example for the Matt Pocock entry, with `BASE` set to the SHA from the table:

```sh
work=$(mktemp -d)
git clone --filter=blob:none --no-checkout https://github.com/mattpocock/skills.git "$work/upstream"
tip=$(git -C "$work/upstream" rev-parse origin/HEAD)
git -C "$work/upstream" diff --stat "$BASE" "$tip"
git -C "$work/upstream" diff --find-renames "$BASE" "$tip" -- skills/
```

Check the whole changed-path summary for newly added, moved or deleted guidance. Read the actual diff for relevant instructions, scripts and tests. Inspect files as text. If the baseline cannot be resolved, report that source as unavailable and continue with the rest. An unchanged tip can be reported in one line.

For each material change, give the upstream compare or commit link, what changed, the local skill and existing overlap, one realistic case where adopting it changes a decision, and a recommendation to adopt, skip or defer. For performance or quality claims, identify the measured workload, baseline, metric and limits if supplied. Label claims without supporting evidence. Compare conflicting suggestions against this collection's stated preferences.

Finish with a short list of decisions for the maintainer. On approval, implement selected ideas in the collection's own words. Update the reviewed commit and manifest version only for sources whose review is complete, including explicit skips. Keep the prior baseline for deferred or inaccessible sources so outstanding items appear next time.
