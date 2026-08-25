# Quantitative Metrics Protocol Version 1

## Freeze result

The definitions and formulas for M01–M13 are **`FROZEN_FOR_PHASE_04B`**. Phase 04A contains no metric value, Extractability Score, candidate ranking, or selected service. This catalog supersedes the proposed Phase 02 formulas for subsequent computation.

## Unit of analysis

The primary unit is a versioned bounded-context candidate: a frozen set of business capabilities plus assigned endpoints, handlers/functions, model/table operations, aggregate hypotheses, and external dependencies. The same atomic evidence manifest is transformed for each prespecified boundary alternative.

Supporting units are:

- operation `o`: endpoint plus its handler/function;
- implementation artifact: route, function, model, or table operation;
- dependency edge: typed call, table access, FK/logical reference, or external-system dependency;
- table ownership record: `EXCLUSIVE_OWNER`, `SHARED`, `READER`, `LEGACY_CONTAMINATION`, or `UNASSIGNED`;
- capability/DDD rubric item with Evidence ID.

Files and folders are trace containers, not units of domain ownership.

## Frozen notation

For candidate `c`:

- `O_c`: eligible active/static operations assigned to `c`; `n_c = |O_c|`.
- `E_ii`: directed static code-call edges whose source and target are both assigned to `c`.
- `E_io`: directed code-call edges from `c` to another candidate.
- `E_oi`: directed code-call edges from another candidate to `c`.
- `T_all(c)`: distinct static dependency targets reached by `c`, after target canonicalization.
- `T_ext(c)`: members of `T_all(c)` owned by another candidate or an out-of-process system.
- `N_in(c)`, `N_out(c)`: distinct atomic candidate units with inbound/outbound code-call relationships.
- `A_c`: frozen atomic candidate units merged into candidate `c` for a boundary variant.
- `K_ref = 13`: the complete frozen atomic candidate universe C01–C13. The Ca/Ce denominator is `13 - |A_c|`, preserving opportunity adjustment when candidates are merged. Primary ranking eligibility remains separate from this fixed structural opportunity set.
- `T_access(c)`: distinct database tables read/written by `c`.
- `T_cross(c)`: accessed tables exclusively owned by another candidate, shared without exclusive ownership, or unresolved after adjudication.
- `FK_incident(c)`: physical FKs incident to tables assigned to `c`.
- `FK_cross(c)`: incident FKs whose endpoints fall in different candidates under the evaluated variant.
- `p_ic`: benefit-oriented normalized value for metric `i` and candidate `c`.

## Edge taxonomy and counting

| Edge class | Example | Count rule |
|---|---|---|
| Static code call | handler calls service/helper | Count source function → target function once in distinct-edge measures; retain occurrence count separately |
| Persistence read/write | handler/service queries a model/table | Record table and operation type separately; model mention without executed query is not automatically a table access |
| Physical FK | `transaksi_detail.no_transaksi → transaksi.no_transaksi` | Extract from the 26-FK schema inventory; count once per constraint |
| Logical reference | `transaksi_detail.id_referensi` to Craft; `alamat.id_user` | Report separately; never fabricate a physical FK |
| External system | Midtrans, JNE, Firebase/FCM, SMTP | Canonicalize one target per external system; baseline call count is irrelevant to static existence |
| Composition root | route registration/config bootstrap | Exclude composition-only edges from ordinary coupling; report explicit domain-relevant configuration dependencies separately |
| DTO/transport type | JWTClaims, JNE response | Do not treat as persistence edge; include only when the metric explicitly uses interface/contract evidence |
| Legacy edge | active function to seller/tenant-only branch/field | Label `LEGACY_CONTAMINATION`; exclude from primary denominator and disclose separately |

Distinct edges are the baseline for M02–M05 so repeated references in long functions do not dominate. Raw occurrence counts remain audit evidence but do not enter the baseline composite.

## Metric set and direction

