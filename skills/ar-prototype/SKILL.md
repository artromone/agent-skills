---
name: ar-prototype
description: Build a small disposable experiment to decide a product, interaction or feasibility question before committing to a full implementation.
---

# Prototype a decision

Write down the decision, the competing expectations and the observation that would distinguish them. If a documented answer or an existing example settles it, show that evidence. Otherwise choose the cheapest faithful representation: a clickable flow, an executable state model, a fixture or a short integration spike.

Use an isolated directory or worktree. Exercise the uncertain part for real and substitute fixtures for unrelated dependencies. Label simulated behavior explicitly. For alternative interfaces, use the same content and task so a user can compare the interaction itself. For a feasibility question, record the input, environment and result.

Provide a reproducible way to try the experiment and one task for the person evaluating it. Report what the experiment supports, what remains untested and what decision comes next. Keep production integration separate until requested. Preserve enough of the prototype for the user to inspect it.
