# TLA and Treasury: permission changes and retained authority

Checked 16 November 2026. Cutoff: 1 October 2026, 00:00 UTC.
This is a focused authorization review of deployed binaries and selected chain
transactions. It is not a full security audit or a mainnet execution test.

## Principal finding: October added an owner-controlled user restriction

**The October staking upgrade added a practical ability for the shared registry
owner to block a listed user's staking, unstaking and reward claims.**

The exact downloaded code 4033, 4037 and 4038 binaries were executed in an offline
host. A synthetic native-asset position was created through each contract's own
instantiate, whitelist and stake entrypoints. Tests then changed only the list
membership and called the real execute entrypoints on fresh copies of that state.

| Operation by test user | Code 4033, user listed | Code 4037, matching list | Code 4038, matching list |
|---|---|---|---|
| Stake native asset | Succeeds | Fails | Fails |
| Unstake existing position | Returns withdrawal message | Fails | Fails |
| Claim one asset's rewards | Succeeds | Fails | Fails |
| Claim multiple assets' rewards | Succeeds | Fails | Fails |
| Unstake to a different recipient | Returns withdrawal message | Fails | Fails |

Empty-list and other-user-listed controls succeed in all three versions. The
sample reward balance is zero; the test establishes that the authorization gate
blocks the claim entrypoint, not a measured amount of lost rewards. Returned bank
messages are inspected, not dispatched.

Code 4037 reads `ASSET_STAKING_BLACKLIST`; code 4038 reads `ASSET_STAKING_FIX`.
The blocked paths return `Cannot Sub with 8734 and 19472`. This is a real execution
result, not an inference from the list's name. This finding supersedes the earlier
reconstruction report's statement that the surrounding behavior had not yet been
tested. It does not establish why the restriction was introduced.

Both October binaries label themselves 1.9.10. The preceding 4033 labels itself
1.9.9. All four identified staking pools migrated through these code IDs on
3 October, as established in the separate migration-history capture.

## Actual list changes since the cutoff

Each transaction below succeeded and directly called the registry's
`set_addresses` operation from configuration-owner address
`terra1kefa2zgjn45ctj32d3tje5jdwus7px6n2klgzl`. Its `addresses` array was empty;
the change was to `lists`. No Board execution is present in these transactions.
That does not establish whether off-chain consultation or approval existed.

