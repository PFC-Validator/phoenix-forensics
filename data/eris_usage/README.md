# Eris usage and wallet cohorts

The usage figures cover 121 selected contracts on Terra `phoenix-1` from 30 May 2022 through 25 October 2026. The study counts each eligible address in the year it first appeared in its dataset. The first and last years are partial. [Pinned usage metrics](https://gist.github.com/Cordtus/51473a22df5c22a2536559595f8bc651/5e9f1113369f667b82cf9ffd5b242502609cd155#file-03_usage_metrics-md)

## Reported first-seen addresses

| Year | All | Excluding associated addresses |
|---|---:|---:|
| 2022 | 505 | 494 |
| 2023 | 1,427 | 1,424 |
| 2024 | 1,380 | 1,350 |
| 2025 | 250 | 234 |
| 2026 through 25 Oct | 166 | 151 |
| Total | 3,728 | 3,653 |

The two largest cohorts in both columns are 2023 and 2024. Together they account for 75.3% of all reported first appearances. The source prose names 2024 and 2025. The source also reports 624 first appearances in January 2024. [Pinned annual and monthly figures](https://gist.githubusercontent.com/Cordtus/51473a22df5c22a2536559595f8bc651/raw/db4af912529971a1f41a0d1aa0c6f5118c730af0/03_usage_metrics.md)

[Reported usage data](reported_usage.json) also records the annual priced flows, headline metrics and published rankings. The associated-address exclusion removes 75 observed addresses and 58.2% of priced inflows. The study defines the associated set broadly enough to include ordinary financial counterparties. In the separate 30 November funding graph, top-100 wallets in the strict operational funding group account for 11.4% of total reported priced inflow. The reported total inflow is $1 above the sum of the displayed annual rows. Both figures are retained. [Usage methodology](https://gist.githubusercontent.com/Cordtus/51473a22df5c22a2536559595f8bc651/raw/db4af912529971a1f41a0d1aa0c6f5118c730af0/03_usage_metrics.md), [Funding-graph comparison](https://gist.githubusercontent.com/Cordtus/51473a22df5c22a2536559595f8bc651/raw/15ef1a2690b2e6902b18ab2ad0a42c34148a785e/10_associated_wallets.md)

## Reconstructed staking-hub cohort

The independent series counts an address once, at its first successful top-level execute message to the Eris Liquid Staking Hub in the frozen Terra FCD account index. The calculation uses UTC dates, includes automation senders, and excludes nested calls and addresses that appear only as transfer counterparties. The archive spans the hub’s instantiation through the 7 January 2025 freeze. This series measures direct hub execution and has a narrower scope than the reported cohort.

| Year | First direct hub execution |
|---|---:|
| 2022 from 30 May | 381 |
| 2023 | 805 |
| 2024 | 344 |
| 2025 through 7 Jan | 6 |
| Total | 1,536 |

The crawl reached the hub’s creation block (31,819). Across 12,727 indexed transactions, 7,574 met the direct-execution rule. January 2024 contributed 78 first-time hub senders under this definition.

- [Reconstructed annual and monthly counts](hub_direct_cohorts.json)
- [Transaction hashes, block heights, times and senders](hub_direct_transactions.jsonl)
- [FCD request URLs, response fingerprints and page counts](hub_fcd_capture.json)
- [Existing audit record identifying the hub and its creation height](../leads/queries/hub_contract_current.json)

The [source coverage checks](source_coverage.json) record the unavailable contract roster, wallet totals and funding classifications. Terra FCD ends on 7 January 2025, the checked public RPC and LCD indexes expose later windows, and the Mintscan history endpoint requires authorization. Full replication needs complete transaction histories for the original roster, the keeper exclusions and account eligibility rules, and the original association set or data to reconstruct it. Replicating priced flows also needs the asset and price inputs. [Published source methodology](https://gist.githubusercontent.com/Cordtus/51473a22df5c22a2536559595f8bc651/raw/297d66fce8c0d68936d3fd014cfbadccb7eb7f96/09_method_and_sources.md), [Mintscan API documentation](https://docs.mintscan.io/apis)

Verify the checked-in counts offline from the retained transaction projection.

```sh
python3 analysis/rebuild_eris_hub_cohorts.py
```

For a fresh capture, use `--collect --directory /path/to/capture` with public network access. The collector saves its cursor after each page and honors the provider’s rate-limit retry window.
