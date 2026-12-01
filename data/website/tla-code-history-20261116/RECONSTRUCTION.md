# Recovered code and bounded interpretation

## Levels of confidence

1. **Exact artifact:** downloaded Wasm, SHA-256, assembly and C translations.
2. **Direct binary observation:** exports, embedded strings, instruction changes.
3. **Interpretation:** likely business meaning of messages, requiring call-path
   and runtime tests before treating it as verified security behavior.

This document does not present guessed Rust as recovered original source.
The complete executable logic is available as WebAssembly text; generated C is
also provided. That is a real low-level reconstruction, but not a restored
maintainable Rust project or a certified migration target.

## Recovered components and message surfaces

These names are present in the embedded message/type strings. This table is a
navigation guide into the reconstructed modules, not a validated JSON schema or
an assertion that any caller can execute every operation. Shared-library strings
can describe outbound messages, so strings alone are not proof of an exposed
entrypoint. Named families below were selected from each module's own message
and event strings.

| Code | Embedded identity | Identified operations / queries |
|---|---|---|
| 3121 | `ve3-global-config1.0.0` | Set/clear role addresses and lists; update ownership; query owner, address, addresses, all addresses, address list. Ownership strings include transfer, accept, renounce and expiry handling. |
| 3120 | `ve3-connector-alliance1.0.0` | Alliance delegation/undelegation/redelegation, claim rewards, validator operations; config/state/validator queries. |
| 3436 | `ve3-asset-gauge1.7.0` | User/gauge voting information, distributions, pending rebase and participation information. |
| 3494 | `ve3-bribe-manager1.8.1` | Add/withdraw/claim bribes, whitelist/remove assets, update configuration. |
| 3694 | `ve3-voting-escrow1.9.3` | Create/merge/split/migrate locks, extend locks, permanent locks/unlock, withdraw, blacklist/configuration updates and NFT operations. |
| 3845 | `ve3-zapper1.9.8` | Create/withdraw liquidity, swap, zap, configuration and callbacks. |
| 4038 | `ve3-asset-staking1.9.10` | Stake/unstake, claim rewards, asset whitelist/removal/configuration, reward distributions, incentive blacklist, take-rate and bribe distribution, callbacks and staker queries. |
| 3347 | Phoenix Treasury message namespace `msgs_phoenix_treasury` | Configuration/veto changes; action cancellation/veto/claim; milestones; DCA/OTC execution; rewards and Alliance delegation operations. |

The actual export list and presence/absence of `sudo` are in
`reconstruction-verification.json`. Source-level permission checks and economic
invariants are not certified by seeing these message names. Generic strings such
as `update_admin` or `BankMsg.send` do not establish unrestricted call privileges.

## The October staking revisions

| Code | Embedded staking version | Deployed to four staking contracts |
|---|---|---|
| 3585 | 1.8.2 | 13 April 2025 |
| 4033 | 1.9.9 | 22 September 2026 |
| 4037 | 1.9.10 | 3 October 2026, 02:14:58 UTC |
| 4038 | 1.9.10 | 3 October 2026, 02:19:17 UTC |

### 4037 → 4038: a concrete registry lookup change

Both versions use function 110 for a registry-list lookup and address comparison.
At memory offset 1050274, code 4037 carries `ASSET_STAKING_BLACKLIST` (23 bytes)
and code 4038 carries `ASSET_STAKING_FIX` (17 bytes). The five small integer
changes in the aligned instruction streams are the corresponding 23 → 17 string
allocation/copy-length values in function 110. Other aligned instruction changes
are relocated linear-memory addresses; data segments also shift.

This is supported by the full WAT diff, extracted function bodies, and
`staking-4037-to-4038-instruction-summary.json`. That summary intentionally
excludes constants in the data-address range; it is not a formal semantic
comparison of every relocated pointer or data word.

The observable lookup change can be written, without inventing a full Rust
implementation, as:

```text
before: registry.address_list("ASSET_STAKING_BLACKLIST")
after:  registry.address_list("ASSET_STAKING_FIX")
```

Function 110 compares an address with the returned list and contains different
result paths for membership and non-membership. It is referenced from the execute
entrypoint and another internal function. The surrounding operations and user
impact still need controlled execution tests. The name `FIX` is not evidence
that the change was harmless, necessary, malicious or economically effective.

Current read-only smart queries confirm the registry accepts the string-shaped
message `{"address_list":"ASSET_STAKING_FIX"}` and returns `{"data":[]}`.
The old key returns “Not found.” These are **current** observations, not the list
contents on 3 October. An empty current list does not prove it was always empty.

### 4033 → 4037: larger revision

The embedded version changes from 1.9.9 to 1.9.10. The binaries differ in size,
function layout, instructions and data; the new registry-list string appears.
No complete behavioral attribution of this larger change is claimed here.

### What further reconstruction would require

A maintainable, reviewable replacement needs named Rust modules/types, recovered
storage keys and layouts, tested authorization paths, reward-accounting
invariants, realistic state fixtures and a migration preserving existing claims.
The recovered assembly supplies the exact program to study; it does not provide
those tests or certify an equivalent replacement. None is proposed for deployment
by this research capture.