| Time, UTC | On-chain change | Transaction |
|---|---|---|
| 3 October 02:14:58 | Four staking contracts migrate 4033 → 4037 | [D5111F8A…](https://chainsco.pe/terra2/tx/D5111F8A8519102A8CB324352513ABC377C0D82D9DEEDAF7FB5355566D7E7A4C) |
| 3 October 02:17:58 | Set FIX list to address ending `f6aywp` | [7545CEEB…](https://chainsco.pe/terra2/tx/7545CEEB62C382CAFBB018BD7BD9A60A37772929182D5804140AAC0A54CA3650) |
| 3 October 02:19:17 | Four staking contracts migrate 4037 → 4038, which reads FIX | [BB874B99…](https://chainsco.pe/terra2/tx/BB874B99728FDB9401DFD9FEF22B0D06C72E1C7D8E82A35029FACA40FDB88560) |
| 3 October 02:21:42 | Replace FIX list's sole member with address ending `7fstvz` | [5E62BA4B…](https://chainsco.pe/terra2/tx/5E62BA4B9B02940D22154FDB1B521D6D02DE93A56BB17671A4E53DC2FD733DAE) |
| 18 October 15:14:14 | Clear FIX list to `[]` | [EDC654FA…](https://chainsco.pe/terra2/tx/EDC654FA72CA8BA3921596AD93648C55DA676BCDD427FE1475DA3B853CA56230) |

The current list is empty. The ability to populate it remains in deployed code
and registry ownership. This review does not establish that either historical
listed account held a particular position or attempted a withdrawal, quantify
affected balances, identify the holders, or determine the reason for selection.

## Authority matrix: what can and cannot be changed

| Authority | Verified capability or boundary | Consequence |
|---|---|---|
| Registry owner, currently ERIS configuration address ending `2klgzl` | Exact registry code 3121 accepts replacement of `PDT_CONTROLLER`, `PDT_CONFIG_OWNER`, `DELEGATION_CONTROLLER`, `ASSET_WHITELIST_CONTROLLER`, `TAKE_RECIPIENT`, and the FIX list. No approval messages are returned. Board, upgrade-admin, governance and ordinary-user senders are rejected for these same owner operations. | Board operating roles are subordinate to the registry owner, which can reassign them without an in-contract Board vote. These are pre-existing owner capabilities; the October staking change gives list membership the newly tested user-blocking effect. |
| TLA whitelist controller, currently Board | Staking code 4038 uses the registry role. After executing an owner-authorized role reassignment in the offline registry, the new holder can whitelist an asset and the Board is rejected. | The registry role is an effective authorization dependency, not merely a label. |
| Treasury `PDT_CONFIG_OWNER`, currently ERIS configuration address | Code 3347 permits this role to remove an oracle entry. Other tested senders are rejected. The decoded `update_config` accepts oracle additions/removals, not arbitrary `global_config_addr` replacement. | A material configuration power exists. This review does not demonstrate a price-manipulation or veto-threshold bypass and makes no such claim. |
| Treasury veto owner, currently native governance | Code 3347 permits the governance address to replace `vetos` with an empty list. Owner, Board, upgrade-admin and ordinary-user senders are rejected for this ordinary execute operation. | The direct veto-setting boundary is enforced in the tested current binary. Being registry owner does not itself permit changing these veto settings through this entrypoint. |
| Chain-level migration admin, currently ERIS upgrade address ending `fq5tew` | Can replace the deployed code through the chain's migration mechanism; October transactions show actual use on all four staking pools. | Current in-contract permission checks and veto rules are not independent constraints on the party able to replace that code. This is the code-upgrade trust boundary, not a demonstrated unprivileged exploit. |
| Native Terra governance | The earlier pinned chain-source review identifies privileged administrator reassignment and migration routes. Ordinary execute retains application checks. None of the 11 downloaded modules exports `sudo`. | Recovery must name the affected authority layers. Direct sudo cannot invoke a missing entrypoint; administrator reassignment alone leaves internal owner/list permissions intact. |

## Treasury changes during the period

Treasury code remains 3347, last migrated in November 2024. The archive's indexed
Treasury-contract search returns 27 transactions from the search start at block
23000000 (25 September 2026), of which 26 are on or after 1 October. Their emitted
Treasury actions include setup, claims, milestone updates, rewards and OTC
execution; none is `pdt/update_config` or `pdt/update_veto_config`.

This is a bounded negative result from that node's transaction index. It is not a
full historical state proof, a reconstruction of all possible governance-module
state changes, or proof that no permissions elsewhere changed. A broad owner
transaction search failed the node's response-size limit and is preserved as a
failure, not treated as an empty result. The successful targeted registry search
returns three transactions, all recorded above; its total equals returned count.

## Governance implications

The concrete issue is the combination of code-upgrade power and ownership of a
registry on which user access and Board operating powers depend. Handing over
only operating roles cannot give the Board durable control when another owner
can replace those roles. An empty restriction list does not remove that authority.

If governance intends to remove these unilateral powers, a transition needs to
cover migration administration, registry ownership, delegated role holders and
the rules for restricting users. Changing the authorized holder may be possible
through existing transfer mechanisms. Adding a timelock, separate approvals,
expiry, appeal process or a guaranteed exit path requires checking the existing
implementation and, where absent, reviewed replacement code and compatible state
migration. The October findings do not themselves establish what remedy has been
approved or whether any historical action violated an agreement.

## Reproduction, evidence quality and limits

Run `node data/website/permission-review-20261116/test-permissions.mjs` from the
repository root. The saved result contains **81 passing authorization and
differential cases**, complete inputs, responses, storage writes and external
queries. Exact binary SHA-256 digests are recorded in the result. Binaries reside
in the adjacent `tla-code-history-20261116/codes/` directory.

The offline host follows the CosmWasm Region/storage/query ABI documented in
[the official v1.5.5 imports source](https://github.com/CosmWasm/cosmwasm/blob/v1.5.5/packages/std/src/imports.rs).
It has no networking or transaction submission. It uses captured registry state,
captured Treasury configuration and synthetic staking state. Address validation
is simplified for supplied public Terra addresses; gas, signatures, chain-level
authority and outgoing message execution are not modeled. Unsupported host
operations and unexpected external queries fail rather than silently succeeding.
This is stronger than string inspection but is not a full Terra fork simulation.

The three historical registry transaction payloads, success codes, heights and
timestamps match between the HTTP archive and PublicNode over HTTPS. Full current
registry state matches between PublicNode and HighStakes, with no next page.
Collection timestamps, URLs and hashes are retained in the capture manifests.
The cutoff block date relies on the single archive. No broader assertion of
exhaustive transaction-index completeness or cryptographic state-proof validation
is made. No mainnet operation was executed by this review.
