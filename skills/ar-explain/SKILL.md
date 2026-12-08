---
name: ar-explain
description: Explain how a feature, decision or completed change works to an engineer. Use for code walkthroughs, unfamiliar flows, a reader testing their own explanation, confusing identifiers, or a request to reconstruct the task, its rationale and evidence.
---

# Explain a change

Answer the user's actual question first. For a completed task, establish what the user needed, how the system behaved before and what a person can observe now. Read the relevant request, diff against its base and linked decisions as available. An implementation establishes how the system works. Attribute historical intent to the ticket, discussion or commit that records it. Label an inferred reason explicitly.

If the reader asks you to check their understanding, start with their account. If they have already given it, check it directly. Otherwise invite them to explain what the user sees and which decision in the code produces that result, then wait. Confirm what matches the evidence. At the first material mismatch, use a concrete input and point to the branch or assertion that settles it. Let them revise that step before moving on. If the evidence is inconclusive, say what would settle the question.

Choose one representative action and trace it in the order it happens. For a handoff, reuse the acceptance example from planning when available. If the reader wants to understand different outcomes, identify the input, prior state or setting that selects the path and show what changes when it differs. Use actual screen names, handlers, RPC methods, input fields, state transitions and consumers from the project. Give enough detail to follow the flow without opening every file. For an algorithm, walk a small input through the transformation and show which property is preserved. For a UI, trace an action through state to what the person sees, including asynchronous updates if they matter.

Define domain terms where they first affect the explanation. If two APIs both expose `external_id`, identify for each the entity it names, who assigned it, and where the value is consumed. Check the code or schema for a conversion before drawing a relationship. A small field table can be clearer than repeating both flows. Use a short sequence diagram when boundaries or ordering are central to the question.

Compare the old and new outcomes for the same input when explaining a change. Link to the code that determines the result. For a refactor, show what changed inside and which check covers the behavior being preserved. Explain the decision the reader is most likely to face again, including any documented alternative and the constraint that settled the choice. Draw on any finding recorded during implementation to explain which assumption changed, what exposed it, and why that affected the choice. If you see another possible design now, identify it as a present-day alternative. Attribute past attempts only to evidence from the task.

Use the reader's language and ordinary technical prose. Preserve exact identifiers for navigation. When an existing test captures the behavior, use its input and expected result for the worked example and link to it. Use an analogy only if it resolves a real difficulty and still lets the reader predict what the system will do. In a short answer, include only the steps needed to resolve the question. Produce a persistent walkthrough when requested or when an existing handoff calls for it.

If a reader says the explanation lost them, start again at the last step they recognize. Show the values before and after the first unfamiliar operation, introduce its project term there, then reconnect that result to the original question. If you give them a runnable example, check it against the current interface or lift it from a passing test. Label illustrative pseudocode.

For a complex handoff, choose the format around the reader's question. A sequence diagram can show which service sees a value first. When a saved, interactive walkthrough would help compare several paths, make each step point to the source symbol or test for that revision. Include an error path when it changes the reader's diagnosis. For an explicitly requested review of a committed branch diff, an installed review-walkthrough can render the patch. Check the revision shown if the working tree has further edits.

When the reader wants to learn or take over maintenance, finish with one realistic variation on the worked example. Ask them to predict the observable result and pick the first function or test they would inspect if the prediction failed. In chat, let them try before explaining the answer. In a saved walkthrough, put the answer and its supporting evidence behind a reveal. For a direct factual question, answer it and stop.
