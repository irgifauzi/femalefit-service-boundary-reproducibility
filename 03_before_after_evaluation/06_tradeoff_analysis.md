# Trade-off Analysis

## Balanced result

The C03 extraction preserved the critical business behavior and improved several structural properties, but it did not make the system uniformly faster or fully autonomous. The result is a successful route/process extraction with mixed latency and deliberate shared-data limitations.

## Improvement

| Dimension | Before | After | Interpretation |
|---|---:|---:|---|
| Structural Coupling M03 | 1.000000 | 0.000000 | The C03 process imports no remaining-monolith business package; the former Notification call is contained by an internal adapter |
| External Dependency Ratio M02 | 0.833333 | 0.750000 | C12 Notification and external Firebase targets were removed from the extracted runtime dependency set |
| Distinct external targets | 5 | 3 | Profile, Promotion, and Review remain; Notification/Firebase no longer execute from C03 |
| Structural Independence M12 | 0.823529 | 0.852941 | One additional operation (`CreateCraft`) no longer has an external system dependency |
| Public Catalog write authority | 0% through Catalog Service | 100% of 55 observed public writes | Frozen C03 public write paths are owned by the extracted runtime during this workload |
| Deployment independence | NO | YES | Catalog was stopped/restarted without restarting monolith or gateway, then passed health/list probes |

## Regression

- Every critical read had a higher migrated p95 in this run.
- Category p95 changed from 0.7653 ms to 1.1255 ms: +47.07%, failing the frozen relative 20% threshold. The absolute increase was 0.3602 ms and is sensitive to sub-millisecond timer quantization, but the failure is retained rather than averaged away.
- Craft-list p95 increased 3.49% and Craft-detail p95 increased 9.84%; both remained inside the threshold.
- Mutation p95 increased for Create, Upload Image, Create Size, and Detail; Update and Delete improved. No mutation inferiority threshold was frozen, so these results are descriptive.

## Unchanged

- Functional equivalence: 10/10 for both systems.
- Measured success rate: 100% for both systems.
- Unexpected 5xx rate: 0% for both systems during the retained workload.
- M09 Data Ownership Clarity: 5/5 owned tables under the frozen ownership adjudication.
- Physical database independence: NO; both runtimes use `femalefitta`.
- Shared local media and the pre-existing missing-media condition remain.

## New risk

1. The gateway and Catalog process add a network/process hop and another availability boundary.
2. A Catalog outage produces an explicit HTTP 502 until restart or operator-selected rollback.
3. Separate process lifecycle adds monitoring, port/configuration, log-correlation, and deployment coordination requirements.
4. Shared database/media can create an appearance of autonomy while retaining physical coupling.

## Removed or reduced risk

1. Catalog can be restarted/deployed without rebuilding or restarting the monolith.
2. Exact allowlist routing prevents Checkout/Review from being accidentally absorbed by a `/api/craft/*` wildcard.
3. Runtime rollback is explicit and verified.
4. C03 no longer imports monolith Notification business code or invokes Firebase directly in the research transition.

## Main trade-off

Deployment and source-boundary independence improved, while an extra process/network boundary introduced measurable latency and a new failure point. Data ownership improved for public Catalog traffic but remains incomplete system-wide because Ordering and expiry logic still write `craft_size` directly.

`TRADE_OFF_RESULT: STRUCTURAL_GAIN_WITH_MIXED_LATENCY_AND_SHARED_DATA_COUPLING`
