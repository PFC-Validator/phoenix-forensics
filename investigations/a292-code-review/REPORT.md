# A292: ampLUNA hub upgrade review

Reviewed 30 October 2026. Scope: proposal A292, deployed code 1257, proposed code 2726, their matching published release binaries, and the associated hub source changes. This is a focused code and behavior review, not a full security audit or an endorsement of execution. No transactions were submitted.

## Conclusion

Code 2726 matches ERIS's published v1.8.0 Terra Amplifier binary byte-for-byte. GitHub records that release and asset as published in March 2024. The deployed code 1257 likewise matches the published v1.5.0 binary. This supports treating A292 as adoption of an existing release; the records do not establish a newly written response to the current governance dispute.

The main changes are allocation of incoming stake toward delegation targets, two unbonding safeguards, and new internal-owner authority to change the hub's batching and expected-unbonding periods. The upgrade does not itself change those settings or transfer ownership. The board controls migration administration; the internal owner remains the ERIS configuration address in the captured state.

The strongest approval question is whether the board intends to enable those additional timing controls while internal ownership remains with ERIS, and what parameter limits and operating policy should apply.

## Binary identity

| Item | Deployed | Proposed |
|---|---|---|
| Chain code ID | 1257 | 2726 |
| Release | v1.5.0-amplifier | v1.8.0-terra-amplifier |
| SHA-256 | `a8a1613c8bbfd3896b9a273db2def08f7f681d08d423b7b7d1025e0856d0fb10` | `97ce00513d6913bc78470f85032854c034e6785967c530f168ed1895cba711a1` |
| Bytes | 578,053 | 558,942 |
| GitHub release publication | 7 March 2023 | 25 March 2024 |
| Exact release-asset match | Yes | Yes |

