"""Read-only permission evidence; never submits transactions."""
from pathlib import Path
import json, subprocess, base64, hashlib, datetime, urllib.parse, concurrent.futures
R=Path(__file__).resolve().parent
API='https://terra-rest.publicnode.com'
ARCHIVE='http://15.204.43.42:1317'
registry='terra1hwxg6s732eparz3ys7sa4t5f64ngpd2w8syrca6z7ckv3fs9uqnsvrpcqa'
treasury='terra16st8yfprkdl06kccktshd3p2vccq93xcn9mkhjl8s4jumyjtd4kqye0me5'
staking='terra1v399cx9drllm70wxfsgvfe694tdsd9x96p9ha36w7muffe4znlusqswspq'
def smart(addr,msg):
 return API+'/cosmwasm/wasm/v1/contract/'+addr+'/smart/'+urllib.parse.quote(base64.b64encode(json.dumps(msg,separators=(',',':')).encode()).decode(),safe='')
def get(task):
 name,url=task
 p=subprocess.run(['curl','-sS','-L','--max-time','45',url],capture_output=True)
 row={'file':name,'url':url,'captured_at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'returncode':p.returncode}
 if p.returncode:row['error']=p.stderr.decode()
 else:
  (R/name).write_bytes(p.stdout);row['sha256']=hashlib.sha256(p.stdout).hexdigest()
 return row
tasks=[('registry-state.json',API+'/cosmwasm/wasm/v1/contract/'+registry+'/state?pagination.limit=200'),('staking-config.json',smart(staking,{'config':{}})),('treasury-config.json',smart(treasury,{'config':{}}))]
for name,addr in [('staking',staking),('treasury',treasury)]:
 tasks.append((name+'-raw-config.json',API+'/cosmwasm/wasm/v1/contract/'+addr+'/raw/Y29uZmln'))
for name,addr in [('owner','terra1kefa2zgjn45ctj32d3tje5jdwus7px6n2klgzl'),('admin','terra1q0vny4wx2pfteh9zq323wh48c654xacpfq5tew'),('registry',registry),('treasury',treasury)]:
 key='message.sender' if name in ['owner','admin'] else 'wasm._contract_address'
 query=f"{key}='{addr}' AND tx.height>=23000000"
 tasks.append(('transactions-'+name+'.json',ARCHIVE+'/cosmos/tx/v1beta1/txs?'+urllib.parse.urlencode({'query':query,'pagination.limit':100,'order_by':'ORDER_BY_DESC'})))
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as ex: rows=list(ex.map(get,tasks))
(R/'capture-manifest.json').write_text(json.dumps(rows,indent=2)+'\n')
for row in rows: print(row['file'],row['returncode'])
