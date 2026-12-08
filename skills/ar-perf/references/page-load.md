# Compare page loads

Choose the metric for the user's question. To measure when the largest visible content element appears, inspect the largest contentful paint (LCP) entry and its element in a browser trace. For a long wait on the document response, inspect the navigation request and time to first byte. For transfer cost, collect transferred bytes under the agreed cache conditions. Record units and mark an unavailable metric as missing. Zero has a different meaning.

Use the project's browser runner or performance tooling. Hold the route, dataset, login state, browser version, viewport, throttling and cache policy constant. Record the revision and the action that starts each navigation. Run cold loads in equivalent fresh contexts, or apply the same warmup to both versions. End collection at the same point so late paint entries have an equal opportunity to appear.

For a quick local comparison, start with five loads per revision and report the individual values or their median and range, with counts of missing samples. Alternate revisions when feasible. For a single load, report the observation and its conditions. When noise could change the decision, collect more comparable runs before drawing a conclusion. Five lab loads cannot establish a production percentile.

Inspect the trace for the operation behind a material difference. If the main image painted later, check when its request started, when the bytes arrived and how long rendering waited afterwards. For recurring comparisons, keep the dated baseline, raw measurements and run conditions in the project's benchmark location. Write the candidate as a separate run so the original result can be reproduced.
