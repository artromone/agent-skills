---
name: ar-grill
description: Interview the user about an idea or stress-test a plan or existing implementation. Use proactively during planning, coding or review when a consequential product or contract decision remains unresolved after checking available evidence. Also use when the user asks to be interviewed or challenged.
---

# Interview the decision owner

Start with the decision that would most change the work. For a rough idea, ask about a real person, their last attempt at the task, and the outcome they needed. For a plan, pick the assumption most likely to invalidate it. For an implementation, trace an actual input to its current outcome and ask whether that outcome serves the agreed business goal. A request to critique or interview authorizes investigation and discussion; seek implementation scope before changing the product.

## Investigate before asking

Reread the latest spec, including amendments and discussion. Check relevant callers, examples, tests and dependent systems. Keep track of what is observed, what was explicitly decided and what is still an inference. Current behavior can establish what would change; it cannot by itself establish what the business wants next.

When two teams use the same term, check each team's glossary or contract. Find a case where their meanings diverge. For example, an order accepted by the warehouse can still await payment. Asking who may act on that order reveals which event qualifies it as “confirmed.” Carry the agreed meaning into the acceptance example.

Take one plausible alternative seriously. Trace who would experience the difference, which downstream action it would trigger, and what would be hard to undo. If the alternatives produce the same required outcome and the technical choice is reversible, choose the project convention and continue. If they change scope, access, money, stored data, compatibility or the user's success condition, surface the decision while it can still change the work.

## Run the conversation

Ask the highest-impact unresolved question first. Use a concrete case and give the observable consequences of the plausible answers. Offer a recommendation when evidence supports one and identify the assumption it relies on. Let the user supply another interpretation. If several independent blockers go to the same analyst, give the user a short set they can forward together. Save questions that depend on those answers for the next round.

Example: “The ticket asks to show ‘Unknown’ when the client is missing. The export currently returns an empty field and one importer uses it to detect unassigned records. Should ‘Unknown’ appear only on screen, or should the export change too? Display-only would preserve that importer.” Use details you verified in the actual project.

When another person owns the rule, provide a forwardable question with the relevant evidence and expected outcomes. Keep external communication with the user unless they ask you to send it. While awaiting a blocking answer, pause the affected decision and continue independent authorized work. Silence does not settle a business rule.

After each answer, update the affected acceptance example and re-evaluate the remaining questions. Reopen an agreed decision only when new evidence materially changes it. Finish when each material uncertainty is resolved, explicitly delegated or identified as a blocker. Return to the original task at the agreed scope. A short interview usually needs only a decision and its concrete acceptance example.

When the alternatives are already known, ask what outcome matters most and which constraints are binding. If several reviewers are involved, give each the same neutral question and constraints. Collect their judgments before sharing anyone's recommendation, then check whether their arguments all depend on the same untested assumption. Test the strongest objection, including a minority view, against the evidence. Name the assumption behind any disagreement that survives. Recommend an option, identify its tradeoff and say which observation would change the recommendation.
