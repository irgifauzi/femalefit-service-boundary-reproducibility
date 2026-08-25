# Boundary Variant Comparison

**Effective protocol:** Experimental Protocol v1.0 + Amendment v1.1  
**Baseline representation:** seven primary validated candidates; CAT-ALT-1 and ORD-ALT-A  
**Status:** `COMPLETE`

## Comparison rule

The primary calculation uses the frozen atomic candidate universe in `../02_candidate_service_inventory.csv` and the rules in `../06_metrics_protocol_v1.md`, `../08_normalization_and_weighting_protocol.md`, and `../09_extractability_decision_model.md`. Benefit metrics M01, M06, M09, M10, M11, and M12 retain their raw proportion. Cost metrics M02, M03, M04, M05, M07, and M08 use `1 - raw`. W1 is the equal-weight mean of all twelve normalized metrics; W2 is `0.80T + 0.20D`; W3 is `0.40T + 0.60D`, where T is the nine-metric technical mean and D is the three-metric domain mean.

The complete scenario rows and ranks are in `05_sensitivity_analysis.csv`. Variant scores are not silently mixed into the seven-candidate baseline.

## Catalog and Inventory

| Representation | W1 | W2 | W3 | Interpretation |
|---|---:|---:|---:|---|
| CAT-ALT-1: C03 includes Craft, Category, Image, Size, and Stock | 0.730695 | 0.712742 | 0.856371 | Frozen primary business view; C03 ranks 2, 2, and 1 |
| CAT-ALT-2: C03-CAT excludes Size/Stock | 0.684232 | 0.663181 | 0.831591 | C03-CAT ranks 5, 5, and 4 in the separated universe |
| CAT-ALT-2: C04 Inventory separated | 0.875000 | 0.870370 | 0.907407 | Numerically rank 1 in all three separated scenarios, but rejected as the migration boundary for this phase |

Evidence chain: BGQ-08 to BGQ-10; E005-E011 in `../03_evidence_traceability_matrix.csv`; `source code femalefit/female-fit-api/controller/craft.go`; `source code femalefit/female-fit-api/model/craft.go`; and the alternative definitions in `../05_boundary_alternative_analysis.md`.

C04's high score is not sufficient evidence that Inventory is already a valid standalone service. Its hypothetical small boundary creates favorable zero-valued cost denominators, while stock behavior remains embedded in Catalog and payment/order code. BGQ-10 states that Size and Stock are currently viewed as part of Catalog. The result therefore exposes **boundary-granularity sensitivity**, not an automatic winner. C04 is labelled `BOUNDARY_VARIANT_REJECTED` for the present migration decision.

The reduction of C03 from rank 2/2/1 to rank 5/5/4 under CAT-ALT-2 means its numeric rank has `LOW_BOUNDARY_STABILITY`. This is a design warning: migration design must explicitly freeze whether Stock is owned by Catalog and replace Ordering's direct stock writes with a contract.

## Ordering and Payment

| Representation | W1 | W2 | W3 | Rank |
|---|---:|---:|---:|---:|
| ORD-ALT-A: C06 Ordering separated | 0.588889 | 0.586667 | 0.604444 | 7 / 7 / 6 |
| ORD-ALT-A: C07 Payment separated | 0.625694 | 0.630370 | 0.592963 | 5 / 5 / 7 |
| ORD-ALT-B: C06+C07 combined | 0.639110 | 0.635792 | 0.662340 | 5 / 5 / 5 |

Evidence chain: BGQ-14 to BGQ-19; E014-E018 in `../03_evidence_traceability_matrix.csv`; `source code femalefit/female-fit-api/controller/payment_price.go`; and `source code femalefit/female-fit-api/services/price_calculator.go`.

The combined alternative improves structural coherence relative to the better separated score by +0.013416 under W1, +0.005422 under W2, and +0.057896 under W3. This is consistent with the shared `transaksi` state and the physically mixed CreatePayment path. It remains rank 5 and carries payment-provider, callback, compensation, and shipping side effects, so it is `NOT_PRIORITIZED` rather than selected.

## Stability conclusion

- Weight sensitivity of C03 is high: rank 2 under W1/W2 and rank 1 under W3.
- Boundary sensitivity is low: separating Inventory materially changes C03's position and creates a potentially misleading small-boundary result for C04.
- Overall decision stability is therefore `MODERATE_STABILITY`.
- Boundary alternatives are diagnostic controls. They do not override business-ground-truth ownership or the explainable selection rules.

