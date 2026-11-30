# Source and provenance

- **Artifact:** `data/eris_usage/source_coverage.json`
- **SHA-256:** `614f2cf13afb4fe86ec81886c13f74e64270be759d4ea97b72aaf5b9cc84d36e`
- **Timestamp basis:** No original acquisition timestamp established; file mtime is not used as acquisition evidence.
- **Classification:** Source discovery and coverage checks
- **Acquisition / transformation:** Read-only GitHub and public chain API queries summarized to record observed coverage.

## Immediate source(s)

- https://gist.github.com/Cordtus/51473a22df5c22a2536559595f8bc651/e212eb9c6f631e5bd3d64e9c36aaaa83826b1494
- https://apis.mintscan.io/v1/terra/accounts/terra10788fkzah89xrdm27zkj5yvhj9x3494lxawzm5qq3vvxcqz2yzaqyd3enk/transactions?take=20
- https://phoenix-fcd.terra.dev/v1/txs?limit=10
- https://terra-rpc.publicnode.com/status
- https://terra2.tdrsys.com/cosmos/tx/v1beta1/txs?query=wasm._contract_address%3D%27terra10788fkzah89xrdm27zkj5yvhj9x3494lxawzm5qq3vvxcqz2yzaqyd3enk%27&limit=1&page=1&order_by=ORDER_BY_ASC
- https://terra-rpc.publicnode.com/tx_search?query=%22wasm._contract_address%3D%27terra10788fkzah89xrdm27zkj5yvhj9x3494lxawzm5qq3vvxcqz2yzaqyd3enk%27%22&per_page=1&order_by=%22asc%22
- https://terra-rpc.publicnode.com/tx_search?query=%22execute._contract_address%3D%27terra10788fkzah89xrdm27zkj5yvhj9x3494lxawzm5qq3vvxcqz2yzaqyd3enk%27%22&per_page=1&order_by=%22asc%22
- https://terra-rpc.publicnode.com/tx_search?query=%22wasm._contract_address%3D%27terra10788fkzah89xrdm27zkj5yvhj9x3494lxawzm5qq3vvxcqz2yzaqyd3enk%27+AND+tx.height+%3E+13737879+AND+tx.height+%3C+21579035%22&per_page=1&order_by=%22asc%22
- https://terra-rpc.publicnode.com/tx_search?query=%22execute._contract_address%3D%27terra10788fkzah89xrdm27zkj5yvhj9x3494lxawzm5qq3vvxcqz2yzaqyd3enk%27+AND+tx.height+%3E+13737879+AND+tx.height+%3C+21579035%22&per_page=1&order_by=%22asc%22

## Upstream original source(s)

- https://gist.github.com/Cordtus/51473a22df5c22a2536559595f8bc651/e212eb9c6f631e5bd3d64e9c36aaaa83826b1494
- https://apis.mintscan.io/v1/terra/accounts/terra10788fkzah89xrdm27zkj5yvhj9x3494lxawzm5qq3vvxcqz2yzaqyd3enk/transactions?take=20
- https://phoenix-fcd.terra.dev/v1/txs?limit=10
- https://terra-rpc.publicnode.com/status
- https://terra2.tdrsys.com/cosmos/tx/v1beta1/txs?query=wasm._contract_address%3D%27terra10788fkzah89xrdm27zkj5yvhj9x3494lxawzm5qq3vvxcqz2yzaqyd3enk%27&limit=1&page=1&order_by=ORDER_BY_ASC
- https://terra-rpc.publicnode.com/tx_search?query=%22wasm._contract_address%3D%27terra10788fkzah89xrdm27zkj5yvhj9x3494lxawzm5qq3vvxcqz2yzaqyd3enk%27%22&per_page=1&order_by=%22asc%22
- https://terra-rpc.publicnode.com/tx_search?query=%22execute._contract_address%3D%27terra10788fkzah89xrdm27zkj5yvhj9x3494lxawzm5qq3vvxcqz2yzaqyd3enk%27%22&per_page=1&order_by=%22asc%22
- https://terra-rpc.publicnode.com/tx_search?query=%22wasm._contract_address%3D%27terra10788fkzah89xrdm27zkj5yvhj9x3494lxawzm5qq3vvxcqz2yzaqyd3enk%27+AND+tx.height+%3E+13737879+AND+tx.height+%3C+21579035%22&per_page=1&order_by=%22asc%22
- https://terra-rpc.publicnode.com/tx_search?query=%22execute._contract_address%3D%27terra10788fkzah89xrdm27zkj5yvhj9x3494lxawzm5qq3vvxcqz2yzaqyd3enk%27+AND+tx.height+%3E+13737879+AND+tx.height+%3C+21579035%22&per_page=1&order_by=%22asc%22

## Scope, limits, and notes

Checked on 2026-11-30. Provider index coverage and availability can change.

This sidecar records provenance only. It does not independently validate every assertion in the artifact.
