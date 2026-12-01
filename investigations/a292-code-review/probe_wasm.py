"""Offline behavioral probes of exact release/chain WASM, using synthetic state.
No network or chain writes. Host mocks cover only the exercised paths, not Cosmos SDK.
"""
from pathlib import Path
import json,struct,base64,copy
import wasmtime
ROOT=Path(__file__).resolve().parent
OWNER='terra1kefa2zgjn45ctj32d3tje5jdwus7px6n2klgzl'
BOARD='terra1k8ug6dkzntczfzn76wsh24tdjmx944yj6mk063wum7n20cwd7lxq4lppjg'
HUB='terra10788fkzah89xrdm27zkj5yvhj9x3494lxawzm5qq3vvxcqz2yzaqyd3enk'
GAUGE='terra1z0cxlq62a9dsjhz7g7hhgpuplcl32c0qeckhm9jyggln0rxq6z8syesq8j'
ENV={'block':{'height':23515940,'time':'1793327122676743610','chain_id':'phoenix-1'},'transaction':None,'contract':{'address':HUB}}
def encode(v):return json.dumps(v,separators=(',',':')).encode()
class VM:
 def __init__(self,path,state):
  cfg=wasmtime.Config();cfg.consume_fuel=True
  self.engine=wasmtime.Engine(cfg);self.store=wasmtime.Store(self.engine);self.store.set_fuel(100000000)
  self.module=wasmtime.Module.from_file(self.engine,str(path));self.linker=wasmtime.Linker(self.engine)
  self.state={k.encode():encode(v) for k,v in state.items()};self.writes=[];self.queries=[]
  self.delegations=[('val-a',10),('val-b',90)];self.balance=0;self.iterators={}
  for imp in self.module.imports:
   def host(caller,*args,name=imp.name):return self.host(name,caller,*args)
   self.linker.define_func(imp.module,imp.name,imp.type,host,access_caller=True)
  self.instance=self.linker.instantiate(self.store,self.module);self.exports=self.instance.exports(self.store)
 def memory(self,c):return c.get('memory') if isinstance(c,wasmtime.Caller) else self.exports['memory']
 def read(self,c,p):
  mem=self.memory(c);offset,cap,length=struct.unpack('<III',mem.read(c,p,p+12));return bytes(mem.read(c,offset,offset+length))
 def alloc(self,c,b):
  alloc=c.get('allocate') if isinstance(c,wasmtime.Caller) else self.exports['allocate']
  p=alloc(c,len(b));mem=self.memory(c);offset,cap,length=struct.unpack('<III',mem.read(c,p,p+12))
  mem.write(c,b,offset);mem.write(c,struct.pack('<I',len(b)),p+8);return p
 def host(self,name,c,*args):
  if name=='db_read':
   b=self.state.get(self.read(c,args[0]));return self.alloc(c,b) if b is not None else 0
  if name=='db_write':
   k,v=[self.read(c,p) for p in args];self.state[k]=v;self.writes.append((k.decode(),v.decode()));return
  if name=='db_remove':self.state.pop(self.read(c,args[0]),None);return
  if name=='db_scan':
   start,end,order=args;lo=self.read(c,start) if start else None;hi=self.read(c,end) if end else None
   keys=sorted(k for k in self.state if (lo is None or k>=lo) and (hi is None or k<hi))
   if order==2:keys.reverse()
   ident=len(self.iterators)+1;self.iterators[ident]=iter([(k,self.state[k]) for k in keys]);return ident
  if name=='db_next':
   item=next(self.iterators[args[0]],None)
   if item is None:return self.alloc(c,b'\x00'*8)
   k,v=item;return self.alloc(c,k+len(k).to_bytes(4,'big')+v+len(v).to_bytes(4,'big'))
  if name=='addr_validate':return 0 # Synthetic tests use known valid or fixture addresses; no validation claim.
  if name=='debug':return
  if name=='abort':raise RuntimeError(self.read(c,args[0]).decode())
  if name=='query_chain':
   q=json.loads(self.read(c,args[0]));self.queries.append(q)
   if 'staking' in q and 'all_delegations' in q['staking']:
    answer={'delegations':[{'delegator':HUB,'validator':v,'amount':{'denom':'uluna','amount':str(a)}} for v,a in self.delegations]}
   elif 'wasm' in q and 'smart' in q['wasm']:
    sub=json.loads(base64.b64decode(q['wasm']['smart']['msg']));assert sub=={'token_info':{}}
    answer={'name':'fixture','symbol':'ampLUNA','decimals':6,'total_supply':'100'}
   elif 'bank' in q and 'balance' in q['bank']:
    answer={'amount':{'denom':'uluna','amount':str(self.balance)}}
   else:raise RuntimeError('Unimplemented query '+str(q))
   return self.alloc(c,encode({'ok':{'ok':base64.b64encode(encode(answer)).decode()}}))
  raise RuntimeError('Unexpected host call '+name)
 def call(self,name,*objects):
  before=copy.deepcopy(self.state);self.writes=[]
  try:
   result=json.loads(self.read(self.store,self.exports[name](self.store,*[self.alloc(self.store,encode(o)) for o in objects])))
  except BaseException:
   self.state=before;raise
  if 'error' in result:self.state=before
  return result
 def execute(self,msg,sender=OWNER,funds=None):return self.call('execute',ENV,{'sender':sender,'funds':funds or []},msg)
 def value(self,key):return json.loads(self.state[key.encode()])
