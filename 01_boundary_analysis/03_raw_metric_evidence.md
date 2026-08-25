# Raw Metric Evidence Register

**Baseline:** `FEMALEFIT_MONOLITH_BASELINE_VERSION_1.0`  
**Fingerprint:** `2b204918312368c2f1301e64fef75231806013c35633692db992052f7bd9b7ac`  
**Extraction date:** 2026-07-15  
**Scope:** raw evidence only. Values in this document are not normalized, weighted, aggregated, ranked, or interpreted as a candidate-selection result.

## 1. Evidence sources

| Evidence layer | Path | Use in extraction |
|---|---|---|
| Endpoint-operation map | `research_analysis/phase_01_system_understanding/03_endpoint_mapping.csv` | Candidate operation population and endpoint/controller/table access |
| Database map | `research_analysis/phase_01_system_understanding/04_database_schema_mapping.csv` | Table and foreign-key evidence |
| Dependency map | `research_analysis/phase_01_system_understanding/06_module_dependency_mapping.csv` | Cross-check static module and external-system dependencies |
| Candidate inventory | `research_analysis/phase_04_explainable_boundary_analysis/02_candidate_service_inventory.csv` | Candidate ownership, scope, and capability evidence |
| Traceability matrix | `research_analysis/phase_04_explainable_boundary_analysis/03_evidence_traceability_matrix.csv` | Endpoint → controller → model → table → proposed DDD element trace |
| Boundary alternatives | `research_analysis/phase_04_explainable_boundary_analysis/05_boundary_alternative_analysis.md` | C03/C04 and C06/C07 unresolved decomposition evidence |
| Formula catalog | `research_analysis/phase_04_explainable_boundary_analysis/07_metric_formula_catalog.csv` | Frozen numerator, denominator, zero rule, and missing-data rule |
| Backend source | `source code femalefit/female-fit-api/routes/route.go`; `auth/*.go`; `controller/*.go`; `services/*.go`; `middleware/*.go`; `config/*.go` | Current-baseline Go AST function calls and route-handler verification |
| Model source | `source code femalefit/female-fit-api/model/*.go` | Model/table association cross-check |

All source reads were static. The backend, database, Midtrans, and JNE were not started or called.

## 2. Extraction controls

1. Only the seven `PRIMARY_VALIDATED_CANDIDATE` IDs are represented in the primary raw-metric file.
2. Candidate operation membership starts from the Phase 01 endpoint map, is reconciled with the Phase 04A traceability matrix, and excludes Tenant/Seller legacy routes.
3. `auth.UploadFotoProfile` is assigned to C02 (Profile) by responsibility even when its route is nested in an authentication group.
4. Generic bootstrap, routing composition, and reusable configuration helpers do not create candidate coupling. Identity-specific JWT/email dependencies and candidate-specific service calls remain evidence.
5. Function-call edges are distinct directed caller→callee pairs obtained from the frozen Go source. Local transitive closure is used where a handler reaches a candidate or external dependency through local helper functions.
6. A dependency target is collapsed to a canonical owner: candidate ID, `UNASSIGNED:<table>`, or `EXTERNAL:<system>`. This prevents multiple calls to the same owner from inflating M02.
7. C03 uses the broader Catalog representation (`CAT-ALT-1`) in which Size and Stock remain within C03. C04 is retained as a boundary variant, not double-counted.
8. C06/C07 atomic ownership is not inferred from provisional route grouping. Their membership-dependent M01–M08 and M12 values are `NA_ATOMIC_ORDERING_PAYMENT_MEMBERSHIP_UNRESOLVED`.
9. M06 is not approximated using table co-access alone. The frozen definition also permits a shared aggregate invariant, but the operation-to-aggregate/invariant map has not been independently frozen; all M06 rows are therefore `NA`.
10. M09–M11 are reserved for independent human domain validation. M13 is not calculated.

## 3. Static extraction manifest

The operation/table/call counts below are extraction inputs, not scores.

| Candidate | Operations | Distinct accessed tables | Static call evidence | Canonical dependency targets |
|---|---:|---|---|---|
| C01 | 26 | `profile_users`, `tokens`, `users` | 37 internal pairs; 0 outgoing cross-candidate pairs; 1 incoming pair from C10 | C01, C02, `EXTERNAL:SMTP` |
| C02 | 7 | `profile_users`, `users` | No distinct candidate call pair after generic-helper exclusion | C01, C02 |
| C03 | 34 | `craft`, `craft_gambar`, `craft_size`, `craft_ulasan`, `event_products`, `master_kategori_craft`, `master_size`, `profile_users` | 0 internal pairs; 1 outgoing pair to C12; 0 incoming pairs | C02, C03, C09, C12, `EXTERNAL:FIREBASE`, `UNASSIGNED:craft_ulasan` |
| C05 | 4 | `craft`, `craft_gambar`, `craft_size`, `event_products`, `keranjang_craft`, `users` | No distinct candidate call pair after generic-helper exclusion | C01, C03, C05, C09 |
| C06 | 10 provisional operations | Not accepted for atomic calculation | C06/C07 split unresolved | `NA` until membership freeze |
| C07 | 9 provisional operations | Not accepted for atomic calculation | C06/C07 split unresolved | `NA` until membership freeze |
| C08 | 17 | `alamat`, `craft`, `craft_gambar`, `craft_size`, `craft_ulasan`, `jne_destination`, `kabupaten`, `kecamatan`, `kelurahan`, `profile_users`, `provinsi`, `transaksi`, `transaksi_detail` | 12 internal pairs; 0 outgoing cross-candidate pairs; 2 incoming pairs from C07 | C02, C03, C06, C08, C11, `EXTERNAL:JNE`, `UNASSIGNED:craft_ulasan` |

