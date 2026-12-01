# Source and provenance

- **Artifact:** `data/treasury/otc_20261201/offers.csv`
- **SHA-256:** `0f0dcc12f68893cd4b33ffef2f7165caaf20745b7700f1d2260e536ffbfa192a`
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
