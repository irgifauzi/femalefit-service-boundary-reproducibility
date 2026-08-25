# Phase 10: Editor-Revision Experiments

**Execution date:** 2026-08-25 (Asia/Jakarta)  
**Topology:** monolith `127.0.0.1:8002`; Craft Catalog `127.0.0.1:8001`; Strangler Gateway `127.0.0.1:8000`; local MySQL database; sequential loopback workload.

## Functional coverage and equivalence

The 34 frozen Catalog contracts in the migration API manifest were evaluated
through the monolith and the Strangler gateway. Eleven representative read cases
used existing data. Twenty-three non-destructive negative/error cases used
malformed JSON, empty required input, missing queries, or a nonexistent ID. All
34 migrated requests carried `X-Strangler-Target: catalog-service` and had the
same HTTP status, content type, and response body as the corresponding monolith
request. The results are recorded in `03_route_coverage_equivalence.csv`.

A separate disposable lifecycle test created a uniquely named Craft, uploaded an
image, added a size/stock record, updated and re-read the Craft, then deleted
the fixture and associated test artefacts. The test passed after the final
compatibility change. This workflow covers the positive mutation path but does
not assert that every valid payload variation has been exercised.

During the first coverage run, five read responses revealed a legacy wire-format
mismatch in nested `MasterSize` fields. Catalog was revised to preserve the
monolith's established `IDUserUpdate`, `DateUpdate`, and `Status` JSON keys.
The final 34-route run reports exact response-body equality for every evaluated
case.

## Repeated runtime experiment

Each condition was executed in three independent runs. In every run, each of
three read workloads used three discarded warm-ups and 30 retained sequential
requests. Conditions alternated order by run. The resulting dataset contains
540 retained observations (3 runs x 2 conditions x 3 workloads x 30 requests).
All retained requests returned HTTP 200; migrated requests were routed to
`catalog-service`.

| Workload | Monolith mean run p95 ms ± 95% CI | Migrated mean run p95 ms ± 95% CI |
|---|---:|---:|
| Category list | 2.0680 ± 0.6595 | 2.1741 ± 1.1476 |
| Craft detail ID 67 | 6.5849 ± 1.9891 | 4.9279 ± 1.2825 |
| Craft list | 109.8176 ± 7.4894 | 80.9153 ± 22.5234 |

Run-level p50/p95 means, sample standard deviations, and 95% confidence-interval
half-widths are in `02_repeated_runtime_summary.csv`; every retained request is
in `01_repeated_runtime_raw.csv`. With three runs, confidence intervals are
wide and are descriptive; they are not treated as proof of production capacity
or a pass/fail SLA.

## Adapter-effect comparison

`04_adapter_effect_comparison.csv` and `05_adapter_effect_method.md` distinguish
three configurations: (A) monolith with direct Notification dependency, (B) an
extracted service retaining that direct dependency, and (C) the extracted service
using the internal research no-op Notification adapter. Under the frozen static
definitions, M02/M03/M12 do not change from A to B; the change from B to C is
therefore attributed to containing Notification/Firebase with the adapter.

This is a static dependency-graph comparison. The adapter logs and returns nil,
so it does not establish real Firebase or production Notification delivery.

## Scope limitation

The runtime workload is sequential local loopback only. It supports controlled
local before-after comparison and does not represent concurrent production
traffic, network latency, distributed deployment, autoscaling, or resource
contention.
