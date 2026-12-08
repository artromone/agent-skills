---
name: ar-review
description: Review an implementation, diff or merge request for concrete behavior regressions and missing acceptance scenarios. Use when assessing a change for merge or verifying that an implemented feature delivers its agreed outcome.
---

# Review a change

Read the request or approved spec, the diff against its actual base and any prior discussion. Establish the user-visible outcome. Check whether the implementation covers the whole scope and preserves behavior other callers rely on. For a generated API, follow the source contract to its generated consumer and normal entry point.

If two plausible requirements give different review verdicts, present the distinguishing case as a product question. Use ar-grill when available to resolve it with the decision owner.

## Derive a check from the change

Identify the behavior the change promises and a property an existing user or caller relies on. Find who or what enforces each one today. Follow the changed path through its normal entry point, including any consumer outside the diff. If responsibility moves between components, check that the new owner has the data, authority and timing needed to uphold it.

Find an assumption that makes the new code look correct on the happy path. Construct the smallest realistic case where that assumption is false. State the expected outcome from the contract, run or trace both versions and identify the first consequential difference. For algorithms, examine what is selected, dropped, ordered or combined and how work scales with input. For interfaces, follow the user's actions and resulting state. Use the evidence that fits the particular change.

For example, when a screen or query filters child records, a parent with zero children tests whether the implementation accidentally hides something its owner must still see. The transferable check is to identify **what must survive a transformation** and find an input on which it could silently disappear.

## Choose supporting evidence

Use the following examples when the diff has the corresponding risk. A change can warrant a different check entirely.

- **Product behavior and access.** Exercise the affected journey with the relevant roles or consumers. For a feature flag, compare disabled and unconfigured behavior with the base and check a caller outside the rollout. Verify the end effect: which object changed, who can see it, and what the caller receives. When a sensitive field starts flowing through a component, trace its destinations, including logs, queues and external services. If a helper or middleware enforces access, verify that it runs on the changed path before the read or write, including a background handler when relevant.
- **Legacy data and contracts.** Check existing records, consumers on the previous version, and missing versus explicitly empty values where they have distinct meanings. For a filter over a collection, try one object with both a matching and a nonmatching member. Verify the result at the object level. For an externally supplied status, trace what the consumer does with a value introduced by a newer producer.
- **Asynchronous work.** For retries, partial failures or delayed responses, hold the first operation open, change the relevant state or fail the dependency, then repeat or release it. Inspect the final state of each affected object. Verify that a deduplication marker still permits a retry after failure.
- **Shared work across processes.** When a change promises to perform an operation once, check which workers can receive it and which can see the lock or record used to claim it. If two workers can receive the same job, trace or run both against the same key and count the resulting effects. A retry in one process can pass with a process-local lock or cache.
- **State transitions.** When several record kinds or actions share a handler, work out which rows each affected combination should preserve, update or remove. For example, when deactivation must preserve the account, assert that the row still exists with access disabled. A successful response also occurs on the deletion path. Check which outcome each test actually asserts.
- **Hot paths.** Look for new per-item queries, remote calls, repeated parsing or unbounded reads. A single batch can still grow with page depth or source count. Find the existing benchmark, dashboard or trace. Use the project's local startup or benchmark command when feasible. Compare base and candidate with the same representative input and conditions. Record sample size, concurrency, cache state and the relevant signal, such as fetched rows, query count, p95 latency or an actual query plan. Distinguish an observed slowdown from a predicted one. If a meaningful measurement requires access, ask for the specific read-only dashboard, dataset or approved staging run and explain which decision it will resolve. Live traffic, shared deployments and load generation require appropriate authorization.

Run the narrowest existing check that reaches the changed behavior and the project checks relevant to the risk. When assertions, snapshots or CI checks change, identify the behavior they previously protected. If test names, paths, discovery rules or job filters changed, inspect the collected tests or CI run to confirm the relevant case still executes. For a regression test, check whether the original defect would make it fail. A success status alone can hide a lost side effect. For example, verify that the intended recipient received the event and that its reference was persisted. If a check cannot run, report what was verified, what remains unknown and how to resolve it.

Recheck earlier comments against the current revision. Withdraw disproved findings and combine reports of the same defect. Lead with findings ordered by user impact. For each, include a source location, triggering input or sequence, observed or expected consequence and the smallest actionable correction. Distinguish reproduced defects, code-supported risks, open product questions and missing measurements. If the evidence supports the change, say so and name the checks actually run. Use the reader's language and concrete identifiers from the implementation.
