---
name: ar-qa
description: Conduct acceptance testing of a feature or release across its real entry points. Use when asked whether a feature is ready for its users, including visual acceptance against a supplied reference.
---

# Accept a feature

Recover the agreed scope, users, environment and acceptance examples. Turn each important promise into a journey with preconditions, action and observable end result. Cover the affected roles, the primary success case and the most consequential failure or boundary. Keep track of requirements with no runnable scenario.

Run through the interface the user or consumer uses. For web work, use a browser when available. API calls, a CLI, queue consumer or test client may be more appropriate elsewhere. Check side effects, ownership, persistence and downstream delivery when promised. Scope shared-environment tests to authorized data and actions. Avoid counting a mocked delivery as evidence of real delivery.

For visual acceptance, compare the rendered state to the supplied reference at equivalent dimensions. Repeat important interactions at a representative mobile and desktop size. Report a concrete mismatch and its effect on navigation, readability or the primary action. Distinguish design preferences from agreed requirements.

Report each material scenario as passed, failed or unverified, with environment, evidence and a short reproduction for failures. State a readiness verdict bounded by the missing coverage. In an acceptance-only request, preserve the observed implementation for diagnosis. Apply fixes only when included in scope, then rerun the failing journey.
