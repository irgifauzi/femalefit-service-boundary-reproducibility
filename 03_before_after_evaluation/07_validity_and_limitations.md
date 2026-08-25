# Validity and Limitations

## Validity controls satisfied

- Frozen versions, branch, ports, database, test data, and runtime configuration were recorded before comparison.
- Implementation source was not edited during measurement.
- Both systems used the same gateway origin, machine, database server, data cardinality, input values, request order, client, and sequential workload.
- Three warm-ups per read were retained in the raw files but excluded from p50/p95.
- All 30 read measurements and all 10 mutation repetitions were retained; no best-run selection occurred.
- Owned-table counts/checksums, FK orphan checks, negative-stock checks, token restoration, and zero fixture residue passed for both systems.
- The Phase 03 functional oracle was repeated for both versions.
- Frozen M02, M03, M09, and M12 formulas were reused; no composite score or new ranking was introduced.

## Internal-validity limitations

1. **Fixed execution order:** monolith ran before migrated. Cache, thermal, or background-load order effects were not controlled by randomized interleaving.
2. **Single experimental run:** repetitions occurred inside one run per condition; run-to-run variance and confidence intervals were not estimated.
3. **Baseline runtime wrapper:** baseline Craft business source is identical to commit `a76d056`, but the binary uses the later `main.go` port/scheduler measurement controls. This avoids unrelated cron mutations but is not byte-identical to the original baseline binary.
4. **Sub-millisecond timer quantization:** some Category observations were recorded as 0 ms on Windows. Relative changes on this endpoint are therefore unstable even though all raw observations are reported.
5. **Machine metadata gap:** detailed RAM/model data was not captured because additional host-information permission was not granted.
6. **Background environment:** no exclusive CPU affinity, process priority, or system-idle guarantee was established.

## Construct-validity limitations

- Static coupling/dependency metrics represent distinct edges/targets, not runtime frequency or business criticality.
- M09 remains 1.0 under the frozen business-ownership adjudication, while operational Stock write authority is visibly non-exclusive. Both facts are reported separately.
- Structural Independence rises because the research Notification adapter removes a runtime dependency; this does not demonstrate production Notification delivery.
- The 34 routes have frozen static membership/contract evidence, but the dynamic equivalence workload exercises the ten critical Phase 03 oracle scenarios rather than every response variant of all 34 operations.
- Success rate uses expected HTTP status; it does not prove every possible payload or error-path equivalence.

## External-validity limitations

- Local loopback, one client, sequential requests, and a single machine do not represent production concurrency, network latency, autoscaling, or distributed deployment.
- Midtrans, JNE, Payment, Refund, Chat, Notification delivery, Ordering cancellation, and external network behavior were outside the C03 workload.
- Mutation repetitions were 10 as frozen, which is sufficient for descriptive protocol compliance but weak for tail-latency generalization.
- The existing database/media set contains 251 image metadata references without matching local files. Because this is identical across conditions, it does not bias the direction of the comparison, but it limits claims about real media-serving behavior.

## Conclusion on validity

The evaluation is valid for a controlled local, single-user comparison of the frozen C03 Strangler transition. It supports functional-equivalence, descriptive performance, static-architecture, logical public-write, and process-deployment conclusions. It does not support production capacity, causal performance, full database independence, or system-wide exclusive data ownership claims.

`EVALUATION_VALIDITY: VALID_FOR_CONTROLLED_LOCAL_TRANSITION_WITH_DECLARED_LIMITATIONS`