BASE={'owner':OWNER,'epoch_period':259200,'unbond_period':1814400,'contract_info':{'contract':'eris-staking-hub','version':'1.5.0'},'vote_operator':GAUGE,'fee_config':{'protocol_fee_contract':OWNER,'protocol_reward_fee':'0.08'},'validators':['val-a','val-b'],'stake_token':'terra1ecgazyd0waaj3g7l9cmy5gulhxkps2gmxu9ghducvuypjq68mq2s5lvsct','delegation_strategy':{'gauges':{'amp_gauges':GAUGE,'emp_gauges':None,'amp_factor_bps':10000,'min_delegation_bps':50,'max_delegation_bps':10000,'validator_count':2}},'delegation_goal':{'tune_time':0,'tune_period':0,'shares':[['val-a','0.05'],['val-b','0.95']]},'unlocked_coins':[]}
results={}
for code in ['1257','2726']:
 path=ROOT/('code'+code+'.wasm');rows={}
 vm=VM(path,BASE);before=copy.deepcopy(vm.state);r=vm.call('migrate',ENV,{})
 changed=[k.decode() for k in set(before)|set(vm.state) if before.get(k)!=vm.state.get(k)]
 assert 'ok' in r and not r['ok']['messages'];assert set(changed)<= {'contract_info'}
 rows['migration']={'result':r,'changed_keys':changed,'writes':vm.writes}
 vm=VM(path,BASE);r=vm.execute({'update_config':{'epoch_period':1,'unbond_period':1}})
 assert 'ok' in r
 assert vm.value('epoch_period')==(1 if code=='2726' else 259200)
 assert vm.value('unbond_period')==(1 if code=='2726' else 1814400)
 rows['owner_timing_update']={'result':r,'epoch_period':vm.value('epoch_period'),'unbond_period':vm.value('unbond_period')}
 vm=VM(path,BASE);r=vm.execute({'update_config':{'epoch_period':1,'unbond_period':1}},BOARD)
 assert 'error' in r;rows['board_not_owner_update']=r
 for field in ['epoch_period','unbond_period']:
  vm=VM(path,BASE);r=vm.execute({'update_config':{field:0}})
  assert ('error' in r)==(code=='2726');rows[field+'_zero']=r
  vm=VM(path,BASE);r=vm.execute({'update_config':{field:2**64-1}})
  assert 'ok' in r
  if code=='2726':assert vm.value(field)==2**64-1
  rows[field+'_max_u64']={'result':r,'stored':vm.value(field)}
 for fee in ['0.1','0.11']:
  vm=VM(path,BASE);r=vm.execute({'update_config':{'protocol_reward_fee':fee}})
  assert ('ok' in r)==(fee=='0.1');rows['fee_'+fee]=r
 for sender_name,sender in [('owner',OWNER),('board',BOARD),('gauge',GAUGE)]:
  vm=VM(path,BASE);r=vm.execute({'vote':{'proposal_id':4853,'vote':'yes'}},sender)
  assert ('ok' in r)==(sender==GAUGE);rows['vote_'+sender_name]=r
 vm=VM(path,BASE);vm.balance=10;r=vm.execute({'bond':{}},OWNER,[{'denom':'uluna','amount':'10'}])
 assert 'ok' in r,r
 delegate=next(m['msg']['staking']['delegate'] for m in r['ok']['messages'] if 'staking' in m['msg'])
 assert delegate['validator']==('val-b' if code=='2726' else 'val-a')
 rows['bond_10_into_5_95_target']={'result':r,'chosen_validator':delegate['validator'],'mock_current_delegations':vm.delegations,'target_shares':[5,95]}
 for received in [7,8,10]:
  fixture=copy.deepcopy(BASE);fixture['pending_batch']={'id':1,'ustake_to_burn':'10','est_unbond_start_time':1};fixture['unbond_period']=1
  vm=VM(path,fixture);r=vm.execute({'submit_batch':{}});assert 'ok' in r,r
  vm.balance=received;later=copy.deepcopy(ENV);later['block']['time']=str(int(ENV['block']['time'])+2000000000)
  r=vm.call('execute',later,{'sender':OWNER,'funds':[]},{'reconcile':{}})
  assert ('error' in r)==(code=='2726' and received==7),r
  rows['reconcile_received_'+str(received)+'_expected_10']=r
 results[code]=rows
 print(code,': all migration, ownership, timing, fee, voting and delegation assertions passed')
(ROOT/'binary-probes.json').write_text(json.dumps(results,indent=2)+'\n')