The detailed operation-to-source paths remain traceable through `03_endpoint_mapping.csv` and `03_evidence_traceability_matrix.csv`. Representative implementation paths include:

- Identity/Profile: `source code femalefit/female-fit-api/routes/route.go`, `auth/auth.go`, `auth/auth_user.go`, `auth/profile.go`, `controller/user.go`, `middleware/auth.go`, `config/jwt.go`, and `model/user.go`/`model/profile.go`;
- Catalog/Cart: `routes/route.go`, `controller/craft.go`, `controller/shopy_by_kategori.go`, `controller/keranjang.go`, `services/fcm_token.go`, and `model/craft.go`;
- Ordering/Payment/Shipping: `routes/route.go`, `controller/transaksi.go`, `controller/payment_price.go`, `controller/jne.go`, `services/price_calculator.go`, `services/price_gorm_source.go`, `services/jne_service.go`, and related transaction/address models.

## 4. Extracted raw values

These are copied to machine-readable form in `02_raw_metric_extraction.csv`.

| Candidate | M01 | M02 | M03 | M04 | M05 | M07 | M08 | M12 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| C01 | 21/26 = 0.807692307692 | 2/3 = 0.666666666667 | 1/38 = 0.026315789474 | 1/12 = 0.083333333333 | 0/12 = 0 | 1/3 = 0.333333333333 | 8/9 = 0.888888888889 | 16/26 = 0.615384615385 |
| C02 | 4/7 = 0.571428571429 | 1/2 = 0.5 | 0/0 = 0* | 0/12 = 0 | 0/12 = 0 | 1/2 = 0.5 | 1/1 = 1 | 4/7 = 0.571428571429 |
| C03 | 34/34 = 1 | 5/6 = 0.833333333333 | 1/1 = 1† | 0/12 = 0 | 1/12 = 0.083333333333 | 3/8 = 0.375 | 4/9 = 0.444444444444 | 28/34 = 0.823529411765 |
| C05 | 4/4 = 1 | 3/4 = 0.75 | 0/0 = 0* | 0/12 = 0 | 0/12 = 0 | 5/6 = 0.833333333333 | 3/3 = 1 | 1/4 = 0.25 |
| C08 | 3/17 = 0.176470588235 | 6/7 = 0.857142857143 | 2/14 = 0.142857142857 | 1/12 = 0.083333333333 | 0/12 = 0 | 12/13 = 0.923076923077 | 0/0 = 0‡ | 4/17 = 0.235294117647 |

`*` Frozen zero-denominator rule applied because there is no distinct static call edge. This is not proof of architectural independence.  
`†` The denominator is one edge; `SMALL_EDGE_DENOMINATOR` is recorded to prevent overinterpretation.  
`‡` Frozen zero-denominator rule applied because no incident foreign key was found for the accepted candidate-owned table set. This is not proof of semantic independence.

## 5. Missing and pending values

| Scope | Metric IDs | Recorded state | Reason |
|---|---|---|---|
| C01, C02, C03, C05, C08 | M06 | `NA_OPERATION_TO_AGGREGATE_INVARIANT_MAPPING_INCOMPLETE` | Required operation-pair/aggregate-invariant evidence is not frozen |
| C06, C07 | M01–M08, M12 | `NA_ATOMIC_ORDERING_PAYMENT_MEMBERSHIP_UNRESOLVED` | Phase 04A retains alternative Ordering/Payment decompositions |
| All seven primary candidates | M09–M11 | `PENDING_INDEPENDENT_VALIDATION` | Domain-alignment values require an independent reviewer |
| All seven primary candidates | M13 | `NOT_CALCULATED_COMPOSITE` | Part 1 prohibits normalization, weighting execution, and composite calculation |

## 6. Reliability and reproducibility notes

- Raw values preserve numerator and denominator separately; decimal values are not the sole evidence.
- The extraction is deterministic for the frozen fingerprint and candidate-membership rules stated above.
- Source compilation and runtime behavior are outside this extraction step. A host telemetry/cache warning occurred after the static Go extraction process emitted its complete result; it did not alter files, extracted source data, or metric arithmetic.
- Raw results must be regenerated if the baseline fingerprint, candidate membership, ownership map, or frozen formula catalog changes.
- No conclusion about the most extractable candidate is valid from these raw values alone.

`RAW_TECHNICAL_EXTRACTION_STATUS: EXTRACTED_WITH_PROTOCOL_COMPLIANT_NA`
