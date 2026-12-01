"""Offline cross-check of the 1 December 2026 treasury OTC supplement."""
import base64
import csv
import gzip
import hashlib
import json
from collections import defaultdict
from datetime import datetime, timezone
from decimal import Decimal
from pathlib import Path

PACK = Path(__file__).resolve().parents[1] / 'data/treasury/otc_20261201'


def rows(name):
    with (PACK / (name + '.csv')).open() as handle:
        return list(csv.DictReader(handle))


def timestamp(time):
    seconds = datetime.fromisoformat(time[:19]).replace(tzinfo=timezone.utc)
    fraction = time[19:].rstrip('Z') or '0'
    return Decimal(int(seconds.timestamp())) + Decimal(fraction)


def events(receipt, kind):
    return [dict((a['key'], a['value']) for a in event['attributes'])
            for event in receipt['tx_result']['events'] if event['type'] == kind]


def verify():
    if not __debug__:
        raise RuntimeError('Run verification without -O')
    for line in (PACK / 'SHA256SUMS').read_text().splitlines():
        digest, name = line.split('  ', 1)
        assert hashlib.sha256((PACK / name).read_bytes()).hexdigest() == digest, name
    capture = json.loads(gzip.decompress((PACK / 'source_records.json.gz').read_bytes()))
    receipts = capture['transactions']
    bodies = capture['decoded_bodies']
    addresses = capture['addresses']
    treasury = capture['treasury']
    assets = capture['assets']
    cutoff = capture['cutoff']
    times = {}
    for tx_hash, receipt in receipts.items():
        block = capture['blocks'][receipt['height']]
        assert hashlib.sha256(base64.b64decode(receipt['tx'])).hexdigest().upper() == tx_hash
        assert receipt['hash'] == tx_hash == block['tx_hashes'][receipt['index']]
        assert receipt['tx_result']['code'] == 0 and int(receipt['height']) <= cutoff
        assert block['header']['chain_id'] == 'phoenix-1'
        times[tx_hash] = timestamp(block['header']['time'])

    prices = {}
    for series, candles in capture['klines'].items():
        symbol, interval = series.split('_')
        for bar in candles:
            prices[symbol, interval, bar[0]] = bar
    table = rows('candles')
    assert len(table) == len(prices)
    for row in table:
        key = row['symbol'], row['interval'], int(timestamp(row['utc']) * 1000)
        bar = prices[key]
        assert [row[k] for k in ('open', 'high', 'low', 'close', 'volume')] == bar[1:6]
        assert int(row['trades']) == bar[8]

    def rate(symbol, time, field=4):
        if symbol == 'USDC':
            return Decimal(1)
        market = 'BTC' if symbol in ('axlWBTC', 'WBTC') else symbol
        return Decimal(prices[market + 'USDT', '1m', int(time // 60) * 60000][field])

    fills = rows('fills')
    sale_ids = {i for i, action in capture['actions'].items()
                if action['setup'].get('otc', {}).get('amount', {}).get('info') == {'native': 'uluna'}}
    indexed = {r['hash'] for r in capture['index']['fills'] if r['code'] == 0 and
               any(e.get('action') == 'pdt/execute_otc' and e['_contract_address'] == treasury
                   and e['id'] in sale_ids for e in r['events'])}
    assert {f['tx_hash'] for f in fills} == indexed and len(indexed) == len(fills)
    by_buyer = defaultdict(list)
    for row in fills + rows('conversions'):
        h = row['tx_hash']
        msg, = bodies[h]['messages']
        assert msg['contract'] == treasury and msg['sender'] == row['buyer']
        assert str(msg['msg']['execute_otc']['id']) == row['offer_id']
        assert int(times[h]) == timestamp(row['utc']) and receipts[h]['height'] == row['block_height']
        coin, = msg['funds']
        asset = assets[coin['denom']]
        qty = Decimal(coin['amount']).scaleb(-asset['decimals'])
        assert qty == Decimal(row['payment_units']) and coin['denom'] == row['payment_denom']
        assert row['payment_asset'] == asset['symbol']
        event, = [e for e in events(receipts[h], 'wasm') if e.get('action') == 'pdt/execute_otc'
                  and e['_contract_address'] == treasury and e['id'] == row['offer_id']]
        denom = capture['actions'][row['offer_id']]['setup']['otc']['amount']['info']['native']
        assert any(e['sender'] == treasury and e['recipient'] == msg['sender'] and
                   e['amount'] == event['returned'] + denom for e in events(receipts[h], 'transfer'))
        returned = Decimal(event['returned']).scaleb(-assets[denom]['decimals'])
        if denom != 'uluna':
            assert row['returned_denom'] == denom and Decimal(row['returned_units']) == returned == qty
            continue
        by_buyer[msg['sender']].append(h)
        paid = qty * rate(asset['symbol'], times[h])
        close = rate('LUNA', times[h])
        assert returned == Decimal(row['luna']) and paid == Decimal(row['payment_usd_proxy'])
        assert close == Decimal(row['luna_close_usdt']) and returned * close == Decimal(row['benchmark_value'])
        assert returned * close - paid == Decimal(row['benchmark_gap'])
        assert returned * rate('LUNA', times[h], 3) - paid == Decimal(row['minute_low_gap'])

    offers = rows('offers')
    assert {o['offer_id'] for o in offers} == sale_ids
    for o in offers:
        action = capture['actions'][o['offer_id']]
        assert str(action['cancelled']) == o['cancelled'] and str(action['done']) == o['done']
        assert any(e.get('action') == 'pdt/setup' and e.get('id') == o['offer_id'] and
                   e['_contract_address'] == treasury for e in events(receipts[o['open_tx']], 'wasm'))
        msg, = bodies[o['proposal_tx']]['messages']
        proposal = msg['msg']['propose']['msg']['propose']
        assert o['title'] == proposal['title'] and o['proposer'] == msg['sender'] == addresses['steward']
        terms = action['setup']['otc']
        size = Decimal(terms['amount']['amount']).scaleb(-6)
        denom = terms['into']['info']['native']
        qty = Decimal(terms['into']['amount']).scaleb(-assets[denom]['decimals'])
        assert size == Decimal(o['luna_offered']) and qty == Decimal(o['payment_units_requested'])
        selected = [f for f in fills if f['offer_id'] == o['offer_id']]
        sold = sum(Decimal(f['luna']) for f in selected)
        assert len(selected) == int(o['fills']) and sold == Decimal(o['luna_sold'])
        assert sum(Decimal(f['benchmark_gap']) for f in selected) == Decimal(o['fill_gap'])
        for stage in ('proposal', 'open'):
            t = times[o[stage + '_tx']]
            gap = sold * (rate('LUNA', t) - qty * rate(assets[denom]['symbol'], t) / size)
            assert gap == Decimal(o[stage + '_gap'])
    ballots = rows('votes')
    assert {(v['proposal_id'], v['voter'], v['vote'], v['power']) for v in ballots} == {
        (p, v['voter'], v['vote'], v['power']) for p, votes in capture['ballots'].items() for v in votes}
    for v in ballots:
        if v['voter'] == addresses['steward']:
            msgs = bodies[v['steward_vote_tx']]['messages']
            assert any(m['sender'] == v['voter'] and m['contract'] == capture['proposal_module']
                       and m['msg'].get('vote', {}).get('proposal_id') == int(v['proposal_id'])
                       and m['msg']['vote']['vote'] == v['vote'] == 'yes' for m in msgs)

    deposits = {d['tx_hash']: d for d in rows('deposits')}
    matched = set()
    for label in ('otc', 'grant'):
        sender = addresses[label]
        for r in capture['index']['deps_' + label]:
            block = capture['blocks'][r['height']]
            t = timestamp(block['header']['time'])
            prior = [h for h in by_buyer[sender] if 0 <= t - times[h] <= 72 * 3600]
            sent = [Decimal(e['amount'][:-5]).scaleb(-6) for e in r['events']
                    if e['sender'] == sender and e['recipient'] == addresses['binance']
                    and e['amount'].endswith('uluna') and e['amount'][:-5].isdigit()]
            if prior and sent and r['code'] == 0:
                h = r['hash']
                matched.add(h)
                row = deposits[h]
                last_fill = max(prior, key=times.get)
                assert row['sender'] == sender and row['recipient'] == addresses['binance']
                assert row['preceding_fill_tx'] == last_fill and Decimal(row['seconds_after_fill']) == t - times[last_fill]
                assert Decimal(row['luna']) == sum(sent) and row['memo'] == bodies[h]['memo']
    assert matched == deposits.keys()
    direct = rows('direct_transfers')
    assert {r['tx_hash'] for r in direct} == {r['hash'] for k, batch in capture['index'].items()
                                               if k.startswith('link_') for r in batch if r['code'] == 0}
    for row in direct:
        msg, = bodies[row['tx_hash']]['messages']
        coin, = msg['amount']
        assert (row['sender'], row['recipient']) == (msg['from_address'], msg['to_address'])
        assert row['denom'] == coin['denom']
        assert Decimal(row['amount']) == Decimal(coin['amount']).scaleb(-assets[coin['denom']]['decimals'])
    print(f"Verified {len(offers)} sale offers, {len(fills)} LUNA fills, {len(deposits)} subsequent transfers "
          f"and {len(direct)} direct transfers through phoenix-1 block {cutoff:,}.")


if __name__ == '__main__':
    verify()
