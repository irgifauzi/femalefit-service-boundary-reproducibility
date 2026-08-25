# Reproducibility Guide

## Reproduction scope

This guide reproduces the saved Phase 04 calculations, Phase 05/06 boundary reconciliation, and Phase 03/07 scenario reconciliation without changing source code, database contents, or experiment results. Runtime re-execution is optional and requires the same frozen environment; the saved raw results are sufficient to audit the published calculations.

## Prerequisites

- A CSV-capable tool with IEEE-754 double precision, such as Python 3, R, PowerShell, or a spreadsheet.
- Repository checkout containing `research_analysis/phase_03_monolith_baseline` through `phase_09_final_experiment_package`.
- UTF-8 input handling and `.` as the stored CSV decimal separator.
- Comparison tolerance `1e-9` for saved metric calculations; rank from full stored precision, not rounded display values.

No credential, `.env`, database import, Midtrans call, JNE call, or backend startup is needed for calculation reproduction.

## Step 1 — Validate source coverage

1. Confirm the 13 formula rows M01–M13 in `phase_04_explainable_boundary_analysis/07_metric_formula_catalog.csv`.
2. Confirm seven candidates and 12 raw values per candidate in `phase_04b_part_2/01_complete_metric_matrix.csv`.
3. Reconcile technical M01–M08/M12 to Part 1 raw extraction by `(Candidate ID, Metric ID)`.
4. Reconcile domain M09–M11 to `00_domain_metric_scoring.csv` by the same key.
5. Treat the Part 1 pending M09–M11 and uncalculated M13 rows as preserved pre-amendment state, not as current inputs.

Expected audit result: 84/84 M01–M12 inputs have a traceable raw or rubric source.

## Step 2 — Reproduce normalization

For every candidate `c` and metric `i`:

```text
Benefit metrics M01, M06, M09, M10, M11, M12:
p_i(c) = raw_i(c)

Cost metrics M02, M03, M04, M05, M07, M08:
p_i(c) = 1 - raw_i(c)
```

Check `0 <= p_i <= 1`. Compare the 84 results with `02_normalized_metric_matrix.csv`. M03/M08 use their frozen zero rules when no eligible edge/FK opportunity exists; those measured zeros are not missing values.

Expected result: 84/84 normalized values match; zero mismatches.

## Step 3 — Reproduce T, D, and M13

For each candidate:

```text
T = mean(p01,p02,p03,p04,p05,p06,p07,p08,p12)
D = mean(p09,p10,p11)
W1 = mean(p01...p12)
W2 = 0.80*T + 0.20*D
W3 = 0.40*T + 0.60*D
```

Compare `T`, `D`, and `W1` with `03_extractability_score.csv`. Do not insert the Internship 1 score of approximately 0.67.

Expected result: seven of seven score rows match within `1e-9`.

## Step 4 — Reproduce baseline ranking

1. Sort candidates by full-precision W1 descending.
2. Compare the ordered Candidate IDs with `04_baseline_ranking.csv`.
3. Apply the frozen practical-tie rule: absolute W1 difference `< 0.01`.

Expected order:

```text
C01, C03, C05, C02, C07, C08, C06
```

C01 and C03 form the practical top set. This ranking alone does not automatically select C01.

## Step 5 — Audit sensitivity

Group `05_sensitivity_analysis.csv` by `(Configuration, Candidate ID)`. For every group, verify W1/W2/W3 using the recorded normalized membership. Independently confirm that each `(Configuration, Scenario)` is sorted descending by Score and that Rank is sequential.

Expected result: 63/63 rows are formula-consistent and all scenario ranks match. C03 is rank 2 in W1/W2 and rank 1 in W3 under PRIMARY_ATOMIC; CAT-ALT-2 remains a declared boundary-sensitivity result.

## Step 6 — Reconcile selection and implementation

1. Confirm C03 is `SELECTED_FOR_MIGRATION` in `09_selected_service_boundary.md`.
2. Read 34 rows from `phase_05_migration_design/04_service_api_contract.csv`.
3. Match `(Method, Path)` to Phase 06 route rows where `Migration Status=MIGRATED`.
4. Confirm Checkout and Review overlap routes remain in the monolith.

Expected result: 34/34 contract operations are migrated with no missing contract route.

## Step 7 — Reconcile evaluation scenarios

Join Phase 03 `06_core_craft_smoke_test.csv` to Phase 07 `01_functional_equivalence.csv` on Test ID. Compare `Method + Endpoint` to `Request`.

Expected result: 10/10 scenarios match and all Phase 07 rows have `Equivalent=YES`.

## Step 8 — Recompute runtime summaries

Use Phase 07 raw CSV files. Exclude rows labelled warm-up; retain every other valid row. For each Scenario ID:

- success rate = expected-status successes / measured rows;
- failure rate = failures / measured rows;
- p50 and p95 use the frozen nearest-rank procedure;
- critical-read pass requires migrated p95 `<= 1.20 × monolith p95`.

Expected retained counts: 150 monolith and 150 migrated. Category fails; Craft list and detail pass; aggregate median scenario p95 passes. Do not replace the mixed conclusion with a global non-inferiority claim.

## Step 9 — Reproduce architectural comparison

Reuse the frozen M02, M03, M09, and M12 formulas with Phase 06 dependency evidence. Confirm the recorded results in `05_architectural_metric_comparison.csv`. Deployment and database independence are explicit binary observations, not new composite metrics.

## Security and privacy constraints

- Never add `.env`, access keys, tokens, authentication payloads, screenshots containing keys, or database dumps to the package.
- The local experiment database and dummy login source are prerequisites only; they are not redistributed here.
- Report credential variables/configuration states without values.

## Reproducibility outcome

```text
NORMALIZATION: REPRODUCED_84_OF_84
SCORES: REPRODUCED_7_OF_7
RANKING: REPRODUCED_7_OF_7
SENSITIVITY: VERIFIED_63_OF_63
BOUNDARY: RECONCILED_34_OF_34
SCENARIOS: RECONCILED_10_OF_10
```
