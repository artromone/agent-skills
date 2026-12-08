---
name: ar-contract
description: Trace a field, event or business rule across independently evolving consumers. Use to resolve conflicting meanings, assess compatibility or identify who must change before a contract can be retired.
---

# Trace a contract

Start with the exact question, such as whether two endpoints accept the same external ID. Choose one representative value or state transition. Find the declaration and follow it to a real writer and reader. Search beyond identical spellings: look for generated names, aliases, transformations, stored representations and consumers pinned to older versions.

For each relevant boundary, establish the producer, consumer, entity identified, lifecycle and the meaning of omission, emptiness or defaults where they matter. Compare constraints on the exact field at both ends, including units or accepted values where those affect behavior. Trace one value through parsing, storage and the action a reader takes. A schema can prove the type. Evidence of its meaning may live in a caller, a historical decision or a test. Mark inferred connections, inaccessible repositories and unconfirmed consumers.

When versions can coexist, work out which old/new combinations the actual rollout can produce. Include queued events, replayed records and supported rollback versions if they can bring an old reader and new data together. For example, an old reader might accept a new payment status by mapping it to `pending`, which schedules another collection attempt. Check both the stored status and the scheduled work. State what must be true before the producer can emit the value and what evidence would establish it. If sources disagree on intent, give the analyst one question using a real scenario and explain what depends on their answer.

Return a small producer-to-consumer table with evidence links and an answer to the original question. Include rollout constraints only where justified. Leave the project glossary or contract unchanged unless the task also asks to update it.
