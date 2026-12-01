# TLA and Treasury: deployed code reconstruction and migration history

Checked 16 November 2026. “Since October 1” means **1 October 2026, 00:00 UTC**.
This is a binary and migration-history review, not a complete security audit.

## Answer

**TLA changed after the cutoff; Treasury did not.** All four TLA asset-staking
contracts were migrated twice on 3 October 2026. Other identified TLA components
have no code migrations after the cutoff. Treasury last migrated on
10 November 2024, to code 3347.

| Component | Current code | Most recent code event (UTC) | Since 1 October 2026? |
|---|---:|---|---|
| Phoenix Treasury | 3347 | 10 November 2024, 13:38:36 | No |
| TLA shared registry | 3121 | 9 August 2024, 08:40:53 — initial deployment | No |
| TLA asset gauge | 3436 | 27 December 2024, 15:41:30 | No |
| TLA asset staking: bluechip, project, single, stable | 4038 | 3 October 2026, 02:19:17 | **Yes, two migrations per contract** |
| TLA bribe manager | 3494 | 27 January 2025, 08:23:22 | No |
| TLA Alliance connectors: bluechip, project, stable | 3120 | 9 August 2024 — initial deployments | No |
| TLA Alliance connector: single | 3120 | 7 October 2024, 13:41:08 — initial deployment | No |
| TLA voting escrow | 3694 | 17 August 2025, 13:33:44 | No |
| TLA zapper | 3845 | 20 April 2026, 09:56:26 | No |

“Not migrated” does not mean “unchanged in every respect.” Executed configuration,
registry-list, fee, ownership or admin changes can alter control or operation
without changing the code ID. This review does not enumerate all such executions.
Code IDs identify immutable uploaded bytecode; migration changes which code a
contract address uses. A migration to the same code ID can also run migration
logic; no such post-cutoff event appears in the checked histories.

The scope is 14 named contracts: Treasury plus 13 TLA infrastructure instances
from the earlier registry-based inventory. The Board DAO appearing as whitelist
controller is not classified as TLA application bytecode. ampLUNA hub/bridge,
Creda, other application products and unenumerated contracts are outside this
migration table. The page's broader 27-contract register is a different scope.

## October transactions

Both were successful batches signed by the ERIS upgrade address
`terra1q0vny4wx2pfteh9zq323wh48c654xacpfq5tew`, containing four
`MsgMigrateContract` messages with empty `{}` migration payloads:

| UTC | Block | Change on each of four staking contracts | Transaction |
|---|---:|---|---|
| 3 October 2026, 02:14:58 | 23112015 | 4033 → 4037 | [D5111F8A…](https://chainsco.pe/terra2/tx/D5111F8A8519102A8CB324352513ABC377C0D82D9DEEDAF7FB5355566D7E7A4C) |
| 3 October 2026, 02:19:17 | 23112060 | 4037 → 4038 | [BB874B99…](https://chainsco.pe/terra2/tx/BB874B99728FDB9401DFD9FEF22B0D06C72E1C7D8E82A35029FACA40FDB88560) |

The node's transaction timestamps are second-resolution; block headers retain
nanoseconds. The two migrations were approximately four minutes nineteen seconds
apart. The prior staking migration, 3585 → 4033, occurred on 22 September 2026 at
10:13:51 UTC ([8EDB8C89…](https://chainsco.pe/terra2/tx/8EDB8C8956B7BEB632A25E3F6BE7B452A035FEF752DB846657E4AC0E3E84A4DC)).

These transactions establish execution by that address, not who physically held
the key, whether off-chain approvals existed, intent, or any misuse of funds.

## Treasury history

- **7 October 2024, 11:35:59 UTC:** instantiated as code **3222**, block 12398038.
- **7 October 2024, 13:32:46 UTC:** migrated to **3223**, block 12399144.
- **10 November 2024, 13:38:36 UTC:** migrated to **3347**, block 12893378,
  [transaction 3249921D…](https://chainsco.pe/terra2/tx/3249921D1F2F79E7AED5DBFE70413395BC4EF7B13BC7216C2A736665B85A190A).
- **No subsequent migration** appears in the complete histories returned by both
  queried nodes. Current contract information also reports code 3347.

The 2024 Treasury migration sender was the address ending `2klgzl`, not the
currently recorded migration administrator ending `fq5tew`. Migration history
alone does not give a complete chronology of administrator-address changes.

## What was reconstructed

The original Rust repository is not recovered here. Compilers discard comments,
most local names, project structure and higher-level type information. Public
Wasm bytecode is available even when matching source is unavailable.

Downloaded **11 binaries**: eight current code families (3120, 3121, 3347, 3436,
3494, 3694, 3845, 4038), plus staking predecessors 3585, 4033 and 4037. Their
SHA-256 digests match each download response's on-chain code metadata.

For every binary, `reconstructed/<code-id>/` contains:

- `module.wat`: complete WebAssembly text, including all instructions and data.
- `module.c` and `module.h`: machine-generated C translation using WABT 1.0.42.
- `sections.txt`: imports, exports and other binary section metadata.
- `strings.json`: printable strings with their original binary file offsets.

**All 11 WAT files reassemble to byte-for-byte identical Wasm binaries**, including
all original sections. This is a fidelity check of the low-level reconstruction,
not a proof of safety, a Rust build reproduction or a substitute for maintainable
source. Generated C needs a CosmWasm host/runtime integration to execute; it is
not a drop-in replacement contract. All 11 generated C modules passed Clang
syntax checks; this does not test their runtime behavior. No mainnet transaction
was submitted.

See [RECONSTRUCTION.md](RECONSTRUCTION.md) for recovered message surfaces and the
bounded comparison. Full histories are in [HISTORY.md](HISTORY.md),
[history.csv](history.csv) and [history-dated.json](history-dated.json).

## Evidence quality and limits

- Both HighStakes and PublicNode returned identical current contract metadata and
  complete migration entries for all 14 addresses. Pagination was exhausted.
- The initial nodes pruned older block data. A publicly listed archive at
  `15.204.43.42:1317` supplied all 51 distinct event blocks. Older dates therefore
  rely on that single archive over HTTP, not independent HTTPS corroboration.
- For the September and October 2026 migrations, the archive's block hashes and
  nanosecond timestamps exactly match PublicNode over HTTPS. Successful migration
  transaction responses were preserved from both providers.
- Dates are migration/instantiation dates. They are not necessarily the upload
  dates of the code IDs. Those upload dates were not separately enumerated.
- Current API records are sequential captures, not a single pinned-height
  snapshot or a locally verified chain proof. Read-only captures are timestamped
  and hashed in the manifests. Failures are preserved rather than interpreted as
  absence of history.
- Missing public source does not establish that no private or historical source
  copy exists. Embedded version strings are self-reported software labels.

## Portable evidence bundle

`evidence-bundle.zip` contains the reports, downloaded binaries, reconstructed
modules, capture responses and collection scripts. `SHA256SUMS.txt` covers every
bundled file except itself. The ZIP is excluded from its own contents and manifest.
