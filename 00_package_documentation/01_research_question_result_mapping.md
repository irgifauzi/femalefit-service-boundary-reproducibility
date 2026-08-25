# Research Question and Result Mapping

## Mapping rule

No formally numbered RQ statement was found in the Phase 01–08 artifacts. The RQ labels below operationalize the frozen research objectives stated for the study. If the thesis uses different final wording, only the wording/labels should be aligned; the evidence and results must not be changed.

| Operational RQ | Question answered | Result | Evidence | Claim boundary |
|---|---|---|---|---|
| RQ-01 | What is the as-is FemaleFit monolith architecture and which business-capability boundaries are supported by DDD evidence? | Controller-centric shared-database monolith; 13 candidate/preliminary contexts identified; seven atomic candidates ranked | Phase 01 architecture/schema/dependency maps; Phase 02 BGQ; Phase 04 candidate inventory and 32-row traceability matrix | Candidate map is evidence-based but five contexts remain preliminary/secondary |
| RQ-02 | How can service-boundary candidates be compared quantitatively and reproducibly? | M01–M12 frozen ratios normalized to benefit direction; M13 W1 baseline plus W2/W3 sensitivity | Formula catalog, normalization protocol, 84-row normalized matrix, seven scores, 63 sensitivity rows | Scores compare static extractability; they are not probabilities or automatic migration decisions |
| RQ-03 | Which boundary is selected, and why is that decision explainable? | C03 Craft Catalog selected from the C01/C03 practical top tie; W1 rank 2, W2 rank 2, W3 rank 1 | Baseline ranking, sensitivity, candidate decisions, selected-boundary evidence chain | Selection assumes CAT-ALT-1; CAT-ALT-2 makes boundary stability moderate |
| RQ-04 | Can the selected boundary be extracted while preserving the frozen contract and behavior? | Yes for the controlled Strangler transition: exactly 34 operations migrated; 22/22 Phase 06 acceptance checks passed | Phase 05 contract; Phase 06 implementation/route/integration/rollback evidence | Shared database/media and direct Stock writers remain |
| RQ-05 | What changes after extraction compared with the verified monolith baseline? | 10/10 functional equivalence; 100% success both; M02/M03/M12 and process deployment improved; latency mixed; DB independence unchanged | Phase 07 raw runtime results, performance comparison, architectural metric comparison | Valid for local single-user transition, not production capacity or causal performance |
| RQ-06 | What trade-offs and validity threats qualify the migration result? | Added gateway/network boundary and mixed latency offset structural/deployment gains; physical data coupling persists | Phase 07 trade-off/limitations; Phase 08 synthesis and threats | Final decision is research GO, not production-release GO |

## Primary research result

`C03_CRAFT_CATALOG_IS_A_DEFENSIBLE_FIRST_SERVICE_BOUNDARY_FOR_FEMALEFIT_AND_WAS_FUNCTIONALLY_PRESERVED_WITH_STRUCTURAL_AND_PROCESS_DEPLOYMENT_IMPROVEMENT_BUT_MIXED_LATENCY_AND_NO_DATABASE_INDEPENDENCE`

## Internship 1 relationship

Internship 1 supplied a prior exploratory hypothesis: three coarse contexts, four initial indicators, Craft Catalog score approximately 0.67, a Level-1 `/api/craft/*` PoC, and shared database. The current TA expanded the candidate universe, froze a different 12-metric framework, added traceability/normalization/sensitivity/alternatives, implemented a separate runtime, and conducted controlled before-after evaluation. The two scores are different constructs and must not be interpreted as before-after improvement.

Sources: [Internship comparison](../phase_04_explainable_boundary_analysis/phase_04b_part_2/08_internship_1_comparison.md) and [prior evidence mapping](../phase_04_explainable_boundary_analysis/phase_04b_part_1/09_internship_1_prior_evidence_mapping.md).
