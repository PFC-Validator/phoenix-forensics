# Preserve TLA liquidity incentives while removing validator stake and ending PD Treasury Alliance funding

## What the proposal does

- **Terra Liquidity Alliance (TLA).** Stable, Bluechip, Project and Single continue to operate with their existing liquidity incentives, reward weights and gauges. Users can continue to deposit, withdraw and claim rewards. The proposed Terra Core upgrade removes only the Alliance stake these four programs supply to validators.
- **Phoenix Directive (PD) Treasury.** Set the Treasury’s Alliance reward weight and both bounds to zero and disable scheduled weight changes. This ends new Alliance funding for the Treasury. Existing Treasury balances and previously accrued rewards remain subject to their current rules.

## How the TLA change would work

Today the Alliance module uses each TLA asset’s reward weight to size the LUNA it delegates to validators. Those delegations supply consensus power and contribute to the weight of validator governance votes. A Terra Core upgrade would need to separate TLA’s liquidity reward accounting from that validator stake. The upgrade should remove the TLA-supplied validator stake while continuing rewards at the existing incentive settings through the existing gauges. [Alliance rebalance code](https://github.com/phoenix-directive/alliance/blob/v0.4.5/x/alliance/keeper/asset.go#L108-L227) · [Terra governance tally code](https://github.com/phoenix-directive/cosmos-sdk/blob/v0.50.15-terra.0/x/gov/keeper/tally.go#L23-L37)

## Why

The launch terms assigned two powers to ERIS wallets. [Launch terms and wallet assignments](https://github.com/phoenix-directive/docs/blob/7cebbd26048f0e1568a2aed55177090b90788d8b/common_backup/2024-08-12_24385_launching-terra-liquidity-alliance.md#L140-L169)

| ERIS permission | Exact wording | Handover to PD Stewardship |
|---|---|---|
| Owner | “Is allowed to change technical configurations in contracts” | After 3 months |
| Contract Admin | “Is allowed to migrate contracts” | After 1 month |

On November 24, 2026, the ERIS owner wallet used its configuration power to move four registry roles from Stewardship to itself. **The three-month handover applied to that action.** Board motion A305 proposed removing end-of-life assets. It contained no role transfer. We found no board decision extending ERIS’s authority or approving the reassignment. Earlier that day, voters passed proposal 4856, which reaffirmed that “contract administration was to transfer to PD Stewardship after one month and contract ownership after three months.” [Transaction](https://terra-api.polkachu.com/cosmos/tx/v1beta1/txs/C8365D87F99BC1BBA4D0F1B61C4D2DDA87BBB96D6D5500306BF1D0903CA63B8A) · [A305](https://terra-api.polkachu.com/cosmwasm/wasm/v1/contract/terra1660g9mle5kfsq8c0p4k4hgr9ujdyr3m48c22cawy0akr98rmwksqehqnup/smart/eyJwcm9wb3NhbCI6eyJwcm9wb3NhbF9pZCI6MzA1fX0=) · [4856, §3](https://terra-api.polkachu.com/cosmos/gov/v1/proposals/4856)

## What a YES vote means

**YES approves the Phoenix Directive Treasury reward-weight change and directs removal of TLA-supplied validator stake while preserving TLA liquidity incentives.** YES also authorizes Terra Core maintainers to rectify issues with TLA and the Phoenix Directive (PD) through a validator-adopted software update, including the issues raised in proposals [4855](https://terra-api.polkachu.com/cosmos/gov/v1/proposals/4855), [4856](https://terra-api.polkachu.com/cosmos/gov/v1/proposals/4856), and [4857](https://terra-api.polkachu.com/cosmos/gov/v1/proposals/4857).

## Proposed Treasury message

This JSON contains the Phoenix Directive Treasury update. The TLA staking change requires a separate, validator-adopted software release. [View the JSON attachment](https://gist.github.com/PFC-developer/4114b6c19bf03dfcec9668340c35e57f#file-alliance-messages-json).

<details>
<summary>Show the proposed Treasury message</summary>

```json
{
  "messages": [
    {
      "@type": "/alliance.alliance.MsgUpdateAlliance",
      "authority": "terra10d07y265gmmuvt4z0w9aw880jnsr700juxf95n",
      "denom": "factory/terra16st8yfprkdl06kccktshd3p2vccq93xcn9mkhjl8s4jumyjtd4kqye0me5/vt",
      "reward_weight": "0.000000000000000000",
      "take_rate": "0.000000000000000000",
      "reward_change_rate": "1.000000000000000000",
      "reward_change_interval": "0s",
      "reward_weight_range": {
        "min": "0.000000000000000000",
        "max": "0.000000000000000000"
      }
    }
  ]
}
```

</details>
