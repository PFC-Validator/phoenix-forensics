# Source and provenance

- **Artifact:** `data/treasury/otc_20261201/candles.csv`
- **SHA-256:** `cab3ed865458733d6ccdfa2d0a1b58ba49fd4c2ff8b275aa6e6ecfcb9ba94f92`
- **Timestamp basis:** No original acquisition timestamp established; file mtime is not used as acquisition evidence.
- **Classification:** Derived dataset
- **Acquisition / transformation:** Derived from the retained source records. See the supplement README for field definitions, selection rules and full-precision calculations.

## Immediate source(s)

- data/treasury/otc_20261201/source_records.json.gz

## Upstream original source(s)

- https://data-api.binance.vision/api/v3/klines

## Scope, limits, and notes

Verified offline by analysis/verify_treasury_otc.py. The cutoff is phoenix-1 height 24,001,772.

This sidecar records provenance only. It does not independently validate every assertion in the artifact.
