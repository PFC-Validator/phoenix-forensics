# Source and provenance

- **Artifact:** `data/eris_usage/hub_direct_transactions.jsonl`
- **SHA-256:** `cf262137f2a22c09438398741d59e6b6f24fc2a528c97ff35964a9eec1bf22a1`
- **Timestamp basis:** No original acquisition timestamp established; file mtime is not used as acquisition evidence.
- **Classification:** Derived dataset
- **Acquisition / transformation:** Local transformation using `analysis/rebuild_eris_hub_cohorts.py`.
- **Transformation:** `analysis/rebuild_eris_hub_cohorts.py`

## Immediate source(s)

- data/eris_usage/hub_fcd_capture.json
- data/leads/queries/hub_contract_current.json

## Upstream original source(s)

- data/eris_usage/hub_fcd_capture.json
- data/leads/queries/hub_contract_current.json

## Scope, limits, and notes

Successful transactions with direct hub execute messages from 20-byte Terra addresses. The capture manifest lists every public FCD page request.

This sidecar records provenance only. It does not independently validate every assertion in the artifact.
