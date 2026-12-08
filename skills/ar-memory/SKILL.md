---
name: ar-memory
description: Save or recover engineering context for a project across sessions. Use for an explicit request to remember a project fact, a task handoff, resuming after context loss, or preserving a verified decision that future work depends on.
---

# Keep project context

First determine what the next session needs to decide or do. Check the existing task, spec, glossary, decision record or authorized project memory for a suitable place. Update the record that already owns the information. Link to evidence that remains available to the next reader.

**For a handoff**, preserve the requested outcome, agreed scope, current revision or worktree, completed and pending acceptance cases, checks actually run and the next concrete action. Identify any uncommitted changes the next person must preserve. If the next person is likely to repeat a costly failed approach, include the observation that ruled it out and the conditions under which it was tested. Explain a blocker with the specific evidence or access needed to resolve it. A brief note pointing to the existing spec is usually enough.

**For a durable fact**, record the rule in its domain context, why it affects future decisions, and the contract, code, confirming discussion or commit that supports it. A shared field name across APIs is worth recording if confusing the two leads to incorrect behavior. Distinguish a documented rule from a temporary observation or an unresolved hypothesis. Keep the date or version when the fact can change. Replace a superseded decision in its existing record and preserve a link to the reason it changed.

**For resumption**, start with the saved handoff. To recover a missing decision, search within the project by issue ID, symbol or artifact name. Use titles and dates to find a likely record, then inspect the entries around it in time. A later “revert that” can supersede a plan without mentioning the symbol again. Open the full records needed to resolve the question. Trace a disputed claim about user intent to the user's own message and a claim about execution to the relevant result.

Check current repository state before acting. Revalidate mutable facts such as a deployed version, branch head or open review. If the next action relies on an earlier check, carry forward its command, result and tested revision or working-tree state. Rerun it when evidence is missing or relevant code or configuration has changed. If the record and implementation disagree, report the discrepancy and determine which source governs this change.

Keep project-specific material within the appropriate project and audience. Preserve conclusions and references rather than raw chat transcripts, credentials, personal details or copied production payloads. When the user requests a saved handoff and the project has no convention, create one short note at an appropriate authorized project location and give its path. If the audience, destination or ability to persist is unresolved, provide the handoff in the reply and ask only for the missing choice. Confirm persistence after checking the saved record.
