---
name: ar-perf
description: Measure the performance cost of a specific change or workload and explain the limiting operation. Use for a requested benchmark, capacity comparison or investigation of a hot endpoint, UI journey or batch job.
---

# Measure a performance change

Identify the decision the measurement will support. Record the entry point, affected workload and any existing performance target. Pick an outcome the caller experiences (latency, dropped frames, throughput), and a diagnostic signal that might explain it (calls, bytes, rows scanned, time on the rendering thread).

1. Find the existing startup recipe, fixtures, profiling tools or dashboard. Get a known baseline and check that both versions produce equivalent results. Keep input shape, data volume, concurrency and cache conditions comparable. Record revisions and commands so another engineer can repeat the comparison.
2. Start small and vary the dimension suspected to drive cost. For an aggregated list, compare shallow and deep pages at fixed page size, counting fetched, enriched and returned items. For a UI interaction, measure the same action on the same device profile with small and large inputs. Separate startup or warmup from steady state when both matter.
3. Repeat enough runs to see normal variation. Compare distributions only when the sample supports them. If only a fixture is available, report its operation counts and state which production latency question remains open. Ask for the specific metric, dataset or approved staging run needed. Use live telemetry within granted read access; obtain authorization for shared load or deployments.
4. Return a compact comparison with workload, baseline, candidate and spread, plus the first operation that explains the difference. State whether the evidence supports the decision, what it leaves unresolved and which single follow-up measurement has the highest value. Recommend an optimization when the measured mechanism supports it.
