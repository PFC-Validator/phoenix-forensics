# Source and provenance

- **Artifact:** `data/eris_usage/hub_direct_cohorts.json`
- **SHA-256:** `f627da551a05ff825afa04d931a8fe260d0ac79063a31c2dd0d97655b65a3642`
- **Timestamp basis:** No original acquisition timestamp established; file mtime is not used as acquisition evidence.
- **Classification:** Derived dataset
- **Acquisition / transformation:** Local transformation using `analysis/rebuild_eris_hub_cohorts.py`.
- **Transformation:** `analysis/rebuild_eris_hub_cohorts.py`

## Immediate source(s)

- data/eris_usage/hub_direct_transactions.jsonl
- data/eris_usage/hub_fcd_capture.json

## Upstream original source(s)

- data/eris_usage/hub_direct_transactions.jsonl
- data/eris_usage/hub_fcd_capture.json

## Scope, limits, and notes

UTC cohorts from each sender address’s earliest retained execution. Scope is the Eris staking hub through the frozen FCD cutoff.

This sidecar records provenance only. It does not independently validate every assertion in the artifact.
