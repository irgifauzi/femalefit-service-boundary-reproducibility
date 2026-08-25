# Selected Service Boundary

## Decision

**Selected migration candidate:** `C03 — Craft Catalog`  
**Decision status:** `SELECTED_FOR_MIGRATION`  
**Boundary representation:** `CAT-ALT-1`  
**Score:** W1 0.730695 (rank 2, practical top tie); W2 0.712742 (rank 2); W3 0.856371 (rank 1)  
**Decision stability:** `MODERATE_STABILITY`

This document selects a candidate for the next migration-design phase. It does not create a microservice, change source code, change the database, or authorize implementation without a boundary contract.

## Included capability and data

The selected logical boundary includes Craft Catalog management and browsing, Category, Craft Image, Size, and Stock. Current-business ownership follows BGQ-08 to BGQ-10 and E005-E011 in `../03_evidence_traceability_matrix.csv`. Primary implementation evidence is:

- `source code femalefit/female-fit-api/routes/route.go` for the `/api/craft/*` entry surface;
- `source code femalefit/female-fit-api/controller/craft.go` for Craft/list/detail/category/image/size behavior;
- `source code femalefit/female-fit-api/model/craft.go` for Craft, image, and size representations;
- tables `craft`, `craft_gambar`, `master_kategori_craft`, `master_size`, and `craft_size` as the CAT-ALT-1 ownership set.

## Explicitly outside the owned boundary

- Profile remains C02; Catalog may consume a Profile projection for review/read models.
- Promotion/Event remains C09; Catalog may consume promotional-price information through a contract.
- Review remains unassigned/adjacent in the current candidate model and is not silently absorbed.
- Cart and Ordering remain C05/C06.
- Payment, Shipping, Chat, and Notification are not part of C03.

## Required migration-design controls

1. Freeze a Catalog API contract for list, detail, create, update, delete, category, image, size, and stock operations.
2. Replace Ordering's direct `craft_size` mutation in `source code femalefit/female-fit-api/controller/payment_price.go` with an explicit stock reservation/decrement contract.
3. Define how Promotion/Event data reaches Catalog reads without shared-write ownership.
4. Define a Profile/Review projection or query contract for detail responses that currently compose adjacent data.
5. Preserve the Phase 03 functional oracle for Craft CRUD and supporting Category/Image/Size/Stock behavior.
6. Treat shared-database operation as a transition state only; make ownership and write authority explicit even if physical separation is staged.
7. Re-evaluate CAT-ALT-2 only through a documented protocol amendment or migration-design decision; do not adopt C04 solely because its hypothetical score is high.

## Main supporting evidence

C03 combines complete M09-M11 evidence, M01=1, M12=0.823529, a stable `/api/craft/*` seam, verified core smoke-test coverage, and historical Level-1 Strangler feasibility. It stays in the top two across W1/W2 and becomes first under W3. These facts outweigh C01's non-material 0.002803 W1 lead.

## Main migration risk

The largest risk is not route extraction; it is ownership leakage. Ordering directly changes stock, while Catalog read models draw on Promotion, Profile, and Review data. Without explicit contracts, a route-level extraction would preserve shared-database and cross-boundary coupling rather than establish a service boundary.

## Readiness

`READY_FOR_MIGRATION_DESIGN: YES_WITH_BOUNDARY_CONTRACT_CONTROLS`

