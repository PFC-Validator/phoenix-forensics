"""Reconcile collected receipts and export the transaction and proposal tables."""
import csv
from collections import Counter, defaultdict
from decimal import Decimal
from ballots import attrs, contract_events, read, HUB, RYAN
from collect import A, CREDA, ROOT, ROAR, STAKE
from sponsor import RECEIPTS, SPONSOR
from trace import BORROWER

SCALE = 10**6
AMPROAR = f'factory/{HUB}/ampROAR'

def write_table(name, rows):
    with (ROOT.parent / name).open('w', newline='') as stream:
        writer = csv.writer(stream, lineterminator='\n')
        writer.writerows(rows)

def successful(name):
    return [tx for tx in read(name)['txs'] if tx['tx_result']['code'] == 0]

def token_and_credit():
    activity = Counter()
    swap_hashes = set()
    swaps = [['height', 'tx_hash', 'msg_index', 'pool', 'offer_asset', 'offer_base', 'ask_asset', 'return_base']]
    moves = [['height', 'tx_hash', 'msg_index', 'action', 'from', 'to', 'by', 'amount_roar']]
    for tx in successful('roar'):
        height, txhash = tx['height'], tx['hash']
        for a in contract_events(tx, ROAR):
            activity[a['action']] += 1
            if a.get('from') and a.get('to'):
                moves.append([height, txhash, a.get('msg_index'), a['action'], a['from'], a['to'],
                              a.get('by'), Decimal(a['amount']) / SCALE])
        for ev in tx['tx_result']['events']:
            a = attrs(ev)
            if ev['type']=='wasm' and a.get('action')=='swap' and ROAR in (a.get('offer_asset'), a.get('ask_asset')):
                swaps.append([height, txhash, a.get('msg_index'), a['_contract_address'], a['offer_asset'],
                              a['offer_amount'], a['ask_asset'], a['return_amount']])
                swap_hashes.add(txhash)
    write_table('roar-transfers.csv', moves)
    write_table('roar-swap-legs.csv', swaps)
    creda_assets = Counter()
    borrow_hashes = set()
    co_occurrences = set()
    credit = [['height', 'tx_hash', 'portfolio', 'asset', 'amount_base', 'value_usd']]
    for tx in successful('creda'):
        for a in contract_events(tx, CREDA):
            if any(ROAR in v or AMPROAR in v for v in a.values()):
                co_occurrences.add(tx['hash'])
            if a.get('action') == 'creda-portfolio/borrow':
                asset, amount = a['asset'].rsplit(':', 1)
                creda_assets[asset] += 1
                borrow_hashes.add(tx['hash'])
                credit.append([tx['height'], tx['hash'], a['portfolio'], asset, amount, a['value']])
    assert len(swap_hashes & borrow_hashes) == 0
    assert len(co_occurrences) == 0
    write_table('creda-borrows.csv', credit)
    print('ROAR', len(successful('roar')), activity, 'swaps', len(swaps)-1, len(swap_hashes))
    print('Creda', len(successful('creda')), 'borrow events', len(credit)-1, 'borrow transactions',len(borrow_hashes), creda_assets)

def governance():
    txs=successful('proposal-a')
    receipts=read('trace-receipts')
    ballot_events=defaultdict(list)
    starts={}
    for tx in txs:
        receipt=receipts[tx['hash']]
        for a in contract_events(tx,A):
            proposal=a['proposal_id']
            if a['action']=='propose':
                starts[proposal]=receipt['timestamp']
            if a['action']=='vote':
                ballot_events[proposal].append([a['sender'],a['position'],receipt['timestamp'],tx['hash']])
    rows=[['proposal','opened_utc','start_height','eligible_roar','yes_roar','no_roar','abstain_roar',
           'ampROAR_hub_abstain_roar','turnout_percent','participation_without_hub_percent','yes_share_excluding_abstain_percent',
           'status','title']]
    votes=[['proposal','voter','position','snapshot_power_roar','latest_vote_utc','latest_vote_tx']]
    states=read('dao-state')['A']['proposals']
    for name, ballots in sorted(read('ballots').items()):
        pid=name[1:]
        p=next(item['proposal'] for item in states if item['id']==int(pid))
        final={voter:(choice,time,tx) for voter,choice,time,tx in ballot_events[pid]}
        assert len(final)==len(ballots)
        eligible=int(p['total_power'])
        totals=Counter()
        hub=0
        for ballot in ballots:
            voter,option,power=ballot['voter'],ballot['vote'],int(ballot['power'])
            choice,time,tx=final[voter]
            assert choice==option
            totals[option]+=power
            votes.append([name,voter,option,Decimal(power)/SCALE,time,tx])
            if voter==HUB:
                assert option=='abstain'
                hub=power
        assert all(totals[k]==int(v) for k,v in p['votes'].items())
        assert sum(totals.values())*5>=eligible
        reaches_quorum_without_hub = (sum(totals.values()) - hub) * 5 >= eligible
        assert reaches_quorum_without_hub == (name in ('A32', 'A33'))
        pct=lambda value, denominator: round(Decimal(value)*100/denominator,6)
        rows.append([name,starts[pid],p['start_height'],Decimal(eligible)/SCALE,
                     *[Decimal(totals[k])/SCALE for k in ('yes','no','abstain')],Decimal(hub)/SCALE,
                     pct(sum(totals.values()),eligible),pct(sum(totals.values())-hub,eligible),
                     pct(totals['yes'],totals['yes']+totals['no']),p['status'],p['title']])
    write_table('proposal-results.csv',rows)
    write_table('ballots.csv',votes)
    print('Governance',len(txs),'transactions',len(rows)-1,'proposals',len(votes)-1,'final ballots')

