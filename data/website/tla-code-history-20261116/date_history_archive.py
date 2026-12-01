from pathlib import Path
import json,subprocess,hashlib,datetime,concurrent.futures,base64,threading
R=Path(__file__).resolve().parent;rows=[];lock=threading.Lock();BASE='http://15.204.43.42:1317'
def get(name,url):
 p=subprocess.run(['curl','-fsSL','--retry','1','--max-time','30',url],capture_output=True);r={'file':name,'url':url,'captured_at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'ok':p.returncode==0};d=None
 if p.returncode:r['error']=p.stderr.decode()[-400:]
 else:
  path=R/name;path.parent.mkdir(parents=True,exist_ok=True);path.write_bytes(p.stdout);r['sha256']=hashlib.sha256(p.stdout).hexdigest();d=json.loads(p.stdout)
 with lock:rows.append(r)
 return d
heights=[b['height'] for b in json.loads((R/'block-times.json').read_text())]
def block(h):
 d=get('blocks/archive-'+str(h)+'.json',BASE+'/cosmos/base/tendermint/v1beta1/blocks/'+str(h))
 if not d:return {'height':h,'timestamp':None}
 header=d['block']['header'];out={'height':h,'timestamp':header['time'],'chain_id':header['chain_id'],'block_id':d['block_id']['hash']}
 if h>=22952217 or h==12893378:
  hashes=[hashlib.sha256(base64.b64decode(tx)).hexdigest().upper() for tx in d['block']['data'].get('txs',[])]
  for tx in hashes:get('transactions/archive-'+tx+'.json',BASE+'/cosmos/tx/v1beta1/txs/'+tx)
  out['transactions']=hashes
 return out
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool: blocks=list(pool.map(block,heights))
(R/'block-times-archive.json').write_text(json.dumps(blocks,indent=2)+'\n');(R/'archive-dates-manifest.json').write_text(json.dumps(rows,indent=2)+'\n')
for b in blocks:print(b['height'],b['timestamp'],flush=True)
