# Adapter-effect comparative analysis

This analysis separates the static dependency-metric effect of service extraction
from the effect of the research Notification adapter. It uses the frozen M02, M03,
and M12 definitions and the same denominator counts reported in Phase 07.

| Contrast | M02 | M03 | M12 | Interpretation |
|---|---:|---:|---:|---|
| A monolith direct Notification -> B extracted with direct Notification retained | 0.833333 -> 0.833333 | 1.000000 -> 1.000000 | 0.823529 -> 0.823529 | No change in these three metrics is attributed to moving the service boundary alone. |
| B extracted with direct Notification retained -> C extracted with research no-op adapter | 0.833333 -> 0.750000 | 1.000000 -> 0.000000 | 0.823529 -> 0.852941 | The observed improvement in these three metrics is attributable to containing the Notification/Firebase dependency with the research adapter. |

Configuration B is a static counterfactual reconstructed under the frozen target
and edge rules; it is not a separately deployed or runtime-tested service.
Configuration C's adapter intentionally logs and returns `nil`, so this comparison
does **not** demonstrate production Notification or Firebase delivery. The result
must therefore be reported as a dependency-graph analysis, not as evidence that
the business capability has been fully decoupled.
