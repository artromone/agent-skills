# Rollout and delivery checks

## When versions coexist

List the readers and writers that can be active together. Include jobs already in the queue, older clients and supported rollback versions. For each stage identify which representation a writer updates and which a reader trusts. If another team owns a dependency, name the evidence needed from them and a slice the team can already exercise.

For example, consider renaming a stored field while old workers still write it. Adding the new field and backfilling every row can leave two different values as soon as an old worker edits one. Plan a check that writes through the old worker after the backfill, reads through the new service and verifies the value after rolling back the reader. Choose the write strategy and switchover order that keep the agreed value observable at each supported stage.

Define what permits retirement. Check the deployed versions and the callers that used the old path. An hour with no reads tells little about a monthly job. Establish whether the observation window covered an expected run and whether the instrumentation could see it.

## When a specification changes

Compare the proposed rule with the current scenarios. For a removal, take an input that used to trigger the rule and specify the new result. For a rename, establish whether only the vocabulary changes or consumers must migrate. Use the project's existing specification format.

Revisit completed tasks affected by an amendment. If archived invoices now count toward a dashboard total, add a case containing an archived invoice. Keep the earlier evidence for active invoices and identify the revision it covered.

## When splitting delivery

Give each slice a user-visible outcome, an acceptance example and its actual blocking dependencies. Check coverage both ways. Every promised outcome needs a task or evidence it already works. Each task needs an outcome or constraint that justifies it.

Check constraints repeated across tickets against the owning contract. If a form task accepts 500 characters and storage accepts 255, ask what the caller should observe on a 256-character input. Resolve the discrepancy before handing off that slice. Draft tickets locally or in the reply unless tracker publication was requested.