def funding():
    receipt=read('trace-receipts')
    loan='C6624E5115DDFB1AAF35C265C1E9E420E6E3879D452659B2D0A0AF757E5EC55C'
    swap='449FFF8623C4F0C13E577B56FBBCC961111EB67C6FE1D41AD987159A9D51683F'
    stake='CE808E21B54A0900B441CCE4C471B5313FE6BC22426CA0FEAE281DCF5EA3888C'
    lm,sm,tm=[receipt[h]['messages'][0] for h in (loan,swap,stake)]
    assert all(receipt[h]['code']==0 and m['sender']==BORROWER for h,m in zip((loan,swap,stake),(lm,sm,tm)))
    principal=lm['msg']['borrow']['asset']['amount']
    assert principal==sm['funds'][0]['amount']=='15000000000'
    loan_tx=next(t for t in successful('creda') if t['hash']==loan)
    assert any(ev['type']=='transfer' and attrs(ev).get('recipient')==BORROWER
               and attrs(ev).get('sender')==CREDA and attrs(ev).get('amount')==principal+'uluna'
               for ev in loan_tx['tx_result']['events'])
    swap_tx=next(t for t in successful('roar') if t['hash']==swap)
    purchased=sum(int(a['amount']) for a in contract_events(swap_tx,ROAR) if a.get('to')==BORROWER)
    added=int(tm['msg']['send']['amount'])
    snap=read('trace-state')
    assert purchased==2155512790932439 and added-purchased==210133
    assert int(snap['borrower-post-stake']['power'])-int(snap['borrower-pre-stake']['power'])==added
    ballots=read('ballots')
    y=sum(int(b['power']) for b in ballots['A37'] if b['vote']=='yes')
    n=sum(int(b['power']) for b in ballots['A37'] if b['vote']=='no')
    assert n>y>n-purchased
    for name in ('A35','A36'):
        assert len([b for b in ballots[name] if b['vote']=='yes'])==1
        assert sum(int(b['power']) for b in ballots[name] if b['vote']=='yes')>added
    origin=sum(int(a['amount']) for tx in successful('ryan-earlier-staking')
               for a in contract_events(tx,STAKE) if a['from']==RYAN and a['action']=='stake')
    assert origin==int(read('power-snapshots')['23065620'][RYAN])==60002000000000000
    print('A37 YES, NO, NO without the purchased ROAR',*[Decimal(v)/SCALE for v in (y,n,n-purchased)])

def sponsorship():
    receipts = read('sponsor-receipts')
    allowance = read('fee-allowance')['allowance']
    assert (allowance['granter'], allowance['grantee']) == (BORROWER, SPONSOR)
    for proposal in ('A35', 'A36'):
        tx = receipts[RECEIPTS[f'{proposal} execution']]
        assert tx['tx_response']['code'] == 0
        assert tx['tx']['body']['messages'][0]['sender'] == SPONSOR
        assert tx['tx']['auth_info']['fee']['granter'] == BORROWER
    for amount, label in [(70000, '70,000 LUNA transfer'), (2000, '2,000 LUNA transfer')]:
        tx = receipts[RECEIPTS[label]]
        msg = tx['tx']['body']['messages'][0]
        assert tx['tx_response']['code'] == 0
        assert (msg['from_address'], msg['to_address']) == (BORROWER, SPONSOR)
        assert msg['amount'] == [{'amount': str(amount * SCALE), 'denom': 'uluna'}]
    uses = sum(any(event['type'] == 'use_feegrant' and attrs(event) == {
        'granter': BORROWER, 'grantee': SPONSOR
    } for event in tx['tx_result']['events']) for tx in successful('proposal-sponsor'))
    assert uses == 243
    print('Borrower fee grant uses by proposal account', uses)

def main():
    window=read('window')
    lo,hi=(int(window[k]['height']) for k in ('first','last'))
    assert window['first']['chain_id']==window['last']['chain_id']=='phoenix-1'
    checked=read('archive-cross-check')['queries']
    for tag,name in [('a','proposal-a'),('b','proposal-b'),('stake','staking'),('creda','creda'),('roar','roar')]:
        hist=read(name)
        assert hist['count']==checked[tag]['count']==len({t['hash'] for t in hist['txs']})
        assert all(lo<=int(t['height'])<=hi for t in hist['txs'])
    token_and_credit()
    governance()
    funding()
    sponsorship()

if __name__=='__main__':
    main()
