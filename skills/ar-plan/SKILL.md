---
name: ar-plan
description: Plan a feature, redesign or migration when the requested behavior, affected callers or delivery steps still need investigation. Use for a design, acceptance criteria or a breakdown into implementable slices.
---

# Plan a change

Start with the outcome the user asked for and who needs it. Investigate in the host's planning mode when available, or read the project and present the plan in the conversation. Follow the user's language. If they ask to understand the problem first, walk through today's behavior and stop at the first discrepancy. If they want to reason it through themselves, let them predict the next observation and check that prediction together.

## Ground the design in one real case

Read the request, relevant decisions and project guidance. Take an example from the ticket, a fixture or a caller. Follow it through the entry point people actually use to the code that determines the result. Name what the user sees today, what should change and one property an existing caller relies on. Cite the source for each consequential assumption. Check the requested scope separately from the example. A reference image can set the style for an entire app while showing only one screen.

Find the closest working behavior. Before proposing a flag, field or dependency, see whether the owner of the existing rule can already express the requested case. Check the installed version for library-specific claims. If independent investigations would change the design and delegation is available, give each a specific question and reconcile the evidence.

Vary one condition that might make the obvious solution wrong. Suppose a missing client should display as “Unknown”. Trace an export for that same record. If an importer recognizes the empty field, replacing it in storage would change the importer's behavior too. Establish which outcome the evidence supports. When a business choice remains, give the decision owner the distinguishing case and what each answer would change. Use ar-grill if available for a longer interview.

## Turn the example into a check

Describe the smallest change that satisfies the examples. Identify the first slice someone can try, its public entry point and the observable result. A retry after a lost response may require counting the resulting effects. A hot list endpoint may need a shallow and deep page at the same page size, counting records fetched before the final slice. For a material performance claim, specify the baseline, candidate and comparable workload. Identify any production signal or staging access still needed. Separate the check the team can run today from an outcome it can measure only after release.

For a staged migration, a revised specification or a breakdown into tickets, use [rollout and delivery checks](references/delivery.md). Apply the section that matches the change.

Return a short plan with the relevant evidence, design decision, acceptance examples and outstanding dependencies. For multi-session work, keep these in the project's existing task or design location when writing is permitted. Preserve the next action and recheck mutable facts on resumption. Honor an approved spec or an instruction to proceed. If the user asked only for planning, hand back the plan. Carry its examples into implementation when authorized. Shared deployments and load runs need authorization for that environment.
