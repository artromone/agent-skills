---
name: ar-explain
description: Explain how a feature, decision or completed change works to an engineer. Use for code walkthroughs, unfamiliar flows, confusing identifiers, or a request to reconstruct the task, its rationale and evidence.
---

# Explain a change

Answer the user's actual question first. For a completed task, establish what the user needed, how the system behaved before and what a person can observe now. Read the relevant request, diff against its base and linked decisions as available. An implementation establishes how the system works. Attribute historical intent to the ticket, discussion or commit that records it. Label an inferred reason explicitly.

Choose one representative action and trace it in the order it happens. If the reader wants to understand different outcomes, identify the input, prior state or setting that selects the path and show what changes when it differs. Use actual screen names, handlers, RPC methods, input fields, state transitions and consumers from the project. Give enough detail to follow the flow without opening every file. For an algorithm, walk a small input through the transformation and show which property is preserved. For a UI, trace an action through state to what the person sees, including asynchronous updates if they matter.

Define domain terms where they first affect the explanation. If two APIs both expose `external_id`, identify for each the entity it names, who assigned it, and where the value is consumed. Check the code or schema for a conversion before drawing a relationship. A small field table can be clearer than repeating both flows. Use a short sequence diagram when boundaries or ordering are central to the question.

For a design decision, name the concrete alternative that was considered, the requirement or tradeoff that informed the choice, and what evidence supports the explanation. If the motivation is missing from history, say what the code establishes and leave the reason open.

Use the reader's language and ordinary technical prose. Preserve exact identifiers for navigation. When an existing test captures the behavior, use its input and expected result for the worked example and link to it. Use an analogy only if it resolves a real difficulty and still lets the reader predict what the system will do. In a short answer, include only the steps needed to resolve the question. Produce a persistent walkthrough when requested or when an existing handoff calls for it.

If a reader says the explanation lost them, start again at the last step they recognize. Show the values before and after the first unfamiliar operation, introduce its project term there, then reconnect that result to the original question. If you give them a runnable example, check it against the current interface or lift it from a passing test. Label illustrative pseudocode.
