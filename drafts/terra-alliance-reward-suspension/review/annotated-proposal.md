# Suspend Terra Alliance Rewards

## What the proposal does

End new chain-funded rewards for every Terra Alliance asset except TLA Stable. Fix Stable’s weight at **0.01** and delist AllianceNFT. [Governance messages](#file-02-alliance-messages-review-json)

Z>>> R1, R2 and R6. The first message is blocked. Explain the separate program cuts, Stable exception and duration. <<<Z

## Why

**The grants gave ERIS no authority to retain contract administration beyond one month.** They funded development, auditing and specific liquidity deployments. The launch terms say “Contract Admin will be transferred to PD Stewardship after 1 month.” Configuration ownership had its own deadline. “Ownership transferred to PD Stewardship after 3 months.” The grants extended neither deadline. [Development grant](https://terra-api.polkachu.com/cosmos/gov/v1/proposals/4813) · [Board allocation](https://dao.phoenix.money/dao/terra1k8ug6dkzntczfzn76wsh24tdjmx944yj6mk063wum7n20cwd7lxq4lppjg/proposals/A223) · [Handover terms](https://github.com/phoenix-directive/docs/blob/7cebbd26048f0e1568a2aed55177090b90788d8b/common_backup/2024-08-12_24385_launching-terra-liquidity-alliance.md#L140-L169)

Z>>> R3. The three-month commitment applies to configuration ownership. <<<Z

On November 24, 2026, the ERIS wallet reassigned four TLA registry roles from Stewardship to itself. We found no board approval for that transfer. [On-chain transaction](https://terra-api.polkachu.com/cosmos/tx/v1beta1/txs/C8365D87F99BC1BBA4D0F1B61C4D2DDA87BBB96D6D5500306BF1D0903CA63B8A)

Z>>> R5. A305 provides an operational explanation for the asset removals, while containing no role transfer. <<<Z

## What a YES vote means

**YES approves the reward changes and authorizes Terra Core maintainers to implement them through a validator-adopted software update if needed.** YES also authorizes that update to return the four registry roles, configuration ownership and contract migration authority to the Phoenix Directive Stewardship multisig.

Z>>> R4. The batch includes no software upgrade or registry transfer. <<<Z
