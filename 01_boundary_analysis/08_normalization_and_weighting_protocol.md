# Normalization and Weighting Protocol

## Frozen decision

The baseline uses **intrinsically bounded ratios** rather than candidate-sample min–max normalization. Every M01–M12 formula produces a value in `[0,1]` with an explicit opportunity denominator. This avoids allowing an outlier candidate or a later candidate-set change to alter everyone else's scale.

## Direction normalization

For raw benefit metrics—M01, M06, M09, M10, M11, and M12:

`p_ic = raw_ic`

For raw cost metrics—M02, M03, M04, M05, M07, and M08:

`p_ic = 1 - raw_ic`

Thus every `p_ic` has one direction: higher is more favorable for extractability. No absolute value, sign change, or post-outcome rescaling is permitted.

## Why min–max is not the baseline

Min–max, `(x-min)/(max-min)`, makes a candidate's normalized result depend on the other candidates and is unstable when `max=min`. It can also magnify a small range. Because all frozen base formulas are already ratios, min–max adds no necessary comparability. It may be reported only as an explicitly labelled robustness appendix if preregistered before the values are inspected; it cannot replace W1.

## Size and opportunity controls

| Risk | Frozen control |
|---|---|
| Large candidates have more raw dependencies | M01/M12 divide by operations; M02 by distinct targets; M03 by incident edges; M07 by accessed tables; M08 by incident FKs |
| Large candidates have more possible internal pairs | M06 divides by `C(n,2)` |
| Split/merged variants change the number of neighbors available | M04/M05 use the frozen 13 atomic units and denominator `13 - |A_c|` |
| Long functions repeat one dependency many times | Baseline uses distinct canonical targets/edges; occurrence counts are descriptive only |
| CRUD-heavy contexts have more endpoints | Artifact counts are reported; capability and DDD evidence is not weighted by raw endpoint volume beyond its declared denominator |
| Shared reference data inflates DB coupling | A permitted reference-data list must be frozen before computation; no candidate-specific exception is allowed |

## Zero and missing values

Zero is a measured result, not a synonym for absence of evidence. A zero may be recorded only when:

1. the candidate is eligible for the metric;
2. the opportunity denominator is valid under the metric's zero rule; and
3. extraction/assignment coverage is complete.

Otherwise the value is `NA` with one of: `NO_ELIGIBLE_OPERATION`, `UNASSIGNED_ARTIFACT`, `INCOMPLETE_EDGE_SCAN`, `OWNERSHIP_UNRESOLVED`, `REVIEWER_MAPPING_MISSING`, `RUBRIC_UNASSESSED`, or `DENOMINATOR_UNDEFINED`.

For the primary W1 result, all twelve M01–M12 values are mandatory. Missing metrics are not imputed, assigned zero, or removed with per-candidate weight renormalization. A candidate with missing evidence is `INCOMPLETE_EVIDENCE` and receives no baseline Extractability Score or rank.

## Weight scenarios

Technical evidence is M01–M08 and M12 (nine metrics). Domain evidence is M09–M11 (three metrics); aggregate consistency is criterion 3 inside M11.

| Scenario | Status | Technical group weight | Domain group weight | Within-group rule | Formula/use |
|---|---|---:|---:|---|---|
| W1 Equal Weight | **PRIMARY FROZEN BASELINE** | Emergent 0.75 | Emergent 0.25 | Every M01–M12 receives exactly `1/12` | `M13_W1 = Σ(1/12 × p_i)`; the unequal group totals are a transparent consequence of equal metric weights |
| W2 Technical Evidence Emphasis | Sensitivity only | 0.80 | 0.20 | Equal within each group: technical `0.80/9`, domain `0.20/3` | Tests whether the conclusion depends on stronger technical emphasis than W1's emergent 0.75 technical share |
| W3 DDD/Business Evidence Emphasis | Sensitivity only | 0.40 | 0.60 | Equal within each group: technical `0.40/9`, domain `0.60/3` | Tests whether the conclusion depends on stronger business/DDD emphasis |

W2 intentionally exceeds the emergent 0.75 technical share of W1. The scenario formulas—not the labels alone—are authoritative.

## Sensitivity procedure

1. Complete the strict W1 dataset and record candidate eligibility.
2. Compute W1 without inspecting or changing formulas.
3. Apply W2 and W3 to the same normalized metric matrix; do not re-normalize.
4. Repeat for CAT-ALT-1/CAT-ALT-2 and ORD-ALT-A/ORD-ALT-B using mechanically transformed membership.
5. Report absolute score, order position, and whether a candidate remains in the same top decision set; do not hide rank reversals.
6. Report evidence coverage, metric correlation, legacy contamination, and alternative membership beside sensitivity results.
7. A conclusion is `SENSITIVITY_STABLE` only if it remains in the top decision set in W1, W2, and W3 and under its relevant boundary alternative. Otherwise it is `WEIGHT_OR_BOUNDARY_SENSITIVE`.

No sensitivity result is calculated in Phase 04A.
