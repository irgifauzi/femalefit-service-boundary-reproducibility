# Domain Metric Evidence Rubric — Protocol Amendment v1.1

## 1. Purpose

This rubric operationalizes M09-M11 without requiring an independent reviewer. It constrains researcher judgement through explicit evidence units, binary eligibility rules, traceability, contradiction handling, and reproducible arithmetic.

No M09, M10, or M11 value is assigned in this document.

## 2. Permitted evidence families

| Evidence code | Evidence family | Current artifact examples | Role |
|---|---|---|---|
| E1 | Internship 1 prior findings | `laporan intern 1 framework DDD and Metric.pdf`; `09_internship_1_prior_evidence_mapping.md` | Historical hypothesis/context; never direct numerical carry-over |
| E2 | Developer-confirmed business ground truth | `phase_02_ground_truth_and_protocol/02_business_ground_truth_questionnaire.md`; Phase 02.5 BGQ resolution | Business language, actor, lifecycle, ownership, and scope evidence |
| E3 | Source-code behavior | `source code femalefit/female-fit-api/**/*.go` | Executed responsibilities, calls, writes, invariants, and dependencies |
| E4 | Endpoint-controller-function mapping | Phase 01 endpoint/dependency maps; Phase 04A traceability matrix | Operation membership and responsibility evidence |
| E5 | Model/table mapping | Phase 01 database schema map; Go models | Persistence structure and entity/table association |
| E6 | Foreign-key/data-access evidence | SQL DDL, schema mapping, CRUD/read/write evidence | Physical dependency and write-authority evidence |
| E7 | Business-process documentation | `proses bisnis user dan admin.docx`; confirmed process/state records | Process purpose, actors, events, and sequence |
| E8 | Phase 04A DDD traceability | `01_ddd_domain_model.md`; `03_evidence_traceability_matrix.csv`; context/boundary alternatives | Candidate, entity, aggregate, relationship, and alternative-boundary evidence |
| E9 | Frozen scoring rules | `06_metrics_protocol_v1.md`; `07_metric_formula_catalog.csv`; this rubric | Eligibility, arithmetic, missing-data, and audit rules |

Evidence from E1 may support context or challenge a new interpretation, but E1 alone can never justify a current score.

## 3. Common triangulation rule

A researcher-coded item qualifies as supported only when:

1. at least one business/domain channel is present (`E2`, `E7`, or the business-facing portion of `E8`);
2. at least one implementation/data channel is present (`E3`, `E4`, `E5`, or `E6`);
3. the two channels support the same responsibility/ownership claim;
4. material contradictory evidence is recorded and resolved by a stated rule rather than omitted;
5. every fact cites an Evidence ID, file path, table, endpoint, or function.

Names alone do not qualify. For example, a controller named `payment`, a `/api/payment` prefix, or a table named `transaksi` is a discovery clue, not sufficient evidence of a bounded context.

## 4. Required scoring record

Each coded unit must retain:

| Field | Requirement |
|---|---|
| Candidate ID | One frozen candidate or prespecified boundary variant |
| Metric ID | M09, M10, or M11 |
| Unit ID | Table, artifact, or rubric-criterion identifier |
| Fact evidence | Concrete source path/Evidence ID and observed behavior |
| Business evidence | BGQ/process/DDD evidence supporting intended meaning |
| Contradictory evidence | Explicitly recorded or `NONE_FOUND` |
| Interpretation | Why the evidence supports or contradicts the criterion |
| Coding | `1`, `0`, or protocol-compliant `NA` |
| Assumption | Any unresolved assumption, never merged with fact |
| Confidence | `HIGH`, `MEDIUM`, or `LOW`; not part of arithmetic |
| Researcher | `Irgi Achmad Fauzi` |
| Protocol version | `1.1` |

## 5. M09 — Data Ownership Clarity

Frozen mathematical form:

```text
M09(c) = |T_exclusive_written(c)| / |T_written(c)|
```

### Unit and denominator

- Unit: one distinct database table written through create/update/delete by candidate operations.
- Denominator: every distinct table in `T_written(c)`.
- Read-only reference tables do not enter the denominator.
- A physical FK alone does not establish ownership.

### Per-table coding

Code a written table as `1` in the numerator only when all conditions hold:

1. E3/E4/E6 confirms that the candidate writes the table;
2. E2/E7/E8 assigns the table's business lifecycle to the candidate;
3. no other active candidate has independent write authority over the same lifecycle/table; and
4. legacy Seller/Tenant writes and shared technical access have been explicitly classified rather than silently attributed.

Code `0` when:

- another active candidate independently writes the table;
- business ownership belongs to another candidate;
- the table is deliberately shared-write data; or
- implementation write authority conflicts with the proposed exclusive owner and the conflict is unresolved in favor of exclusivity.