| ID | Metric | Evidence group | Raw direction before normalization |
|---|---|---|---|
| M01 | Internal Dependency Coverage | Technical | Higher is favorable, interpreted with M06 |
| M02 | External Dependency Ratio | Technical | Lower is favorable |
| M03 | Structural Coupling Ratio | Technical | Lower is favorable |
| M04 | Normalized Afferent Coupling | Technical | Lower is favorable for extraction |
| M05 | Normalized Efferent Coupling | Technical | Lower is favorable |
| M06 | Internal Cohesion | Technical | Higher is favorable |
| M07 | Database Dependency Ratio | Technical | Lower is favorable |
| M08 | Foreign-Key Dependency Ratio | Technical | Lower is favorable |
| M09 | Data Ownership Clarity | Domain | Higher is favorable |
| M10 | Business Capability Alignment | Domain | Higher is favorable |
| M11 | Bounded-Context Alignment | Domain | Higher is favorable; includes aggregate consistency criterion |
| M12 | Structural Independence | Technical | Higher is favorable |
| M13 | Extractability Score | Composite | Higher is favorable only within this protocol |

The exact definitions, formulas, zero rules, and limitations are in `07_metric_formula_catalog.csv`.

## Frozen bounded-context rubric for M11

Each item is binary only after an Evidence ID is attached:

1. one coherent active ubiquitous language;
2. one coherent business process/capability purpose;
3. aggregate root and principal invariants are localized or their leakage is explicitly identified (**aggregate consistency**);
4. data ownership is coherent with the proposed boundary;
5. upstream/downstream relationships and interfaces are explicit;
6. business ground truth confirms the capability and does not classify it as legacy.

`1` means supported, `0` means contradicted, and `NA` means not assessed. Any `NA` makes M11 missing for baseline scoring; it is never converted to zero.

## Scope and denominator rules

1. Primary results use primary-active artifacts only.
2. Secondary/static candidates may be computed in a separately named static stratum. Their incomplete implementation is not coded as zero DDD quality.
3. Legacy nodes and edges are excluded from primary numerators and denominators and reported as contamination counts.
4. Mixed artifacts are split at operation/query/field level. If not reproducibly separable, the affected metric is missing.
5. Alternative memberships are CAT-ALT-1/CAT-ALT-2 and ORD-ALT-A/ORD-ALT-B from `05_boundary_alternative_analysis.md`.
6. Raw counts and denominator sizes accompany every ratio in Phase 04B.

## Data collection sequence for Phase 04B

1. Freeze a checksum/version of candidate and atomic artifact manifests.
2. Assign every eligible operation and table access; retain `UNASSIGNED` rather than forcing membership.
3. Extract and canonicalize code-call, table-access, FK, logical-reference, and external-system edges.
4. Separate primary, secondary/static, legacy, and composition-root strata.
5. Independently code capability/DDD evidence and reconcile disagreements without inspecting scores.
6. Calculate M01–M12 with raw numerator, denominator, value, evidence coverage, and flags.
7. Apply direction normalization and W1; only then run W2/W3 sensitivity.
8. Calculate M13 only for candidates passing strict eligibility/completeness.
9. Produce explainability narratives and only then apply the frozen ranking/tie procedure.

## Excluded metrics

- Change Frequency, Change Coupling, and Git co-change: excluded because the historical repository has no valid commits.
- Runtime coupling: excluded from static boundary analysis; the Phase 03 smoke workload proves executability, not representative dynamic coupling.
- Performance, latency, and startup time: excluded from boundary score.
- Prior report scores/ranks: excluded to prevent outcome anchoring.

## Quality controls

- No formula, denominator rule, direction, or W1 weight may change after candidate outcomes are viewed.
- Candidate size is published and controlled by operation-, target-, pair-, table-, FK-, or opportunity-based ratios.
- A zero requires a complete scan and a valid nonzero opportunity denominator; otherwise the value is missing.
- Missing values block W1 Extractability computation. No candidate-specific renormalization or zero imputation is permitted.
- Correlation among technical metrics must be reported. M12 is retained because it measures the affected-operation surface rather than edge volume, but its overlap with M02/M03 is a known limitation.
- Phase 04B scripts/calculations must be independently recomputable from the frozen manifest.
