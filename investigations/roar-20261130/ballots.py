"""Capture proposal ballots, voting snapshots and transaction timestamps."""
from concurrent.futures import ThreadPoolExecutor
import gzip
import json
from collect import A, B, CREDA, END_HEIGHT, ROOT, STAKE, VOTING, capture, history, smart

HUB = 'terra1vklefn7n6cchn0u962w3gaszr4vf52wjvd4y95t2sydwpmpdtszsqvk9wy'
COUNCIL = 'terra1xgg9cf94ws2mawr6lyrdvmyxt48xkwgp8gvtsrcg2yktqvk8w2rqxflq06'
LION_VALIDATOR_ACCOUNT = 'terra1pet430t7ykswxuyhh56d4gk6rt7qgu9as43fnu'
RYAN = 'terra1nrt0tcqc3kazztzfhyd2pf9q59p49ywu9g36w8'

def read(name):
    with gzip.open(ROOT / (name+'.json.gz'), 'rt') as stream:
        return json.load(stream)

def attrs(event):
    return {a['key']: a['value'] for a in event['attributes']}

def contract_events(tx, addr):
    for ev in tx['tx_result']['events']:
        if ev['type'] == 'wasm':
            a = attrs(ev)
            if a.get('_contract_address') == addr:
                yield a

def paginate(addr, name, key, **params):
    rows = []
    cursor = None
    while True:
        result = smart(addr, {name:params | {'start_after':cursor,'limit':30}}, END_HEIGHT)[key]
        rows.extend(result)
        if len(result) < 30:
            return rows
        cursor = result[-1]['voter' if key=='votes' else 'address']

def main():
    lo=int(read('window')['first']['height'])
    dao=read('dao-state')
    proposals={(prefix+str(p['id'])):(mod,p) for prefix,mod in [('A',A),('B',B)]
               for p in dao[prefix]['proposals'] if p['proposal']['start_height']>=lo}
    with ThreadPoolExecutor(max_workers=12) as pool:
        native=pool.submit(history,f"message.sender='{LION_VALIDATOR_ACCOUNT}'",lo,'lion-validator')
        voters=dict(zip(proposals,pool.map(lambda x:paginate(x[0],'list_votes','votes',proposal_id=x[1]['id']),proposals.values())))
        cfg={
            'staking_contract': pool.submit(smart,VOTING,{'staking_contract':{}},END_HEIGHT),
            'token_contract': pool.submit(smart,VOTING,{'token_contract':{}},END_HEIGHT),
            'council': pool.submit(smart,COUNCIL,{'dump_state':{}},END_HEIGHT),
            'hub': pool.submit(smart,HUB,{'config':{}},END_HEIGHT),
            'hub_state': pool.submit(smart,HUB,{'state':{}},END_HEIGHT),
            'creda_metrics': pool.submit(smart,CREDA,{'metrics':{}},END_HEIGHT),
            'stakers': pool.submit(paginate,STAKE,'list_stakers','stakers'),
        }
        result={}
        for k,v in cfg.items():
            try:
                result[k]=v.result()
            except Exception as exc:
                print(k,str(exc),flush=True)
        capture('ballots',voters)
        capture('extra-state',result)
        print('voters',[(k,len(v)) for k,v in voters.items()],flush=True)
        capture('power-snapshots',dict(pool.map(
            lambda h:(str(h),{addr:smart(VOTING,{'voting_power_at_height':{'address':addr,'height':h}},END_HEIGHT)['power']
                              for addr in (HUB,RYAN)}),sorted({lo,END_HEIGHT,*[p['proposal']['start_height'] for mod,p in proposals.values()]}))))
        native.result()

if __name__ == '__main__':
    main()
