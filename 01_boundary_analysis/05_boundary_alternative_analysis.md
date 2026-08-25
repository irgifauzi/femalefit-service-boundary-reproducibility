# Prespecified Boundary Alternative Analysis

## Result

Two ambiguity families and four configurations are frozen for Phase 04B sensitivity analysis. No alternative is selected in Phase 04A. Each configuration must be measured with the same edge taxonomy, metric formulas, normalization, and evidence rules.

## Family 1 — Catalog and Inventory

| Field | CAT-ALT-1: Catalog includes Inventory | CAT-ALT-2: Catalog and Inventory separated |
|---|---|---|
| Candidate membership | C03 owns Craft, Category, Image, Size, Stock | C03 owns Craft, Category, Image; C04 owns Size and Stock |
| Principal tables | `craft`, `master_kategori_craft`, `craft_gambar`, `master_size`, `craft_size` | C03: `craft`, `master_kategori_craft`, `craft_gambar`; C04: `master_size`, `craft_size` |
| Business evidence | BGQ-10 confirms Size/Stock are currently part of Catalog | Cross-module stock writes and availability rules justify a sensitivity variant |
| Structural evidence | Same controller and route area; Craft detail composes sizes | `craft_size` has its own lifecycle and is written during payment creation |
| Expected trade-off to test | Higher business alignment/current-language fit, potentially larger internal surface | Clearer stock responsibility, potentially more Catalog↔Inventory coupling |
| Critical metrics | M01, M03, M06, M07, M08, M09, M10, M11, M12 | Same metrics; compare boundary-edge reclassification without changing formulas |
| Decision status | `UNDECIDED_BY_DESIGN` | `UNDECIDED_BY_DESIGN` |

Phase 04B must recompute membership-dependent edges for both variants. It may not reuse one variant's counts as if only the label changed.

## Family 2 — Ordering and Payment

| Field | ORD-ALT-A: Ordering and Payment separated | ORD-ALT-B: Ordering and Payment combined |
|---|---|---|
| Candidate membership | C06 owns Order/Checkout; C07 owns gateway initiation/reconciliation | One combined candidate owns Order creation, payment state, and gateway integration |
| Principal tables | `transaksi` and payment fields require field/operation-level ownership; no separate payment table | `transaksi` and `transaksi_detail` remain together |
| Business evidence | BGQ-19 requires separate and combined evaluation; Payment is a recognizable generic capability | BGQ-14 and current source say transaction and Midtrans payment are combined |
| Structural evidence | SDK/configuration and provider vocabulary can be isolated conceptually | `CreatePayment` persists Order, mutates stock/cart/voucher, and invokes Snap in one DB transaction |
| Expected trade-off to test | Better capability separation but high shared-table/transaction coupling | Lower immediate data coupling but broader responsibility and external-system exposure |
| Critical metrics | M02–M05, M07–M12, plus narrative treatment of transaction boundary | Same metrics; aggregate/capability rubric must expose responsibility breadth |
| Decision status | `UNDECIDED_BY_DESIGN` | `UNDECIDED_BY_DESIGN` |

## Additional unresolved placements

These are documented but are not additional mandatory scoring families in Protocol v1.0:

- Slider under Promotion versus a future Content Management context;
- Profile combined with Identity versus separate Profile;
- Address/Geography as a supporting context versus owned data within Profile/Checkout/Shipping;
- Review and Search Log within Catalog versus separate capabilities.

They remain `PRELIMINARY` and may only become formal variants through protocol versioning before their results are inspected.

## Fair comparison procedure

1. Freeze an atomic artifact manifest once: endpoint, handler/function, model/table operation, FK/logical reference, and external dependency.
2. Apply CAT-ALT-1 and CAT-ALT-2 as membership transformations over that same manifest.
3. Apply ORD-ALT-A and ORD-ALT-B independently over the same manifest.
4. Reclassify internal/cross-boundary edges mechanically for each configuration.
5. Use the formulas in `07_metric_formula_catalog.csv` unchanged.
6. Report raw evidence, normalized values, evidence coverage, and limitations for every configuration.
7. Treat legacy edges as `LEGACY_CONTAMINATION` under every configuration.
8. Do not choose an alternative from intuition, route neatness, file count, or the prior claim that Craft Catalog should win.

The quantitative results will support—not replace—the DDD and evidence-chain interpretation.

