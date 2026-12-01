"""Read-only capture of identified TLA infrastructure and Treasury code history."""
from pathlib import Path
import json,subprocess,hashlib,datetime,concurrent.futures,base64,urllib.parse,threading
ROOT=Path(__file__).resolve().parent
PREV=ROOT.parent/'eris-control-20261116/chain/inventory.json'
NODES={'highstakes':'https://terra-phoenix-api.highstakes.ch','publicnode':'https://terra-rest.publicnode.com'}
rows=[]; lock=threading.Lock()
def get(name,url):
 path=ROOT/name;path.parent.mkdir(parents=True,exist_ok=True)
 p=subprocess.run(['curl','-f','-sSL','--retry','1','--max-time','35',url],capture_output=True)
 row={'file':name,'url':url,'captured_at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'ok':p.returncode==0}
 if p.returncode:row['error']=p.stderr.decode()[-500:]
 else:
  path.write_bytes(p.stdout);row['sha256']=hashlib.sha256(p.stdout).hexdigest()
 with lock:rows.append(row)
 if p.returncode:return None
 return json.loads(p.stdout)
def collect(c):
 out={'name':c['name'],'address':c['address'],'providers':{}}
 for node,base in NODES.items():
  route='/cosmwasm/wasm/v1/contract/'+c['address']
  info=get('contracts/'+c['name']+'/'+node+'-info.json',base+route)
  entries=[];key=None;pages=0
  while True:
   query={'pagination.limit':'100'}
   if key:query['pagination.key']=key
   d=get('contracts/'+c['name']+'/'+node+'-history-'+str(pages)+'.json',base+route+'/history?'+urllib.parse.urlencode(query));pages+=1
   if not d:break
   entries+=d['entries'];key=d.get('pagination',{}).get('next_key')
   if not key:break
  out['providers'][node]={'info':info,'entries':entries,'complete':bool(d) and not key,'pages':pages}
 return out
contracts=[c for c in json.loads(PREV.read_text()) if c['name']=='treasury' or (c['name'].startswith('tla-registry') and c['label']!='DAO DAO DAO (1722847164406)')]
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool: result=list(pool.map(collect,contracts))
(ROOT/'histories.json').write_text(json.dumps(result,indent=2)+'\n')
(ROOT/'capture-manifest.json').write_text(json.dumps(rows,indent=2)+'\n')
for c in result:
 a=c['providers']['highstakes'];b=c['providers']['publicnode'];print(c['name'],[(v['code_id'],v['updated']['block_height']) for v in sorted(a['entries'],key=lambda v:int(v['updated']['block_height']))], 'crosscheck',a['entries']==b['entries'],'complete',a['complete'],b['complete'],flush=True)
