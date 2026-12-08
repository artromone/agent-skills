---
name: ar-plan
description: Plan a feature, redesign or migration when the requested behavior, affected callers or delivery steps still need investigation. Use for a design, acceptance criteria or a breakdown into implementable slices.
---

# Plan a change

Start with the outcome the user asked for and who needs it. Investigate in the host's planning mode when available, or investigate read-only and present the plan in the conversation. Follow the user's language. If they ask to understand the problem first, walk through today's behavior and stop at the first discrepancy. If they want to reason it through themselves, use their hypothesis if they gave one. Check its prediction against a caller, trace or test, show the first observation that settles it, and give them the next turn. If they have no hypothesis yet, invite a prediction.

## Ground the design in one real case

Read the request, relevant decisions and project guidance. Take an example from the ticket, a fixture or a caller. Follow it through the entry point people actually use to the code that determines the result. Name what the user sees today, what should change and one property an existing caller relies on. Cite what establishes each consequential claim and mark any boundary you could not verify. Check the requested scope separately from the example. A reference image can set the style for an entire app while showing only one screen.

Find the closest working behavior. Before proposing a flag, field or dependency, see whether the owner of the existing rule can already express the requested case. Check the installed version for library-specific claims. If independent investigations would change the design and delegation is available, give each a specific question and reconcile the evidence.

Vary one condition that might make the obvious solution wrong. Suppose a missing client should display as “Unknown”. Trace an export for that same record. If an importer recognizes the empty field, replacing it in storage would change the importer's behavior too. Establish which outcome the evidence supports. When a business choice remains, give the decision owner the distinguishing case and what each answer would change. Use ar-grill if available for a longer interview.

## Turn the example into a check

Describe the smallest change that satisfies the examples. Identify the first slice someone can try, its public entry point and the observable result. A retry after a lost response may require counting the resulting effects. For an algorithm change, check the worked result and how the work grows with the input. On a paginated aggregate, count items fetched and enriched across sources before the final slice. One batched call can hide work that grows with page depth. Compare base and candidate on the same shallow and deep pages, data volume, concurrency and cache state. Use an existing local check and the project's performance target when available. Identify which production or staging measurement still needs access. Separate the check the team can run today from an outcome it can measure only after release.

If another team owns a dependency, identify what its owner must confirm and which slice QA can exercise in the meantime.

For a staged migration, a revised specification or a breakdown into tickets, use [rollout and delivery checks](references/delivery.md). Apply the section that matches the change.

Return a short plan with the relevant evidence, design decision, acceptance examples and outstanding dependencies. For multi-session work, keep these in the project's existing task or design location when writing is permitted. Preserve the next action and recheck mutable facts on resumption. Honor an approved spec or an instruction to proceed. If the user asked only for planning, hand back the plan. Carry its examples into implementation when authorized. Shared deployments and load runs need authorization for that environment.
