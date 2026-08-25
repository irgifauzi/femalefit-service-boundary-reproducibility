# Extractability Decision Model

## Model result

The Extractability model is specified and frozen but **not calculated**. It combines nine Technical evidence metrics and three Domain evidence metrics, then requires an evidence-backed narrative. It is a comparative decision aid, not a causal measure and not an automatic migration authorization.

## Model specification

For candidate `c`, first convert every M01–M12 raw value to benefit direction `p_ic` using `08_normalization_and_weighting_protocol.md`.

Technical composite:

`T(c) = [p01+p02+p03+p04+p05+p06+p07+p08+p12] / 9`

Domain composite:

`D(c) = [p09+p10+p11] / 3`

Aggregate consistency is not omitted: it is frozen as criterion 3 of M11.

Primary equal-metric-weight score:

`Extractability_W1(c) = Σ(i=1..12) [(1/12) × p_ic]`

Sensitivity scores:

- `Extractability_W2(c) = 0.80 × T(c) + 0.20 × D(c)`
- `Extractability_W3(c) = 0.40 × T(c) + 0.60 × D(c)`

Every result remains in `[0,1]`. No threshold is interpreted as an absolute probability of migration success.

## Acceptance and scoring eligibility

A candidate may receive the primary score only when all conditions hold:

1. status is `VALIDATED_CANDIDATE`, or the row is a prespecified boundary configuration being evaluated explicitly;
2. Candidate ID, membership version, scope stratum, and evidence manifest checksum are recorded;
3. at least two eligible operations and one persistent entity/table are traceable, unless the protocol declares an external-integration exception before calculation;
4. legacy and secondary artifacts are separable from the scored denominator;
5. M01–M12 are all present with raw numerator/denominator and flags;
6. table ownership and M11 rubric are fully adjudicated;
7. M10 has an independent mapping for a final decision. A researcher-only calculation is `PROVISIONAL_NO_RANK`;
8. the candidate has an explainability narrative linked to Evidence IDs.

Failure produces `INCOMPLETE_EVIDENCE`, not a low score. No candidate-specific imputation or weight redistribution is allowed.

## Ranking procedure for Phase 04B

After all eligible W1 scores exist, order candidates descending by W1. Ranking is delayed until all candidates in the declared comparison stratum have passed the same completeness gate. Secondary/static candidates are never silently merged into the primary candidate ranking.

The ordered list is descriptive. Selection additionally requires acceptance criteria, sensitivity stability, limitations, and researcher/reviewer decision. The highest value is not automatically the selected service.

## Tie handling

- An absolute W1 difference `< 0.01` is a practical tie.
- Tied candidates are compared under W2, W3, and relevant boundary alternatives, without changing W1.
- Evidence coverage cannot break a tie because W1 already requires complete base evidence; it is disclosed as quality context.
- If all scenarios retain a tie or produce rank reversals, keep a co-leading decision set and require independent qualitative review. Do not invent extra decimal precision, new weights, or an intuitive tiebreaker.

## Explainability output required per candidate

Phase 04B must produce:

1. W1 score plus T and D composites;
2. all twelve raw values, denominators, normalized values, and weighted contributions;
3. three strongest positive contributions and three largest risks/costs;
4. relevant Candidate and Evidence IDs;
5. cross-boundary code/data/external dependencies in plain language;
6. data-ownership and aggregate-consistency explanation;
7. W2/W3 and boundary-alternative stability;
8. legacy contamination and known limitations;
9. a statement of what the score does not prove.

Narrative template:

> Candidate `[ID/name]` obtains `[W1 value]` under membership `[version]` because `[high-contribution evidence]`. Its principal extraction risks are `[low-contribution/coupling/data evidence]`. The result is `[stable/sensitive]` under W2, W3, and `[boundary alternatives]`. Evidence: `[IDs]`. This score compares static extractability; it does not prove migration success or authorize selection by itself.

## Bias and robustness controls

- Candidate definitions and formulas are frozen before values.
- Craft Catalog receives no privileged metric, weight, exception, or tiebreaker.
- Raw counts accompany ratios to expose small-denominator effects.
- Correlated metrics, especially M02/M03/M12, are reported and checked by leave-one-metric-out robustness after the primary result; the primary result is not changed.
- Missing secondary-feature maturity is not converted to zero.
- Git-history and runtime-coupling constructs are excluded, not estimated.
- Prior rankings and prior PDF scores are not inputs.

## Stop statement

`EXTRACTABILITY SCORE CALCULATED: NO`  
`CANDIDATE RANKING CREATED: NO`  
`SERVICE SELECTED: NO`
