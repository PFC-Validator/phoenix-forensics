// Offline authorization harness. No network, signatures, broadcasts or message dispatch.
// ABI: CosmWasm/cosmwasm v1.5.5 packages/std/src/{imports,memory,sections}.rs.
// Unknown host operations fail closed. Gas and chain-level authorization are not modeled.
import fs from 'node:fs';
import path from 'node:path';
import {fileURLToPath} from 'node:url';
export const root=path.dirname(fileURLToPath(import.meta.url));
export const addresses={registry:'terra1hwxg6s732eparz3ys7sa4t5f64ngpd2w8syrca6z7ckv3fs9uqnsvrpcqa',treasury:'terra16st8yfprkdl06kccktshd3p2vccq93xcn9mkhjl8s4jumyjtd4kqye0me5',staking:'terra1v399cx9drllm70wxfsgvfe694tdsd9x96p9ha36w7muffe4znlusqswspq',owner:'terra1kefa2zgjn45ctj32d3tje5jdwus7px6n2klgzl',admin:'terra1q0vny4wx2pfteh9zq323wh48c654xacpfq5tew',board:'terra1k8ug6dkzntczfzn76wsh24tdjmx944yj6mk063wum7n20cwd7lxq4lppjg',gov:'terra10d07y265gmmuvt4z0w9aw880jnsr700juxf95n',user:'terra1uaspcnh3r5etr3szfmgn6ecuum00dm3l7fstvz',other:'terra1vm5azhvaxeanc7auxh02y8jmxrk8tj93f6aywp'};
const json=f=>JSON.parse(fs.readFileSync(path.join(root,f)));
export function stateFor(name){
 if(name==='registry')return new Map(json('registry-state.json').models.map(x=>[x.key.toLowerCase(),Buffer.from(x.value,'base64')]));
 return new Map([[Buffer.from('config').toString('hex'),Buffer.from(json(name+'-raw-config.json').data,'base64')]]);
}
export const mapkey=(prefix,key)=>Buffer.concat([Buffer.from([0,Buffer.byteLength(prefix)]),Buffer.from(prefix),Buffer.from(key)]).toString('hex');
export function machine(code,state,addr,query){
 let instance;const writes=[],queries=[],reads=[],iterators=new Map();
 const memory=()=>Buffer.from(instance.exports.memory.buffer);
 const read=p=>{const m=memory();return Buffer.from(m.subarray(m.readUInt32LE(p),m.readUInt32LE(p)+m.readUInt32LE(p+8)));};
 const put=(p,b)=>{const m=memory();if(b.length>m.readUInt32LE(p+4))throw Error('region capacity');b.copy(m,m.readUInt32LE(p));m.writeUInt32LE(b.length,p+8);};
 const allocate=b=>{b=Buffer.isBuffer(b)?b:Buffer.from(b);const p=instance.exports.allocate(b.length);put(p,b);return p;};
 const unsupported=n=>()=>{throw Error('UNMODELED HOST: '+n);};
 const env={
  abort:p=>{throw Error('abort: '+read(p));},
  db_read:p=>{const k=read(p).toString('hex');reads.push(k);return state.has(k)?allocate(state.get(k)):0;},
  db_write:(k,v)=>{const key=read(k).toString('hex'),value=read(v);state.set(key,value);writes.push({key,value:value.toString()});},
  db_remove:k=>{const key=read(k).toString('hex');state.delete(key);writes.push({key,removed:true});},
  db_scan:(s,e,order)=>{const start=s?read(s):null,end=e?read(e):null;const rows=[...state].map(([k,v])=>[Buffer.from(k,'hex'),v]).filter(([k])=>(!start||Buffer.compare(k,start)>=0)&&(!end||Buffer.compare(k,end)<0)).sort(([a],[b])=>Buffer.compare(a,b));if(order===2)rows.reverse();const id=iterators.size+1;iterators.set(id,rows);return id;},
  db_next:id=>{const row=iterators.get(id).shift()||[Buffer.alloc(0),Buffer.alloc(0)];return allocate(Buffer.concat(row.flatMap(b=>{const size=Buffer.alloc(4);size.writeUInt32BE(b.length);return [b,size];})));},
  addr_validate:p=>{const a=read(p).toString();if(!/^terra1[0-9a-z]{38,64}$/.test(a))throw Error('unmodeled address: '+a);return 0;},
  addr_canonicalize:unsupported('addr_canonicalize'),addr_humanize:unsupported('addr_humanize'),
  secp256k1_verify:unsupported('secp256k1_verify'),secp256k1_recover_pubkey:unsupported('secp256k1_recover_pubkey'),ed25519_verify:unsupported('ed25519_verify'),ed25519_batch_verify:unsupported('ed25519_batch_verify'),
  debug:()=>{},
  query_chain:p=>{const q=JSON.parse(read(p));queries.push(q);return allocate(JSON.stringify(query(q)));}
 };
 const module=new WebAssembly.Module(fs.readFileSync(path.join(root,'../tla-code-history-20261116/codes',code+'.wasm')));
 instance=new WebAssembly.Instance(module,{env});
 const environment={block:{height:23760004,time:String(BigInt(Date.parse('2026-11-16T00:00:00Z'))*1000000n),chain_id:'phoenix-1'},transaction:{index:0},contract:{address:addr}};
 return {state,writes,queries,reads,call(entry,msg,sender,funds=[]){
  const args=[allocate(JSON.stringify(environment))];
  if(entry==='execute'||entry==='instantiate')args.push(allocate(JSON.stringify({sender,funds})));
  args.push(allocate(JSON.stringify(msg)));
  const before=new Map(state);let result;
  try{result=JSON.parse(read(instance.exports[entry](...args)));}catch(e){result={harness_error:e.message};}
  if(result.error||result.harness_error){state.clear();for(const [k,v]of before)state.set(k,v);}
  return result;
 }};
}
export function registryQuerier(state){return q=>{
 if(q.wasm?.smart?.contract_addr===addresses.registry){const m=machine(3121,new Map(state),addresses.registry,()=>{throw Error('unexpected nested query');});return {ok:m.call('query',JSON.parse(Buffer.from(q.wasm.smart.msg,'base64')))};}
 if(q.wasm?.raw?.contract_addr===addresses.registry){return {ok:{ok:(state.get(Buffer.from(q.wasm.raw.key,'base64').toString('hex'))||Buffer.alloc(0)).toString('base64')}};}
 throw Error('UNMODELED QUERY: '+JSON.stringify(q));
};}
