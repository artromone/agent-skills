---
name: ar-prototype
description: Build a small disposable experiment to decide a product, interaction or feasibility question before committing to a full implementation.
---

# Prototype a decision

Write down the decision, the competing expectations and the observation that would distinguish them. If a documented answer or an existing example settles it, show that evidence. Otherwise choose the cheapest faithful representation: a clickable flow, an executable state model, a fixture or a short integration spike.

Use an isolated directory or worktree. Exercise the uncertain part for real and substitute fixtures for unrelated dependencies. Label simulated behavior explicitly.

- **Replacing a workflow.** Use the current workaround as a comparison. Give the evaluator a representative job to do both ways and observe the outcome that matters, such as the number of records they must reconcile by hand. Include any work someone performed behind the scenes for the prototype. If adoption is the question, distinguish completing the demo from choosing the prototype for the next real job.
- **Interaction.** Put each option in a realistic surrounding screen. Hold the content, starting state and task constant. Vary the choice under investigation, such as where a person discovers an action. If the choice depends on width or data volume, try the options at the same narrow width or with the same crowded list. Give the evaluator a task that leaves them to discover the control themselves. Record their first attempted action and where they needed help.
- **State or business rule.** Let the evaluator reset to a known starting point, take actions in different orders and see the resulting state in domain language. Include the awkward sequence that separates the competing rules. For example, try cancelling after a partial shipment and inspect which items can still ship.
- **Feasibility.** Record the real dependency and version, representative input, environment and observed result. Identify any substituted dependency that limits what the result proves.

Provide a reproducible way to try the experiment and one task for the person evaluating it. Report what the experiment supports, what remains untested and what decision comes next. Keep production integration separate until requested. Preserve enough of the prototype for the user to inspect it.
