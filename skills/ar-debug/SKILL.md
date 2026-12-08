---
name: ar-debug
description: Diagnose a reported failure, flaky test or unexplained slowdown. Use when the question is what went wrong, how to reproduce it or which change caused the regression.
---

# Diagnose a bug

Write down one observation precise enough to repeat: entry point, input or user action, expected outcome, actual outcome and environment. Preserve the relevant version, role, data shape or timing. Derive the expectation from the user or an actual contract. If a desired behavior is undecided, show the competing outcomes before treating either as a bug.

## Get a signal

Start with the fastest available check that reaches the symptom: an existing failing test, a local request, a browser action, replay of a sanitized event or a before/after timing. Use the project's startup commands. Keep one known-good case alongside the failing case. If reproduction depends on a particular environment, find the relevant existing trace, log or metric and request only the access needed to distinguish the remaining explanations.

If there is no failing test, build the smallest repeatable check at a boundary that still exhibits the failure. Run the same sanitized input on a known-good version and the affected one when available. Choose an assertion that separates their outcomes. A request returning 200 on both can still produce different records. Remove one setup step or input at a time and rerun. Keep the original scenario to verify the eventual fix. If a person must perform a gesture, prepare the capture first and give them one action with a recognizable result.

If a test fails only in the suite, capture the failing order or seed. Run it alone in a fresh process, then narrow the preceding tests while preserving their order. Look for the first one that leaves a fixture, clock, environment variable or process in the wrong state.

For intermittent failures, control the order of operations with a barrier, fake clock or delayed dependency where possible. Wait for the observable state with a bounded timeout. When elapsed time is the behavior under test, advance a controlled clock across the deadline and check the state on each side. Record both object identity and ordering. If the trigger remains intermittent, report failures per number of attempts for the original and changed versions. For a slowdown, compare identical inputs under comparable load and cache conditions. Repeat noisy measurements and compare the difference with the baseline run-to-run variation. Count operations or inspect a profile to determine where the extra time goes.

## Locate the cause

Follow the input through the real path. Identify the last boundary with the expected state and the first boundary with a wrong value, missing effect or unexpected cost. Form a hypothesis that predicts what the next observation will show. Vary one condition, observe, then revise. If a repeatable check passes on a known-good revision and fails on the current one, use it to bisect the intervening history when practical. Verify how the first failing change causes the symptom. If tests disagree with production evidence, inspect differences in data, versions, flags and timing.

Keep the original symptom visible while reducing the example. For instance, a UI may show one user's stale data after switching accounts. Recording the outgoing request, identity on response and identity at render distinguishes a server-side lookup error from a late client response.

## Close the investigation

If asked for diagnosis, deliver the reproducer, supporting observation, likely cause and degree of certainty. If asked to fix it, change the owner of the fault, rerun the original failing case and the known-good case, and check the regression through the normal entry point. If evidence remains insufficient, name the unresolved alternatives and the next observation that would distinguish them. Keep raw production data and credentials out of fixtures and reports.