Use `NA` only when the write set or ownership evidence cannot be completed after the prescribed source scan. Under the frozen missing-data rule, any unresolved written-table ownership makes candidate-level M09 `NA`; it is not converted to zero or imputed.

### Required evidence output

Publish the complete written-table list, owner decision, competing writer list, supporting paths, contradiction status, numerator count, and denominator count.

## 6. M10 — Business Capability Alignment

Version 1.1 mathematical form:

```text
M10_v1.1(c) = evidence_supported_capability_aligned_artifacts(c)
               / all_capability_classified_artifacts(c)
```

### Unit and denominator

- Unit: one capability-classified endpoint/controller/function/model/table mapping.
- Primary manifest: the 32 rows in `05_independent_mapping_questionnaire.csv`, extended only through a frozen manifest revision when additional eligible artifacts are discovered.
- Denominator: all eligible capability-classified artifacts assigned to the candidate/configuration.

### Artifact coding

Code an artifact as aligned (`1`) only when:

1. business purpose test: E2/E7/E8 identifies a process responsibility matching the candidate's declared capability;
2. implementation behavior test: E3/E4 shows that the artifact performs or directly supports that responsibility;
3. data-role test: E5/E6 shows owned data consistent with the capability, or a documented dependency/reference rather than falsely inferred ownership; and
4. no material evidence shows that the artifact's primary responsibility belongs to a different candidate.

Code `0` when any material test contradicts the proposed capability, the artifact mixes responsibilities without a dominant supported purpose, or the mapping was inferred from a name without behavioral evidence.

Use `NA` only when the artifact's eligibility or evidence cannot be assessed. All eligible artifacts must be adjudicated before a candidate-level M10 value is accepted.

### Amendment-specific agreement rule

“Agreement” means agreement between the frozen business/process mapping and implementation/data evidence channels. It does not mean agreement with an independent reviewer. Optional reviewer decisions are stored separately and may later be compared with researcher coding.

## 7. M11 — Bounded-Context Alignment

Frozen mathematical form:

```text
M11(c) = sum(r1 ... r6) / 6
```

Each item is binary. Code `1` only when the common triangulation rule is satisfied; code `0` when evidence contradicts the criterion or the support threshold is not met. Use `NA` only when the item was not assessable after the required evidence inventory. Any `NA` makes M11 missing.

| Criterion | Code `1` when | Code `0` when | Minimum evidence |
|---|---|---|---|
| R1 Language consistency | Candidate has stable business terms whose meanings are consistent across ground truth/process and implementation; legacy/ambiguous terms are labelled | Core terms conflict materially or only folder/table names support the language | E2 or E7 plus E3/E4; E8 trace |
| R2 Process-purpose cohesion | Candidate operations contribute to one declared business purpose or a documented cohesive sub-process | Operations span unrelated purposes without an explicit domain reason | E7/E8 plus E3/E4 |
| R3 Aggregate consistency | Entities, operations, lifecycle transitions, and invariants support a coherent aggregate/consistency boundary | Proposed aggregate crosses independent lifecycles or lacks traceable invariant evidence | E2/E7/E8 plus E3/E5/E6 |
| R4 Data ownership consistency | M09 table decisions support candidate control of its persistent state, with shared/reference data explicit | Writes are broadly shared or ownership contradicts the proposed boundary | Completed M09 evidence plus E2/E6 |
| R5 Explicit relationships/interfaces | Incoming/outgoing dependencies and required interfaces/events are identified without hiding shared-database coupling | Material relationships are absent, misclassified as ownership, or inferred only from names | E3/E4/E6 plus context map E8 |
| R6 Business confirmation | Developer-confirmed ground truth supports the capability/boundary, including stated preliminary/legacy limitations | Ground truth contradicts the boundary or is unavailable for its defining responsibility | E2 plus implementation cross-check E3/E4/E5 |

## 8. Contradiction and assumption handling

- Implementation behavior is a fact about the current monolith, not automatically the intended business rule.
- Developer ground truth is system-knowledge evidence, not independent validation.
- When business intent and implementation conflict, record both. Do not award a criterion merely because one source is convenient.
- A legacy or incomplete feature may support static dependency evidence but must retain its scope label.
- An assumption may guide a sensitivity configuration but cannot enter a numerator as supported evidence.

## 9. Reproducibility procedure

1. Freeze candidate/configuration membership before viewing metric totals.
2. Enumerate all eligible scoring units.
3. Attach business and implementation evidence to every unit.
4. Record contradictions and assumptions.
5. Apply this rubric mechanically.
6. Compute numerator/denominator from the coded unit register.
7. Have the researcher re-run the coding from the manifest after a cooling-off pass or shuffled candidate order.
8. Preserve both passes and reconcile changes before normalization.
9. If optional external review later occurs, store it as a separate comparison dataset.

`DOMAIN_METRIC_RUBRIC_STATUS: FROZEN_FOR_PROTOCOL_V1_1`
