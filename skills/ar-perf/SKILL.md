---
name: ar-perf
description: Benchmark a workload, profile its limiting operation or quantify a change against a baseline or performance budget. Use for latency, throughput, capacity or browser timing comparisons.
---

# Measure a performance change

Identify the decision the measurement will support. Record the entry point, affected workload and any existing performance target. Pick an outcome the caller experiences (latency, dropped frames, throughput), and a diagnostic signal that might explain it (calls, bytes, rows scanned, time on the rendering thread).

For browser page-load comparisons, use the [page measurement procedure](references/page-load.md). For an interaction after the page opens, time the action through its visible result.

1. Find the existing startup recipe, fixtures, profiling tools or dashboard. Get a known baseline and check that both versions produce equivalent results. Read what the harness times. For queued or lazy work, measure through completion and set an observation deadline. Reconcile submissions with completions, failures and outstanding work at that deadline. Record retries so a fast rejection or dropped job cannot look like an improvement. Keep input shape, data volume, concurrency and cache conditions comparable. Record revisions and commands so another engineer can repeat the comparison.
2. Start small and vary the dimension suspected to drive cost. For an aggregated list, compare shallow and deep pages at fixed page size, counting fetched, enriched and returned items. For a UI interaction, measure the same action on the same device profile with small and large inputs. Separate startup or warmup from steady state when both matter.
3. Repeat enough runs to see normal variation. When load drifts, alternate baseline and candidate runs. Collect diagnostic profiles separately if profiling changes the timing. Compare distributions only when the sample supports them. If only a fixture is available, report its operation counts and state which production latency question remains open. Ask for the specific metric, dataset or approved staging run needed. Use live telemetry within granted read access; obtain authorization for shared load or deployments.
4. Report the workload, revisions, command, run count and spread on each side. If the measured difference is small relative to run-to-run variation, leave the direction open. A single measured revision can establish an absolute result or support a budget check. A claim about improvement needs a comparable baseline. For a faster component, report its share of end-to-end time and check that the overall gain fits the work saved. Distinguish the measured change from its possible cause. When several optimizations shipped together, attribute their combined result to the revision until a separate run or profile isolates one.
