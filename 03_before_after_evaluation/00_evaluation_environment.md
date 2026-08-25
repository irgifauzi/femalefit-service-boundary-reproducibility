# Phase 07 Evaluation Environment

**Protocol:** `PH05-EVAL-C03-V1` — frozen before implementation  
**Evaluation date:** 2026-07-15 (Asia/Jakarta)  
**Workload:** single-user sequential, local loopback, same gateway origin  
**Implementation change during measurement:** `NONE`

## Frozen versions

| Item | Frozen value | Verification |
|---|---|---|
| Monolith business version | `FEMALEFIT MONOLITH BASELINE VERSION 1.0`; rollback commit `a76d0565215f405409685d4e1057ac278316755f` | `git diff a76d056..664316b -- female-fit-api` changes only `main.go`; Craft routes/controllers/models are identical |
| Monolith measurement control | Binary built from `664316bae1aa54c5782097f40ca72be7ba89f231`, using only the migration-neutral port argument and `no-schedulers` control | Avoids unrelated cron mutation while preserving baseline business code |
| Migrated version | C03 implementation commit `664316bae1aa54c5782097f40ca72be7ba89f231` | Catalog service + exact Strangler gateway from Phase 06 |
| Phase 06 evidence version | `84ae105f6091d627d90f6e8bd0c4d0eda808e60b` | Reports only; no implementation delta |
| Implementation branch | `codex/phase-06-c03-extraction` | Git branch remained unchanged during measurement |

The same Strangler gateway binary and public origin were used for both systems. The monolith condition ran the gateway in explicit rollback mode; the migrated condition ran it with Catalog routing enabled. This controls gateway overhead and changes only the selected route destination.

## Runtime topology

| Component | Monolith condition | Migrated condition |
|---|---|---|
| Public origin | `127.0.0.1:8000` | `127.0.0.1:8000` |
| Gateway | rollback; `catalog_routes_enabled=false` | normal; `catalog_routes_enabled=true` |
| Remaining monolith | `127.0.0.1:8002`; schedulers disabled | `127.0.0.1:8002`; schedulers disabled |
| Craft Catalog | not started | `127.0.0.1:8001` |
| Database | `127.0.0.1:3306/femalefitta` | same |
| Midtrans/JNE | Sandbox/Mock configuration retained; not invoked | same |

## Machine and software configuration

| Attribute | Value |
|---|---|
| Host | `LENOVO_LOQ` |
| OS | Microsoft Windows NT `10.0.26200.0`, 64-bit |
| Processor identifier | Intel64 Family 6 Model 191 Stepping 2, GenuineIntel |
| Logical processors visible to runtime | 16 |
| Memory | `NOT_CAPTURED_PERMISSION_NOT_GRANTED` |
| PowerShell | 5.1.26100.8655 |
| Go | `go1.25.0 windows/amd64` |
| Database server | MySQL Community Server 8.4.3 |
| Time zone | SE Asia Standard Time |
| Network | local loopback only; no external payment/shipping request |

## Database state control

The five owned-table counts and checksums were identical before and after each condition:

| Table | Row count | Checksum |
|---|---:|---:|
| `craft` | 57 | 365074268 |
| `craft_gambar` | 251 | 844287339 |
| `master_kategori_craft` | 5 | 2647918346 |
| `master_size` | 47 | 3968743958 |
| `craft_size` | 210 | 3313806806 |

Additional controls for both conditions:

- active Craft list returned 47 rows;
- Craft fixture ID 67, Category ID 1, and an active Master Size were reused;
- orphan Craft, Craft Image, and Craft Size rows before/after: 0;
- negative-stock rows before/after: 0;
- Phase 07 fixture rows after cleanup: 0;
- the admin token set was restored to its pre-test snapshot after login.

The database contained 251 Craft image metadata rows whose referenced files were already absent from the local media directory. This condition was identical before and after both runs and is reported as a baseline media-integrity limitation, not a migration regression.

## Frozen workload execution

| Workload | Warm-up | Retained repetitions |
|---|---:|---:|
| Category list | 3 discarded | 30 |
| Craft list | 3 discarded | 30 |
| Craft detail ID 67 | 3 discarded | 30 |
| Create/Upload/Size/Update/Detail/Delete disposable lifecycle | none | 10 complete repetitions per operation |

Each version therefore produced 159 raw runtime rows: 9 labelled warm-up rows plus 150 retained measurement rows. Percentiles use the nearest-rank rule. No result, outlier, or failure was removed. Raw evidence fingerprints:

- Monolith JSON: `92FEEA7A8665EAEAF897974AD761CAFEE4BBDC635891F4999031F27113A8EF0E`;
- Migrated JSON: `341CF8A84A94C7B782FA55256917FBEB769FF1DA1426D5AEDD0A06D541069D5D`.

`EVALUATION_ENVIRONMENT: FROZEN_AND_REPRODUCIBLE_WITH_DECLARED_MACHINE_METADATA_GAP`
