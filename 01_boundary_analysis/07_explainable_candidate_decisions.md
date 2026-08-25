# Explainable Candidate Decisions

**Decision basis:** M01-M12 evidence, M13 W1 baseline, W2/W3 sensitivity, boundary alternatives, DDD traceability, and migration risk.  
**Practical-tie rule:** candidates with W1 difference below 0.01 form a practical top set.  
**Independent review:** optional under Protocol Amendment v1.1; no claim of independent expert validation is made.

## Decision table

| Candidate | W1 rank / score | Sensitivity position | Evidence-based decision | Status |
|---|---|---|---|---|
| C01 Identity & Access | 1 / 0.733498 | 1 under W2; 4 under W3 | Numerically first, but cross-cutting authentication/profile contracts and high FK/external reliance create a broader blast radius than C03 | `ELIGIBLE_BUT_NOT_SELECTED` |
| C02 User Profile | 4 / 0.702381 | 4 under W2; 3 under W3 | Strong domain fit, but Identity FK and shared account/profile lifecycle constrain independent extraction | `ELIGIBLE_BUT_NOT_SELECTED` |
| C03 Craft Catalog | 2 / 0.730695 | 2 under W2; 1 under W3 | Practical tie with C01, complete domain alignment, high internal coverage and operation independence, verified core flow, and an explicit `/api/craft/*` entry point | `SELECTED_FOR_MIGRATION` |
| C05 Shopping Cart | 3 / 0.722222 | 3 under W2; 2 under W3 | Strong domain alignment, but maximum FK cost, high cross-owned table access, and checkout-side deletion make it less autonomous | `ELIGIBLE_BUT_NOT_SELECTED` |
| C06 Ordering & Checkout | 7 / 0.588889 | 7 under W2; 6 under W3 | Shared `transaksi`, Cart, Voucher, and Stock writes plus M12=0 indicate high extraction entanglement | `NOT_PRIORITIZED` |
| C07 Payment | 5 / 0.625694 | 5 under W2; 7 under W3 | Clear capability but no exclusive table, M12=0, provider coupling, and unresolved callback/lifecycle limitations | `NOT_PRIORITIZED` |
| C08 Shipping & Fulfilment | 6 / 0.605266 | 6 under W2; 5 under W3 | Explicit JNE interface, but low operation independence, shared Order shipment state, and lifecycle-timing conflict | `NOT_PRIORITIZED` |
| C04 Inventory variant | n/a; 0.875000 in CAT-ALT-2 | rank 1 in the separated scenario | Numerically sensitive hypothetical split; not the frozen current business boundary and not sufficiently implemented as an independent capability | `BOUNDARY_VARIANT_REJECTED` |

## Evidence chains

### C01 Identity & Access

Facts: BGQ-03/04/06 and E001-E002 associate authentication, accounts, and tokens with Identity. The implementation evidence is `source code femalefit/female-fit-api/auth/auth.go`, `auth/auth_user.go`, `model/user.go`, and `/api/auth/*` in `routes/route.go`. Interpretation: strong DDD alignment does not remove cross-cutting authorization and Profile coupling. Assumption: registration-time Profile creation is delegated orchestration. Limitation: no optional external reviewer has confirmed that adjudication.

### C02 User Profile

Facts: BGQ-06/07 and E003-E004 identify `profile_users` lifecycle and Profile operations. Evidence is `source code femalefit/female-fit-api/auth/profile.go`, `controller/user.go`, and `model/user.go`. Interpretation: lifecycle ownership is coherent, but its persistent identity relationship remains a migration dependency.

### C03 Craft Catalog

Facts: BGQ-08/09/10 and E005-E011 associate Craft, Category, Image, Size, and Stock with Catalog under CAT-ALT-1. Evidence is `source code femalefit/female-fit-api/routes/route.go`, `controller/craft.go`, `model/craft.go`, the Phase 03 Craft smoke-test results, and `../03_evidence_traceability_matrix.csv`. Interpretation: C03 has complete M09-M11 alignment, M01=1, and M12=0.823529; direct Stock mutation by Ordering is a boundary contract to remove, not evidence that Catalog lacks ownership. Assumption: CAT-ALT-1 remains the current business view. Limitation: CAT-ALT-2 materially lowers C03 rank.

### C05 Shopping Cart

Facts: BGQ-13 and E012-E013 identify persistent Cart behavior and `keranjang_craft`. Evidence is `source code femalefit/female-fit-api/controller/keranjang.go` plus checkout deletion in `controller/payment_price.go`. Interpretation: Cart is coherent in business terms but physically dependent on Identity/Catalog/Size and consumed directly by Ordering.

### C06 and C07 Ordering/Payment

Facts: BGQ-14 to BGQ-19 and E014-E018 show mixed persistence and payment behavior inside `source code femalefit/female-fit-api/controller/payment_price.go`. The operation manifest splits `CreatePayment#OrderPersist` from `CreatePayment#GatewayInitiation` only for analytical attribution; the source function remains mixed. Interpretation: ORD-ALT-B is structurally more coherent than the split but is still not an early extraction target. Known callback, idempotency, compensation, and lifecycle issues are `KNOWN_LIMITATION` or `OUTSIDE_PRIMARY_EXPERIMENT_SCOPE`, not score manipulation.

### C08 Shipping & Fulfilment

Facts: BGQ-20 to BGQ-22 and E019-E021 identify JNE tariff/booking/tracking behavior. Evidence is `source code femalefit/female-fit-api/controller/jne.go`, `services/jne_service.go`, `services/jne_job_service.go`, `services/jne_tariff_service.go`, and `model/jne_destination.go`. Interpretation: the integration seam is visible, but shipment state remains embedded in Order and the intended process timing differs from implementation.

## Why C03 is selected although C01 ranks first under W1

C01 and C03 differ by only 0.002803, which is inside the frozen 0.01 practical-tie threshold. C03 is rank 2 under technical-heavy W2 and rank 1 under domain-heavy W3, whereas C01 falls to rank 4 under W3. C03 also has a verified core runtime flow and a narrower `/api/craft/*` entry point. The final choice therefore follows the protocol's explainable multi-evidence decision rule rather than treating an insignificant W1 difference as determinative.

