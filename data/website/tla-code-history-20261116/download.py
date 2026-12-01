from pathlib import Path
import json,subprocess,hashlib,datetime,concurrent.futures,base64,threading
ROOT=Path(__file__).resolve().parent; rows=[];lock=threading.Lock()
BASE='https://terra-phoenix-api.highstakes.ch'
def get(name,url):
 p=subprocess.run(['curl','-fsSL','--retry','1','--max-time','30',url],capture_output=True);r={'file':name,'url':url,'captured_at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'ok':p.returncode==0}
 if p.returncode:r['error']=p.stderr.decode()[-400:];d=None
 else:
  dest=ROOT/name;dest.parent.mkdir(parents=True,exist_ok=True);dest.write_bytes(p.stdout);r['sha256']=hashlib.sha256(p.stdout).hexdigest();d=json.loads(p.stdout)
 with lock:rows.append(r)
 return d
hist=json.loads((ROOT/'histories.json').read_text())
heights=sorted({int(e['updated']['block_height']) for c in hist for e in c['providers']['highstakes']['entries']})
# Current families plus the immediately preceding staking revisions relevant to the recent period.
codes={int(c['providers']['highstakes']['info']['contract_info']['code_id']) for c in hist}|{3585,4033,4037}
def code(cid):
 d=get('codes/'+str(cid)+'.json',BASE+'/cosmwasm/wasm/v1/code/'+str(cid))
 if not d:return None
 b=base64.b64decode(d['data']);sha=hashlib.sha256(b).hexdigest();assert sha.upper()==d['code_info']['data_hash'].upper();(ROOT/'codes'/f'{cid}.wasm').write_bytes(b)
 return {'code_id':cid,'sha256':sha,'bytes':len(b),'code_info':d['code_info']}
def block(h):
 d=get('blocks/'+str(h)+'.json',BASE+'/cosmos/base/tendermint/v1beta1/blocks/'+str(h))
 if not d:return {'height':h,'timestamp':None}
 header=d.get('block',d.get('sdk_block',{})).get('header',{});return {'height':h,'timestamp':header.get('time'),'chain_id':header.get('chain_id')}
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool: binaries=list(pool.map(code,sorted(codes)))
(ROOT/'binaries.json').write_text(json.dumps(binaries,indent=2)+'\n');print('Binaries',[(c['code_id'],c['bytes']) for c in binaries if c],flush=True)
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool: blocks=list(pool.map(block,heights))
(ROOT/'block-times.json').write_text(json.dumps(blocks,indent=2)+'\n')
(ROOT/'download-manifest.json').write_text(json.dumps(rows,indent=2)+'\n')
print('Blocks',blocks,flush=True)
