# Final Experiment Index

## Completion statement

The FemaleFit experiment is complete from system understanding through final explainable-result synthesis. Phase 09 audits and indexes the evidence; it does not alter scores, ranking, implementation, runtime measurements, or conclusions.

## Phase inventory

| Phase | Purpose | Directory | Files audited | Final state |
|---|---|---|---:|---|
| 01 | Monolith/system understanding | `phase_01_system_understanding` | 12 | Complete |
| 02 | Business ground truth and Protocol v1.0 | `phase_02_ground_truth_and_protocol` | 13 | Complete |
| 02.5 | Scope freeze and stabilization planning | `phase_02_5_scope_freeze_and_stabilization` | 12 | Complete |
| 02.6 | Pre-experiment stabilization implementation | `phase_02_6_stabilization_implementation` | 37 | Complete; Batch 1 and 2 frozen |
| 03 | Monolith baseline and Craft smoke test | `phase_03_monolith_baseline` | 10 | Complete |
| 04 | DDD candidates, metrics, ranking, and selection | `phase_04_explainable_boundary_analysis` | 36 | Complete |
| 05 | Selected-boundary and migration design | `phase_05_migration_design` | 10 | Complete |
| 06 | C03 extraction and Strangler implementation | `phase_06_service_extraction` | 9 | Complete |
| 07 | Before-after evaluation | `phase_07_before_after_evaluation` | 10 | Complete |
| 08 | Explainable result synthesis | `phase_08_explainable_result_synthesis` | 12 | Complete |

All ten phase directories existed and contained 161 artifacts before Phase 09 was added.

## Canonical reading order

1. [Experiment summary](../phase_08_explainable_result_synthesis/00_experiment_summary.md)
2. [Protocol Amendment v1.1](../phase_04_explainable_boundary_analysis/phase_04b_part_1/08_protocol_amendment_v1_1.md)
3. [Formula catalog](../phase_04_explainable_boundary_analysis/07_metric_formula_catalog.csv)
4. [Complete metric matrix](../phase_04_explainable_boundary_analysis/phase_04b_part_2/01_complete_metric_matrix.csv)
5. [Normalized metric matrix](../phase_04_explainable_boundary_analysis/phase_04b_part_2/02_normalized_metric_matrix.csv)
6. [Baseline ranking](../phase_04_explainable_boundary_analysis/phase_04b_part_2/04_baseline_ranking.csv)
7. [Sensitivity analysis](../phase_04_explainable_boundary_analysis/phase_04b_part_2/05_sensitivity_analysis.csv)
8. [Selected service boundary](../phase_04_explainable_boundary_analysis/phase_04b_part_2/09_selected_service_boundary.md)
9. [Phase 05 boundary freeze](../phase_05_migration_design/00_selected_boundary_freeze.md)
10. [Phase 06 implementation decision](../phase_06_service_extraction/08_phase_06_go_no_go_report.md)
11. [Phase 07 evaluation report](../phase_07_before_after_evaluation/08_phase_07_evaluation_report.md)
12. [Phase 08 final result](../phase_08_explainable_result_synthesis/11_phase_08_final_result.md)

## Phase 09 package

| File | Role |
|---|---|
| `00_experiment_index.md` | Master index and phase availability |
| `01_research_question_result_mapping.md` | Research objective/question to result mapping |
| `02_claim_evidence_matrix.csv` | Machine-readable claim provenance and audit result |
| `03_reproducibility_guide.md` | Deterministic reproduction procedure |
| `04_final_dataset_inventory.csv` | Machine-readable dataset inventory |
| `05_figure_and_table_inventory.md` | Publication figure/table plan and sources |
| `06_article_material_mapping.md` | Journal/article material mapping |
| `07_thesis_material_mapping.md` | Thesis chapter/appendix mapping |
| `08_final_validity_audit.md` | Fifteen-control final audit |
| `09_experiment_completion_report.md` | Final completion decision |

## Version anchors

- FemaleFit monolith business baseline: `a76d0565215f405409685d4e1057ac278316755f`.
- Phase 06 implementation source: `664316bae1aa54c5782097f40ca72be7ba89f231`.
- Phase 07 evidence commit: `dc6cc47`.
- Phase 08 synthesis commit: `86c843b`.
- Database used for controlled runtime evidence: local experimental `femalefitta`; not redistributed.

`EXPERIMENT_INDEX: COMPLETE_PHASE_01_THROUGH_PHASE_09`
