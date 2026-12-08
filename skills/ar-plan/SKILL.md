---
name: ar-plan
description: Plan a feature, redesign, migration or behavior change when scope, existing contracts, performance or acceptance criteria need investigation. Use before implementing such requests even when the user simply says “build it”. Clear local edits with known callers and a direct check can proceed immediately.
---

# Plan a change

Identify the user or consumer and the full outcome they requested. Enter the host's planning mode when available. Otherwise conduct the investigation read-only and present the plan in the conversation. Follow the user's language for questions and explanations.

If the user asks to understand the task first, keep this turn to the current behavior. Use one case to show who encounters the problem, what they expected and where the evidence first diverges. Leave proposed fixes and the implementation plan for when the user asks to discuss them.

If the user wants to work out a solution themselves, let them make the first prediction. For example, after tracing a missing value, ask where they think it was lost and what they would expect to see there. If they already gave a hypothesis, test its prediction against the caller, a trace or a focused test. Show the first observation that supports or contradicts it. If the evidence fits two explanations, identify the observation that would distinguish them. When discussing designs, compare the smallest viable change with another approach only if a real constraint gives the choice consequences.

## Work from behavior to design

1. Establish the boundary of the change. Find the entry points people or programs actually use. A reference image can describe the style of a whole application while showing just one of its screens. Use the navigation and brief to establish scope.
2. Name what should change and one important property that must remain true. Make both observable. Examples include who can still see an object, which item an action affects, what a caller receives, or when work becomes durable. Find evidence for that property in a requirement, caller, test or existing behavior. Flag conflicts for a product decision.
3. Trace where the current system enforces that property and who owns the decision. Follow the relevant state or data across boundaries. Check the architectural reason before adding a layer or forcing a local exception back into a familiar pattern.
4. Challenge the proposed design with the smallest example that distinguishes correct behavior from a plausible mistake. Start with an ordinary successful case, vary one relevant condition and predict the observable result. Choose the condition from the implementation: what could be absent, change identity, arrive later or grow with usage? For a proposed algorithm, check correctness on that example and how its cost scales with the actual input.
5. Turn the example into an acceptance check through the normal entry point. Choose the simplest design that satisfies the examples and preserves the required properties. If success also depends on something only observable after release, such as a reduction in support tickets, identify the later measurement separately from the check the team can run before shipping.

## Establish what happens today

- Read the request, linked decisions and relevant project instructions. In the plan, walk the reader through one example from the ticket, a fixture or a test. Name the actor and their goal, introduce unfamiliar domain terms where they affect the outcome, and follow the relevant value to its consumer. Point to the first place where today's result and the requested result diverge. Mark any part of the path you could not establish.
- Find the closest working example in the codebase. Before proposing a flag, SQL view, dependency or service call, check whether the existing contract already represents the required behavior. Look at actual callers, schema, tests or focused Git history. For a library API, verify the installed version.
- Use available read-only tools to answer specific questions. For example, inspect the issue discussion for intent, the schema for nullability or the consumer for what an identifier denotes. A map can suggest where to look. Cite the file, contract or discussion that establishes a material claim. Mark unavailable evidence explicitly.
- When independent investigations would change the decision and delegation is available, give each agent a question, relevant sources and an expected result. One can trace consumers while another inspects the data contract. Wait for the results and reconcile conflicting evidence before recommending a design.

## Decide with the user

If the remaining uncertainty needs a conversation, use ar-grill when available. Start with the choice that unlocks the rest of the plan.

Translate ambiguity into a concrete input and two observable outcomes. For example, when a client is absent, who sees the existing empty value today, and who should see the proposed label? First establish whether the request concerns display, storage or an external contract. If a business decision remains, give the user a question they can forward to the analyst, the consequence of each answer and your recommendation when supported. If an easier product change would achieve the goal, explain it before enlarging scope.

For nontrivial work, write a short spec covering the user outcome and scope, current behavior with sources, why the existing mechanism suffices or needs extending, and how the worked example will serve as a before-and-after check. If another team owns a dependency, identify the affected consumer, the decision or evidence needed from its owner, and which slice QA can exercise in the meantime. When versions must coexist, trace what each reads and writes during rollout. Identify when it is safe to retire the old path and which data must remain readable after rollback. For multi-session work, keep the spec in the project's existing task or design location when writing is permitted. Preserve decisions, sources, open questions and next action so a new session can resume. Recheck mutable facts when resuming.

## Plan verification in proportion to impact

For a large change to an existing specification, read the current requirement and its scenarios alongside the proposal. When revising a rule, carry forward the cases that still apply. For a removal, recover one input that used to trigger the behavior and specify what that caller should observe now. For a rename, check whether only the vocabulary changes or whether consumers must migrate. Use the project's existing specification format.

Choose checks from the change itself. A snapshot may need a transition from populated to empty. If an action succeeds but its reply is lost, specify what the caller sees on retry and how many effects should exist. A delayed response may need a check after the active object changes. A cross-service change may need an old consumer against the new provider. State what the user or consumer will observe.

For a hot endpoint, trace added work per request and per fetched item. On an aggregated list, compare the first and a deep page. Count records fetched and enriched across sources before the final slice, even when enrichment uses a single batched call. Look for an existing dashboard, Prometheus query, trace, benchmark or local startup recipe. Establish current traffic and latency when accessible. Plan a baseline and candidate run with the same input, data volume, concurrency and cache conditions. Pick a useful signal such as p95 latency or database calls per request. Use a documented target if one exists. If representative data, observability or staging access is missing, identify the exact measurement, environment and permission needed. Propose a local check first when it can answer the question.

Present the spec and ask once about moving to implementation, bundling outstanding product decisions. Honor an already approved spec or explicit instruction to proceed. When approved, switch to implementation mode if supported, carry the acceptance examples forward, and run the checks as part of delivery. Use existing authorization for local work. Obtain approval for a shared deployment or load run unless the user has already authorized that exact action.

When asked to split delivery, give each slice a user-visible result, an acceptance example and its actual blocking dependencies. Check coverage in both directions. Each promised outcome needs a slice or evidence that it already works. Each proposed task needs an outcome or constraint that justifies it. When a task repeats a field limit or default, compare it with the definition of that exact field. A task allowing 500 characters and a schema allowing 255 disagree on a 256-character input. Resolve which behavior is intended before handing the task to an implementer. Identify the first slice someone can try. Draft tickets locally or in the reply unless tracker publication is requested.

When an approved plan changes, trace the amendment through its affected scenarios, decisions and tasks. A completed check still describes the version and inputs it covered. For example, adding archived invoices to a dashboard total calls for a new check with an archived invoice, even if the original dashboard task is marked complete. Reopen the affected slice and preserve evidence for the cases it already passed.