Sources: [v1.5.0 release](https://github.com/erisprotocol/contracts-terra/releases/tag/v1.5.0-amplifier), [v1.8.0 release](https://github.com/erisprotocol/contracts-terra/releases/tag/v1.8.0-terra-amplifier). Release/asset dates are GitHub metadata, not an independently archived historical attestation. They are not the chain upload dates.

Source commits compared:

- Old: `76461911d953f77b6ed6efefb0a75ce410e71dc4`
- New: `dbcaa4db951f2bec6e239ccf94f25c85f3bed80a`

The binary matches establish identity with publisher release assets. An independent reproducible build from source was not performed. Exact-binary probes below independently test selected behavior relevant to the source comparison.

## Changes

### 1. New owner-controlled timing settings

`UpdateConfig` gains `epoch_period` and `unbond_period`. Both are authorized using the existing internal-owner check. The captured owner is `terra1kefa2zgjn45ctj32d3tje5jdwus7px6n2klgzl`; the board's migration-admin role does not itself satisfy that check.

- `epoch_period` controls scheduling of subsequent unbonding batches; currently 259,200 seconds, or three days.
- `unbond_period` controls the hub's estimated completion time for subsequently submitted batches; currently 1,814,400 seconds, or 21 days.
- Terra's captured staking-module unbonding parameter is separately 1,814,400 seconds. Updating a hub setting does not update that chain parameter.
- The added validation rejects zero. It has no operational minimum, maximum, or check against chain staking parameters beyond the `u64` type. Exact-binary probes accept one second and the maximum `u64` value. Acceptance does not mean later operations would succeed with such values.
- The upgrade itself preserves the current settings. Their effects on scheduling arise when the relevant later operations use them. Existing stored batch timestamps are not automatically rewritten by `update_config`.

Incorrect settings could disrupt batch scheduling, cause failures, or delay withdrawals. This is an operational/authority concern; the review does not establish an intention to misuse it.

Sources: [new update_config](https://github.com/erisprotocol/contracts-terra/blob/dbcaa4db951f2bec6e239ccf94f25c85f3bed80a/contracts/hub/src/execute.rs#L852-L911), [batch scheduling](https://github.com/erisprotocol/contracts-terra/blob/dbcaa4db951f2bec6e239ccf94f25c85f3bed80a/contracts/hub/src/execute.rs#L459-L521), `hub_config.json`, `staking_params.json`, `binary-probes.json`.

### 2. Gauge-mode incoming stake follows target shortfalls

The old gauge-mode path chose the currently delegated validator with the smallest absolute amount. The new path computes target amounts from the saved delegation goal, including the incoming stake, then chooses the largest positive shortfall among validators with existing nonzero delegations.

The entire incoming amount still goes to one selected validator; this is not a proportional split or an automatic full rebalance. Uniform mode retains its smallest-delegation selection. When no delegations exist, the fallback is the first configured validator. Validators with a target but no current nonzero delegation are not introduced by this search when other delegations exist. The target computation can fall back to uniform targets when no saved goal is available.

This affects bonding and reinvestment because both use the selection function. It can change which validator receives the next deposit, without changing the governance vote operator.

Exact-binary example: current delegations A=10, B=90; target shares A=5%, B=95%; incoming amount=10. Code 1257 selects A. Code 2726 selects B. Units in this example are synthetic.

Source: [find_new_delegation](https://github.com/erisprotocol/contracts-terra/blob/dbcaa4db951f2bec6e239ccf94f25c85f3bed80a/contracts/hub/src/execute.rs#L331-L404).

### 3. Reconciliation rejects a large shortfall

After subtracting already-accounted unlocked coins from the liquid balance, v1.8.0 rejects reconciliation when the remainder is less than 80% of the expected matured-unbonding amount, using integer arithmetic. The source comment identifies timing around unlocks as a reason for the check. Rather than immediately accounting for a very large apparent loss, it returns an error.

Exact-binary probes with expected=10 and received=7 show that the old version reconciles the shortfall while the new version rejects it. Both permit reconciliation with received=8 or 10. This does not guarantee the source of the shortfall or prevent smaller shortfalls from being recognized. A genuine large shortfall could also block reconciliation and require an operational recovery decision.

Source: [reconcile](https://github.com/erisprotocol/contracts-terra/blob/dbcaa4db951f2bec6e239ccf94f25c85f3bed80a/contracts/hub/src/execute.rs#L524-L589).

### 4. Undelegation calculation must cover the whole requested amount

The new code returns `ComputeUndelegationsWrong` if the computed undelegations leave any requested amount unallocated. Previously it returned the constructed list without this final check. This is a source-level finding; the special incomplete-allocation failure case was not separately triggered in the binary probes.

Source: [compute_undelegations](https://github.com/erisprotocol/contracts-terra/blob/dbcaa4db951f2bec6e239ccf94f25c85f3bed80a/contracts/hub/src/math.rs#L69-L113).

## Migration, ownership, votes and fees

The proposal contains one Wasm migration, targeting the existing hub and code 2726 with `{}` as its payload. The reviewed migration function only writes the CW2 contract-version record and returns attributes. It does not emit transfer, staking or governance messages. The actual new binary, tested against seeded storage, changed only `contract_info` and emitted no messages.

The source files defining owner/vote-operator authorization and the fee cap are unchanged between the two tags. Selected exact-binary checks confirm:

- The configured owner can update configuration; the board address cannot do so merely because it is the chain-level migration admin.
- A normal governance vote is accepted from the configured prop-gauge operator and rejected from the owner or board address when they are not that operator.
- The owner can set the reward fee to 10%; 11% is rejected in both binaries. The captured fee is 8%, and migration does not change it.
- Owner, fee configuration, vote operator and timing values survive the migration probe unchanged. No automatic vote on 4853 is emitted.

The owner already could change the vote operator, fee settings within the cap, donation settings and delegation strategy in v1.5.0. Those powers are not introduced by A292. These findings do not establish that every possible call path has been audited.

Sources: [migration](https://github.com/erisprotocol/contracts-terra/blob/dbcaa4db951f2bec6e239ccf94f25c85f3bed80a/contracts/hub/src/contract.rs#L202-L213), [governance authorization](https://github.com/erisprotocol/contracts-terra/blob/dbcaa4db951f2bec6e239ccf94f25c85f3bed80a/contracts/hub/src/gov.rs), [fee cap](https://github.com/erisprotocol/contracts-terra/blob/dbcaa4db951f2bec6e239ccf94f25c85f3bed80a/contracts/hub/src/constants.rs), `vote_operator.json`.

## Verification and limits

`probe_wasm.py` executes the downloaded WASM exports with Wasmtime, using synthetic storage and explicit mock host responses. Sixteen scenarios per binary cover migration, owner versus board authorization, zero/one-second/maximum timing values, fee limits, vote authorization, delegation selection and reconciliation at 70%, 80% and 100% receipt. All assertions passed. Results are retained in `binary-probes.json`.

The mock is not a Cosmos SDK execution environment: it does not execute returned messages, model chain gas or test all storage histories. Address validation is stubbed for known/synthetic fixture addresses. It is unsuitable as a general-purpose chain simulator. No claim of a full source-to-binary rebuild, complete dependency review, full audit or exploit absence is made.

To repeat the probes in an isolated environment:

```sh
python3 -m venv .venv
.venv/bin/pip install wasmtime==$(python3 -c 'import json;print(json.load(open("findings.json"))["wasmtime_version"])')
.venv/bin/python probe_wasm.py
```

## Questions for the proposer

1. Confirm that code 2726 is the March 2024 release and include its source commit and checksum in A292.
2. Explain why this release is being adopted now and provide the relevant testing or audit coverage.
3. Confirm whether the internal owner will remain ERIS, and who may authorize changes to the two newly adjustable timing settings.
4. Publish intended timing values, bounds, monitoring and a recovery procedure for reconciliation failures.

The review does not support calling the upgrade a covert vote change or a newly written takeover mechanism. It does support asking for explicit approval of the added owner powers and clearer release documentation.
