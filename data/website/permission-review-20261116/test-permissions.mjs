import fs from 'node:fs';
import path from 'node:path';
import assert from 'node:assert/strict';
import crypto from 'node:crypto';
import {root,machine,stateFor,addresses as a,registryQuerier,mapkey} from './offline-host.mjs';
const cases=[];
const cfg=JSON.parse(fs.readFileSync(path.join(root,'staking-config.json'))).data;
const make=(code,state,registry)=>machine(code,state,code===3121?a.registry:code===3347?a.treasury:a.staking,registryQuerier(registry));
function run(id,m,msg,sender,funds=[]){
 const result=m.call('execute',msg,sender,funds);
 assert(!result.harness_error,id+': '+JSON.stringify(result));
 const row={id,msg,sender,funds,result,writes:m.writes,queries:m.queries};cases.push(row);return result;
}
function ok(result){assert(result.ok,JSON.stringify(result));}
function denied(result){assert(result.error?.includes('owner')||result.error?.startsWith('Unauthorized'),JSON.stringify(result));}
// Deployed registry bytecode + captured full registry state: each role mutation independently.
for(const role of ['PDT_CONTROLLER','PDT_CONFIG_OWNER','DELEGATION_CONTROLLER','ASSET_WHITELIST_CONTROLLER','TAKE_RECIPIENT'])for(const who of ['owner','board','admin','gov','user']){
 const m=make(3121,stateFor('registry'),stateFor('registry'));
 const result=run(`registry/${role}/${who}`,m,{set_addresses:{addresses:[[role,a.user]],lists:[]}},a[who]);
 if(who==='owner'){ok(result);assert.equal(JSON.parse(m.state.get(mapkey('addresses',role))),a.user);assert.deepEqual(result.ok.messages,[]);}else denied(result);
}
for(const who of ['owner','board','admin','gov','user']){
 const m=make(3121,stateFor('registry'),stateFor('registry'));
 const result=run(`registry/list/${who}`,m,{set_addresses:{addresses:[],lists:[['ASSET_STAKING_FIX',[a.user]]]}},a[who]);
 if(who==='owner'){ok(result);assert.deepEqual(JSON.parse(m.state.get(mapkey('address_list','ASSET_STAKING_FIX'))),[a.user]);assert.deepEqual(result.ok.messages,[]);}else denied(result);
}
// Positive and negative controls, using state created by real contract entrypoints.
for(const code of [4033,4037,4038]){
 const registry=stateFor('registry');
 for(const key of ['ASSET_STAKING_FIX','ASSET_STAKING_BLACKLIST'])registry.set(mapkey('address_list',key),Buffer.from('[]'));
 const initial=make(code,new Map(),registry);
 ok(initial.call('instantiate',cfg,a.owner));
 ok(initial.call('execute',{whitelist_assets:[{info:{native:'uluna'}}]},a.board));
 ok(initial.call('execute',{stake:{}},a.user,[{denom:'uluna',amount:'100'}]));
 const fixture=new Map(initial.state);
 for(const listCase of ['empty','other','user']){
  for(const key of ['ASSET_STAKING_FIX','ASSET_STAKING_BLACKLIST'])registry.set(mapkey('address_list',key),Buffer.from(JSON.stringify(listCase==='empty'?[]:[a[listCase]])));
  const operations=[['stake',{stake:{}},[{denom:'uluna',amount:'1'}]],['unstake',{unstake:{asset:{info:{native:'uluna'},amount:'1'}}},[]],['claim_reward',{claim_reward:{asset:{native:'uluna'}}},[]],['claim_rewards',{claim_rewards:{assets:[{native:'uluna'}]}},[]]];
  for(const [name,msg,funds]of operations){
   const m=make(code,new Map(fixture),registry),result=run(`staking/${code}/${listCase}/${name}`,m,msg,a.user,funds);
   if(code!==4033&&listCase==='user')assert.equal(result.error,'Cannot Sub with 8734 and 19472');else ok(result);
   if(code===4033)assert.equal(m.queries.length,0);
   else assert(m.queries.some(q=>Buffer.from(q.wasm.raw.key,'base64').toString().endsWith(code===4037?'ASSET_STAKING_BLACKLIST':'ASSET_STAKING_FIX')));
  }
 }
 // A normal recipient does not rescue a listed sender's withdrawal.
 for(const key of ['ASSET_STAKING_FIX','ASSET_STAKING_BLACKLIST'])registry.set(mapkey('address_list',key),Buffer.from(JSON.stringify([a.user])));
 const r=run(`staking/${code}/listed-sender-other-recipient`,make(code,new Map(fixture),registry),{unstake:{asset:{info:{native:'uluna'},amount:'1'},recipient:a.other}},a.user);
 if(code===4033)ok(r);else assert.equal(r.error,'Cannot Sub with 8734 and 19472');
}
// Actually execute the registry owner's role reassignment, then use the changed state.
const reg=make(3121,stateFor('registry'),stateFor('registry'));
ok(reg.call('execute',{set_addresses:{addresses:[['ASSET_WHITELIST_CONTROLLER',a.user]],lists:[]}},a.owner));
for(const who of ['board','user']){
 const m=make(4038,stateFor('staking'),reg.state);
 const r=run(`staking/reassigned-whitelist/${who}`,m,{whitelist_assets:[{info:{native:'uluna'}}]},a[who]);
 if(who==='user')ok(r);else denied(r);
}
// Treasury's veto check and oracle-setting check are distinct.
for(const who of ['owner','board','admin','gov','user']){
 const veto=make(3347,stateFor('treasury'),stateFor('registry'));
 const r=run(`treasury/remove-vetos/${who}`,veto,{update_veto_config:{vetos:[]}},a[who]);
 if(who==='gov'){ok(r);assert.deepEqual(JSON.parse(veto.state.get(Buffer.from('config').toString('hex'))).vetos,[]);}else denied(r);
 const oracle=make(3347,stateFor('treasury'),stateFor('registry'));
 const o=run(`treasury/remove-oracle/${who}`,oracle,{update_config:{remove_oracle:[{native:'uluna'}]}},a[who]);
 if(who==='owner'){ok(o);assert(oracle.writes.some(x=>x.removed));}else denied(o);
}
const code_hashes=Object.fromEntries([3121,3347,4033,4037,4038].map(id=>[id,crypto.createHash('sha256').update(fs.readFileSync(path.join(root,'../tla-code-history-20261116/codes',id+'.wasm'))).digest('hex')]));
fs.writeFileSync(path.join(root,'permission-test-results.json'),JSON.stringify({method:'Offline exact deployed Wasm; synthetic staking positions; captured registry and Treasury configuration; no outgoing messages executed; address format validation simplified; unknown host operations fail closed; not a full chain fork',node:process.version,code_hashes,cases},null,2)+'\n');
console.log(`${cases.length} authorization and differential cases passed`);
