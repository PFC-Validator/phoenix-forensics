# Phoenix treasury OTC sales through 1 December 2026

The treasury recorded **14,479,400.613268 LUNA** sold in **153 fills** to 13 buyer addresses between 5 November 2024 and 21 September 2026. The 28 executed proposals created 29 LUNA sale offers. Proposal A237 created two. Twenty-two offers had purchases and seven were cancelled. The proposer wallet associated with 0xPhilipp voted YES on all 28. The ballots show three YES votes on 27 proposals and four on one.

| Fill-minute measure | All 13 buyers | Two buyers with direct steward transfers |
|---|---:|---:|
| Purchases | 153 | 71 |
| LUNA received | 14,479,400.613268 | 8,791,980.014392 |
| Payment value at the benchmark | $2,105,782.02 | $1,527,808.72 |
| LUNA value at the Binance minute close | $2,224,756.76 | $1,620,962.22 |
| Difference | $118,974.74 | $93,153.51 |
| Difference as a share of benchmark LUNA value | 5.35% | 5.75% |

The two buyer addresses made 44 and 27 purchases. Seven direct bank transfers connect them to the proposer wallet. Within 72 hours after their purchases, they sent **6,279,125.041235 LUNA** in 58 transfers to the same address with memo `100216473`. Thirty-five followed a fill by at most 60 seconds and 43 by at most five minutes. The report labels the recipient a Binance deposit address. The verified observations are the recipient, memo, amounts and timing. Wallet control, the exchange customer’s identity, the origin of particular fungible units, subsequent trades, realized profit and motive remain undetermined.

## Data files

| File | Contents |
|---|---|
| [offers.csv](offers.csv) | Treasury action ID, proposal and opening transactions, on-chain terms and status, cancellation evidence, sold quantities and price gaps |
| [votes.csv](votes.csv) | One ballot per proposal and voter, with voting power and the proposer’s YES transaction |
| [fills.csv](fills.csv) | One successful LUNA purchase per transaction, including payment denomination and quantity, returned LUNA, and full-precision valuation |
| [conversions.csv](conversions.csv) | Four separately cited stablecoin conversions, excluded from all LUNA sale totals |
| [deposits.csv](deposits.csv) | Qualifying native LUNA transfers, each linked once to its sender’s latest preceding LUNA fill |
| [direct_transfers.csv](direct_transfers.csv) | Seven direct transfers between the proposer and the two buyers, including original denominations |
| [candles.csv](candles.csv) | 735 one-minute Binance candles and 333 fifteen-minute LUNA candles for the offer 71 chart, keyed by symbol, interval and UTC opening minute |
| [source_records.json.gz](source_records.json.gz) | Selected archive responses and extracts, decoded messages, transaction bytes and results, block headers and transaction hash lists, contract state, transaction index results, denom traces and original Binance kline tuples |

This supplement indexes historical treasury flows. Transactions already present elsewhere in the audit pack overlap by hash. A purchase, a later transfer and the benchmark comparison describe different observations and must not be added as separate treasury payments.

## Verification and reconciliation

The supplied HTML served as the lead list. Its SHA-256 is `87675c88a48b1d775aefadccad12487b73f3dc58181f42ec33b798d9f973c9b3`. The cutoff is phoenix-1 block **24,001,772**, timestamp **2026-12-01 14:51:22 UTC**, hash `3604C84A128197ECAF2AC0D32289DB40DFE69337A43CD904D95CE119E943A829`.

- Compared SHA-256 of the archived signed transaction bytes with each cited hash. Checked successful execution, block transaction position, block timestamp and decoded messages using the archive RPC and its LCD. Both interfaces use the same operator. These checks rely on the archive for historical state and event indexing.
- Paged the treasury's actions at the cutoff and selected OTC actions offering native `uluna`. Paged the treasury’s `wasm.action='pdt/execute_otc'` transaction index through the cutoff and matched the successful results for those action IDs to the complete set of 153 fill hashes. Verified payment funds and the buyer’s returned LUNA against the treasury event and transfer. Read the proposal messages, setup events and ballots, and cross-checked the proposer’s YES transaction against the existing board voting record.
- Searched both buyers’ transfers to the reported destination through the cutoff. Filtered for successful native LUNA transfers within 72 hours of a fill by that sender, regardless of memo. All 58 qualifying transfers had the same memo. Queried both directions for each steward–buyer pair and checked the seven bank sends. The raw addresses preserve the financial evidence without assigning an owner to either buyer.
- Fetched each cited Binance market interval, checked OHLC, volume and the one-minute trade counts, and retained the exchange’s source precision. For the USD proxy, value USDC at one dollar and use USDT as a dollar proxy. Value both wrapped BTC denominations at BTCUSDT and PAXG at PAXGUSDT. Multiply returned LUNA by LUNAUSDT in the same UTC minute, then subtract the payment value. Using the minute low gives an aggregate gap of **$113,652.54**. One fill used a LUNA minute with zero trades. This is a single-market comparison and does not establish the proceeds available from executing the full volume.
- At proposal and opening, apply each offer’s exact on-chain payment ratio to the LUNA actually sold, valuing both assets at that stage’s minute close. The gaps total **$44,650.59** and **$63,760.38**. The HTML instead multiplies each offer’s benchmark value by a discount rounded to four decimal places, yielding **$44,638.44** and **$63,777.15**. At purchase, summing the HTML’s cent-rounded gaps for the two buyers yields **$93,153.48**. Aggregating before rounding gives **$93,153.51**. The percentage uses total benchmark LUNA value as its denominator.
- Full block timestamps give a median transfer delay of **36.523741952 seconds**. The report’s 36 seconds comes from the median of delays rounded to tenths of a minute. Preserve on-chain state and exact amounts for near-complete offers. For example, offers 73 and 106 retained 0.108565 and 0.000003 LUNA respectively. Offer 23 has no executed cancellation in the index and its state records `cancelled=false`. The HTML’s cancellation reference to A51 for this offer is unsupported.
- CoinGecko figures in proposal titles are proposer-supplied quotes. The benchmark uses independently retrieved Binance records. The data do not establish who selected a price, why a buyer chose a fill time, or whether any buyer had advance information.

The source bundle identifies the archive endpoints. Transaction lookups used RPC `/tx?hash=0x<HASH>`, `/block?height=<HEIGHT>` and LCD `/cosmos/tx/v1beta1/txs/<HASH>`. Wasm smart queries used the `x-cosmos-block-height` header. The transaction searches used ascending order, pages of 50, and an upper bound on transaction height. Binance data came from `https://data-api.binance.vision/api/v3/klines` using UTC start and end times and the intervals recorded in the CSV. [Binance kline field definitions](https://developers.binance.com/docs/binance-spot-api-docs/rest-api/market-data-endpoints)

Run `python3 analysis/verify_treasury_otc.py` from the repository root for offline integrity, coverage and numerical checks.
