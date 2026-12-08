---
name: ar-implement
description: Implement an approved change or a well-defined local edit. Use when coding can start, including when resuming an agreed spec. Choose the simplest complete implementation and verify it through real entry points.
---

# Implement a change

Start from the latest request and any agreed spec. Recover the scope, acceptance examples and decisions already made. If the task is a clear local edit, inspect its callers, make the edit and run the direct check. If investigation reveals a materially different product decision, explain the new evidence and ask the narrow question that changes implementation.

When a finding changes the plan, capture it while the evidence is at hand. In the existing task note or a progress update, state what you expected, which caller, test or observation challenged it, and what decision follows. Distinguish an approach you tried from one you only considered. If the finding reopens a business rule or shared contract, show the decision owner the example on which the choices differ, using ar-grill when available. While awaiting that decision, continue independent slices within scope.

## Choose the implementation

Trace one normal input from its entry point to the result. Locate the owner of the business rule, the closest existing implementation and the consumers affected by changing it. Verify a library call against the installed version. For generated code, edit its source and use the project's generator.

Try the existing mechanism on the acceptance examples before introducing a helper, dependency, persistent field or service call. Introduce a new concept when a concrete requirement needs it. Preserve an existing exception when you can identify the user or contract that relies on it. During a refactor, compare public behavior before and after the move, including a rejected input or failed dependency if the code owns validation or recovery. Remove imports and helpers the change makes obsolete. Keep unrelated cleanup out of the patch.

When adding an operation that callers expect from any configured provider, check that the shared interface declares it and that callers use the selected provider. For a refund, pass a test gateway into the public entry point and check which charge and amount it receives. Testing only the default gateway can miss an operation defined solely on that implementation.

## Deliver in working increments

Pick a small end-to-end slice whose outcome can be observed independently. For a state change, that may span the UI action, request, write and subsequent read. Use the existing test or fixture nearest to that path. Derive expected values from the contract, a worked example or a known-good fixture. Check changed snapshot values against that source before accepting them. When fixing a regression, establish a failing example before changing the implementation when feasible. Confirm it reaches the faulty behavior and fails for the expected reason. For a durability promise, exercise the relevant boundary, such as reopening the store after a restart. Implement and verify the slice, then finish the remaining agreed scope. A working first screen or endpoint is an intermediate result when the request covers more.

When the user wants to follow the implementation, report each significant slice while they can still redirect the next one. Use the same input to show the observed result, point to the code that determines it, and explain what the check establishes. Group mechanical edits together. If the user asked to review a slice before the next, stop at that boundary. Otherwise continue the approved work.

When migrating a shared format, exercise the intermediate release with an existing record and a consumer or writer still on the previous version. For a backfill, interrupt and resume a batch on representative test data. Check for skipped or duplicated records and verify that a concurrent edit survives. Before retiring the old format, check which deployed readers, writers and supported rollback versions still need it.

Split work among agents when independent questions or implementation areas have clear ownership and the host permits delegation. Give each worker its scope, contract, allowed files and acceptance example. Coordinate shared interfaces before concurrent edits. Inspect and integrate their results, wait for the required workers, then verify the combined behavior.

## Verify and hand back

Inspect the final diff against the agreed scope. Run the relevant project commands and exercise the changed entry point. Choose evidence that reaches the claimed outcome. For a redesign, follow the journeys on the agreed screens and compare the rendered result with the reference. For a hot path, execute the agreed before/after check and record the workload and result. If local fixtures can verify correctness but leave a material performance question open, give the narrowest next measurement and request the access it requires.

Report the delivered behavior, the evidence for it and any unresolved limitation. Distinguish changes in the working tree, changes deployed to an environment and outcomes observed there. For a change the engineer will need to trace across components or maintain after a significant design choice, use ar-explain when available. If the user wants to explain the result themselves, report verification and give them the first turn. Otherwise start the handoff with the acceptance example, the code that determines its result, and any finding that changed the implementation. For a straightforward local edit, a direct result and check suffice.
