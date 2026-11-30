import urllib.request as u, urllib.parse as p, json, base64, concurrent.futures as cf
LCD='https://terra2.tdrsys.com'
RPC='http://15.204.43.42:26657'
ROAR='terra1lxx40s29qvkrcj8fsa3yzyehy7w50umdvvnls2r830rys6lu2zns63eelv'
DAO='terra1tkersa2mqwy2h8exj799qx2xrhdu0dkymk9psp6v0k4kz4tkxucssgluec'
STAKE='terra1xuqh84yz35h70p3ppt76dz5kgwwtwmsv34pg0gw6ld4ntptgjcrqe2e70t'
CREDA='terra1y6hfmr3lxxj6srduhlfz96x7sga2984pr757a0nrfuqxa9rqxapqcjv4zz'
REG='terra1skhnhcj653zfkqzd4txcashg0qu4v0vnpckeztgmsm46cqn33lhsxyej6c'
def fetch(url, height=None, attempts=3):
    for i in range(attempts):
        try:
            req=u.Request(url, headers={'x-cosmos-block-height':str(height)} if height else {})
            return json.load(u.urlopen(req,timeout=35))
        except Exception as e:
            if hasattr(e,'read'): err=e.read().decode()[:350]
            else: err=str(e)
            if i==attempts-1: raise ValueError(f'{url} {err}') from e
def smart(addr,query,height=None):
    return fetch(f'{LCD}/cosmwasm/wasm/v1/contract/{addr}/smart/'+p.quote(base64.b64encode(json.dumps(query,separators=(',',':')).encode()).decode(),safe=''),height)['data']
def search(query, page=1, limit=1, rpc=RPC):
    result=fetch(rpc+'/tx_search?'+p.urlencode(dict(query=json.dumps(query),page=page,per_page=limit,order_by='"asc"')))
    return result['result']
from pathlib import Path
from math import ceil
import gzip
import sys

A='terra1qj7n3vgttdel0pgynzmneh6k82mzu80tk6gk5qjp6rs0uksvuxlq9eu6cm'
B='terra1qnnylthqt3pfygvs7a9vxf949242enjschq4jlfrhengy0sryjzsft3m6a'
VOTING='terra1vjzdmt363a5a4tzheensxv5ygq9d7m2680l9fhceawquesz26vvqapfr9p'
ROOT=Path(__file__).parent / 'evidence'
START='2026-09-30T00:00:00'
END_HEIGHT=23991672

def capture(name, data):
    ROOT.mkdir(exist_ok=True)
    fn=ROOT / (name+'.json.gz')
    with fn.open('wb') as out, gzip.GzipFile(filename='',fileobj=out,mode='wb',mtime=0) as z:
        z.write(json.dumps(data,separators=(',',':'),sort_keys=True).encode())
    return data

def block(height):
    for url, path in [
        (LCD, '/cosmos/base/tendermint/v1beta1/blocks/'),
        ('https://terra2-api.meshrpc.com','/cosmos/base/tendermint/v1beta1/blocks/'),
        ('http://15.204.43.42:1317','/cosmos/base/tendermint/v1beta1/blocks/'),
    ]:
        try:
            return fetch(url+path+str(height),attempts=1)['block']['header']
        except Exception:
            continue
    for rpc in [RPC,'http://15.204.43.42:26657','https://terra-rpc.publicnode.com']:
        try:
            return fetch(rpc+'/block?height='+str(height),attempts=1)['result']['block']['header']
        except Exception:
            continue
    raise ValueError(f'Block {height} unavailable')

def boundary():
    lo,hi=22000000,END_HEIGHT
    assert block(lo)['time'] < START <= block(hi)['time']
    while hi-lo>1:
        mid=(lo+hi)//2
        if block(mid)['time'] < START:
            lo=mid
        else:
            hi=mid
    capture('window',{'start_requested_utc':START+'Z','previous':block(lo),'first':block(hi),'last':block(END_HEIGHT)})
    return hi

def history(query, lo, name, rpc=RPC):
    query+=f' AND tx.height>={lo} AND tx.height<={END_HEIGHT}'
    page_size = 50
    first=search(query,limit=page_size,rpc=rpc)
    n=int(first['total_count'])
    pages=ceil(n/page_size)
    print(name,n,flush=True)
    with cf.ThreadPoolExecutor(max_workers=6) as pool:
        results=[first]+list(pool.map(lambda i:search(query,page=i,limit=page_size,rpc=rpc),range(2,pages+1)))
    assert all(int(x['total_count'])==n for x in results)
    txs=[tx for x in results for tx in (x['txs'] or [])]
    assert len(txs)==len({x['hash'] for x in txs})==n
    return capture(name,{'endpoint':rpc,'query':query,'count':n,'txs':txs})

def dao_state():
    cfg={'core':smart(DAO,{'dump_state':{}},END_HEIGHT),
         'token':smart(ROAR,{'token_info':{}},END_HEIGHT),
         'staking':smart(STAKE,{'get_config':{}},END_HEIGHT),
         'voting':smart(VOTING,{'info':{}},END_HEIGHT)}
    for prefix,module in [('A',A),('B',B)]:
        result={key:smart(module,{key:{}},END_HEIGHT) for key in ['info','config','proposal_count']}
        proposals=[]
        start=None
        while True:
            page=smart(module,{'reverse_proposals':{'start_before':start,'limit':30}},END_HEIGHT)['proposals']
            proposals+=page
            if len(page)<30:
                break
            start=page[-1]['id']
        assert len(proposals)==result['proposal_count']
        result['proposals']=proposals
        cfg[prefix]=result
    return capture('dao-state',cfg)

def main():
    if len(sys.argv)>1:
        with gzip.open(ROOT/'window.json.gz','rt') as src:
            lo=int(json.load(src)['first']['height'])
        with cf.ThreadPoolExecutor(max_workers=4) as pool:
            for fn in pool.map(lambda a:history(f"wasm._contract_address='{a.split('=',1)[1]}'",lo,a.split('=',1)[0]),sys.argv[1:]):
                pass
        return
    with cf.ThreadPoolExecutor(max_workers=3) as pool:
        dao=pool.submit(dao_state)
        creda=pool.submit(lambda: capture('creda-state',{'portfolio':smart(CREDA,{'state':{}},END_HEIGHT),
                                                        'registry':smart(REG,{'all_addresses':{}},END_HEIGHT)}))
        lo=boundary()
        print('window',lo,END_HEIGHT,flush=True)
    with cf.ThreadPoolExecutor(max_workers=6) as pool:
        rs={name:pool.submit(history,f"{event}='{addr}'",lo,name)
            for name,event,addr in [('roar','wasm._contract_address',ROAR),('staking','wasm._contract_address',STAKE),
                                    ('creda','wasm._contract_address',CREDA),('creda-registry','wasm._contract_address',REG),
                                    ('proposal-a','wasm._contract_address',A),('proposal-b','wasm._contract_address',B)]}
        for n,f in rs.items():
            f.result()
    print('proposals',[(k,v['proposal_count']) for k,v in dao.result().items() if k in ('A','B')],flush=True)
    creda.result()

if __name__=='__main__':
    main()
