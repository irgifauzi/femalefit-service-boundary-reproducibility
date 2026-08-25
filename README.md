# FemaleFit service-boundary decision and transition: reproducibility package

## Purpose

This repository contains the research artefacts supporting the boundary-selection, migration, and before-after evaluation reported in the FemaleFit case study. It provides the formula catalogue, evidence and metric matrices, rankings, sensitivity results, route mapping, functional-equivalence evidence, runtime data, adapter-effect analysis, and reproducibility-audit material.

The repository does not contain the full FemaleFit application source code, credentials, private configuration, or personal data. The scripts in `04_editor_revision_experiments` require a separately configured baseline and transition deployment. They are included to make the collection procedures inspectable and repeatable where the application source is made available under an appropriate licence.

## Repository contents

| Folder | Contents |
| --- | --- |
| `00_package_documentation` | Experiment index, research-question mapping, claim-evidence matrix, reproducibility guide, dataset inventory, validity audit, and completion report. |
| `01_boundary_analysis` | Domain model, candidate inventory, evidence traceability, metric protocol and formula catalogue, raw and normalized matrices, ranking, sensitivity analysis, and decision records. |
| `02_route_mapping` | Gateway route-migration mapping for the selected Craft Catalog service. |
| `03_before_after_evaluation` | Evaluation environment, baseline functional-equivalence and runtime results, architectural comparison, trade-offs, and validity limitations. |
| `04_editor_revision_experiments` | Thirty-four-contract equivalence results, three-run runtime raw data and statistical summary, adapter-effect comparison, experiment report, and PowerShell collection scripts. |
| `05_external_domain_validation` | Reserved for anonymised completed reviewer materials after independent domain validation has actually been conducted. |

## Key results represented by the files

- Seven ranked candidates are evaluated with the M01--M13 protocol.
- The sensitivity file reports 63 predefined sensitivity results.
- The editor-revision functional evaluation covers 34 Catalog route contracts, including representative positive and non-mutating negative/error-path cases.
- The repeated runtime evaluation contains three independent runs per condition, 30 retained requests per workload per run, and a statistical summary of per-run p50 and p95 values.
- The adapter-effect comparison separates the static dependency-graph effect of the research no-op adapter from the service-extraction configuration.

## Re-running the editor-revision scripts

1. Start the frozen monolith baseline at `http://127.0.0.1:8002` and the transition gateway at `http://127.0.0.1:8000`.
2. Ensure both deployments use the documented database fixture and that the transition routes Catalog requests to `catalog-service`.
3. Run `04_editor_revision_experiments/run_repeated_runtime.ps1` to collect the repeated sequential-loopback measurements.
4. Run `04_editor_revision_experiments/run_route_coverage.ps1` to evaluate the 34 route contracts.
5. Compare generated CSV files with the stored results. The scripts overwrite the result CSV files in their own folder; run them only in a copied working directory if the archived results must remain unchanged.

## Interpretation boundary

The latency experiment is a controlled sequential loopback comparison. It does not represent concurrent users, production network latency, autoscaling, contention, or production-capacity performance. The adapter comparison is a static dependency-graph analysis; it does not demonstrate production Notification or Firebase delivery.

## Citation

Replace the placeholder below after creating a GitHub release or Zenodo archive:

`Author(s), "FemaleFit service-boundary decision and transition: reproducibility package," version 1.0, 2026. Available: https://github.com/[ACCOUNT]/[REPOSITORY]`

