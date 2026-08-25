# Bias Control and Validity Strategy

## 1. Role disclosure

**Name:** Irgi Achmad Fauzi  
**Roles:** Backend Developer; System Knowledge Informant; Researcher

The role combination gives the researcher valuable access to implementation history and business meaning, but also creates confirmation-bias, anchoring, selective-evidence, and common-method risks. This study therefore makes no claim of independent expert validation.

Bias control reduces and exposes researcher degrees of freedom; it does not prove that bias has been eliminated.

## 2. Main validity threats and controls

| Threat ID | Threat | Mechanism | Control | Residual limitation |
|---|---|---|---|---|
| BV-01 | Confirmation bias toward Craft Catalog | Researcher knows the prior 0.67 result and PoC | Prior result labelled before current calculation; no numerical reuse; complete candidate universe and all metric values must be published | Researcher cannot be blinded to system history |
| BV-02 | Anchoring on prior bounded contexts | Three Internship contexts may constrain new discovery | Phase 04A retains 13 representations and explicit Catalog/Inventory plus Ordering/Payment alternatives | Candidate discovery is still based on one case system |
| BV-03 | Intuition-only domain scoring | Developer familiarity could replace evidence | M09-M11 use the frozen unit-level rubric and mandatory business+implementation triangulation | Rubric coding still contains judgement |
| BV-04 | Selective evidence | Supporting evidence may be favored over contradictions | Every coded unit requires a contradiction field; conflicts and `NA` are preserved | Absence of a discovered contradiction is not proof none exists |
| BV-05 | Access mistaken for ownership | Shared database lets many modules read/write tables | Separate current write authority, intended business ownership, read-only references, and legacy access | Monolith structure may obscure intended future ownership |
| BV-06 | Name-based boundary inference | Route/controller/table names look like capabilities | Names are discovery clues only; behavioral and business evidence are both required | Some business documentation is incomplete |
| BV-07 | Formula/weight tuning after seeing results | Researcher could alter the model to favor a known candidate | Frozen M01-M12 formulas, W1 `1/12`, and W2/W3 sensitivity weights; Amendment v1.1 is issued before domain scoring | Construct choice remains a researcher design decision |
| BV-08 | Scope contamination | Legacy Seller/Tenant or unfinished features affect counts | Explicit candidate classifications and legacy/static-only exclusions | Cross-cutting legacy calls may still affect technical evidence when genuinely executed |
| BV-09 | Single-pass coding drift | Similar evidence could be coded inconsistently | Unit manifest, criterion definitions, second researcher pass in shuffled order, and reconciliation log | Repeated self-coding is not inter-rater reliability |
| BV-10 | Missing-data bias | Missing values could be treated as favorable zeros | Frozen `NA` rules; no candidate-specific imputation or weight renormalization | Missingness may prevent some configurations from entering a complete ranking |
| BV-11 | Construct validity | Extractability is broader than the selected observable metrics | Report Technical and Domain composites, scenario sensitivity, evidence coverage, and narrative limitations | M13 is a decision aid, not a causal truth |
| BV-12 | Researcher implementation influence | Prior stabilization or PoC changes may shape observed architecture | Baseline fingerprint frozen; Internship PoC separated from current baseline evidence; changes logged | Historical counterfactual without the developer is unavailable |

## 3. Required controls before calculation

1. **Frozen metric formulas:** use the v1.0 formula catalog as amended only by PA-03 for M10 evidence eligibility.
2. **Frozen equal weighting:** W1 remains `1/12` over M01-M12.
3. **Evidence traceability:** every scored unit cites Evidence IDs or concrete paths.
4. **Explicit scoring rubric:** use `10_domain_metric_evidence_rubric.md` without candidate-specific exceptions.
5. **Sensitivity analysis:** report W1, W2, W3 and the prespecified boundary variants.
6. **Alternative boundary analysis:** retain C03/C04 and C06/C07 configurations without choosing the favorable one after seeing scores.
7. **Separate epistemic labels:** report facts, interpretations, and assumptions separately.
8. **Reproducible calculation:** preserve the candidate manifest, raw numerators/denominators, normalization inputs, formulas, and output checks.

## 4. Fact, interpretation, and assumption separation

Every material domain-scoring statement must use the following distinction:

| Label | Meaning | Example form |
|---|---|---|
| `FACT` | Directly observed source, schema, endpoint, test, or confirmed statement | “`controller/craft.go` writes table `craft` through function X.” |
| `INTERPRETATION` | Researcher conclusion derived from cited facts under a rubric rule | “This write supports Craft lifecycle ownership for C03.” |
| `ASSUMPTION` | Unverified proposition retained for transparency or sensitivity | “Inventory could become independent if stock acquires a separate lifecycle.” |

An `ASSUMPTION` cannot be coded as rubric support. An `INTERPRETATION` must list the facts and rubric criterion that produced it.

## 5. Prior-result isolation

The Internship 1 result is isolated using these controls:

- prior ES `≈0.67` is stored only in the historical evidence mapping;
- no Phase 04B input column is prefilled with the old score or its normalized components;
- current candidate IDs are mapped to, but not inherited from, the three prior contexts;
- current scoring is completed before historical consistency discussion;
- any disagreement with the prior result is reported, not corrected to match the prior hypothesis.

## 6. Researcher coding protocol

To reduce order and confirmation effects:

1. freeze the complete eligible-unit manifest for all candidates/configurations;
2. code one rubric criterion across all candidates before moving to the next criterion;
3. hide candidate totals while coding unit-level evidence where practical;
4. code a second pass in a shuffled candidate order after the first pass is saved;
5. produce a change log for every altered code;
6. calculate totals only after reconciliation and manifest completeness checks;
7. retain optional reviewer codes separately if later obtained.

No inter-rater agreement statistic may be reported unless another reviewer actually completes the package independently.

## 7. Sensitivity and robustness requirements

Later calculation must report:

- W1 equal-weight primary result;
- W2 Technical-emphasis result;
- W3 Domain-emphasis result;
- CAT-ALT-1 versus CAT-ALT-2;
- ORD-ALT-A versus ORD-ALT-B;
- rank stability, ties, and reversals;
- evidence coverage and any candidate/configuration excluded by missing data;
- historical comparison with Internship 1 only after the new results are frozen.

A stable ranking supports robustness to the tested model choices; it does not prove the boundary is objectively correct. A rank reversal must be reported as decision sensitivity, not resolved by inventing a new weight or intuitive tie-breaker.

## 8. Reproducibility package

The calculation package must contain:

- baseline name and fingerprint;
- protocol v1.0 plus Amendment v1.1;
- candidate/configuration membership manifest;
- raw numerator and denominator for every metric;
- domain unit-level coding register;
- evidence paths and contradiction log;
- normalization parameters calculated from the eligible comparison set;
- W1/W2/W3 contribution table;
- calculation script or auditable formula sheet;
- deterministic QA checks and output hashes;
- a decision narrative that separates score, risk, and final researcher judgement.

## 9. Claim boundary

Permitted claim:

> Domain metrics were researcher-coded through predefined, traceable evidence triangulation under Protocol v1.1, with the researcher's developer role disclosed and sensitivity controls applied.

Prohibited claim:

> The domain mapping or ranking was independently expert-validated.

If optional external review is completed later, the claim must specify reviewer identity/qualification, coverage, disagreement handling, and whether the review occurred before or after the reviewer saw metric results.

`BIAS_CONTROL_STATUS: DEFINED_WITH_RESIDUAL_SINGLE_RESEARCHER_LIMITATION`
