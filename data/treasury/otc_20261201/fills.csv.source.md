# Source and provenance

- **Artifact:** `data/treasury/otc_20261201/fills.csv`
- **SHA-256:** `c9db06f06e53c675ce18e2fecba17d13db4b581ca8f7329ac8a73d8ecd23153e`
- **Timestamp basis:** No original acquisition timestamp established; file mtime is not used as acquisition evidence.
- **Classification:** Derived dataset
- **Acquisition / transformation:** Derived from the retained source records. See the supplement README for field definitions, selection rules and full-precision calculations.

## Immediate source(s)

- data/treasury/otc_20261201/source_records.json.gz

## Upstream original source(s)

- http://15.204.43.42:26657
- http://15.204.43.42:1317
- https://data-api.binance.vision/api/v3/klines

## Scope, limits, and notes

Verified offline by analysis/verify_treasury_otc.py. The cutoff is phoenix-1 height 24,001,772.

This sidecar records provenance only. It does not independently validate every assertion in the artifact.
