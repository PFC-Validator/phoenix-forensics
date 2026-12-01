"""Lossless low-level reconstruction; does not execute the contract."""
from pathlib import Path
import subprocess,json,hashlib,re,concurrent.futures
R=Path(__file__).resolve().parent;O=R/'reconstructed';O.mkdir(exist_ok=True)
def sections(b):
 def u(p):
  v=0;s=0
  while True:
   x=b[p];p+=1;v|=(x&127)<<s
   if x<128:return v,p
   s+=7
 out=[];p=8
 while p<len(b):
  ident=b[p];n,q=u(p+1);out.append((ident,b[q:q+n]));p=q+n
 return out
def one(p):
 cid=p.stem;target=O/cid;target.mkdir(exist_ok=True)
 def run(args):subprocess.run(args,check=True,capture_output=True)
 run(['wasm-validate',str(p)])
 run(['wasm2wat',str(p),'-o',str(target/'module.wat')])
 run(['wasm2c',str(p),'-o',str(target/'module.c'),'--module-name','code'+cid])
 run(['wat2wasm',str(target/'module.wat'),'-o',str(target/'roundtrip.wasm')])
 before=p.read_bytes();after=(target/'roundtrip.wasm').read_bytes()
 core_equal=[s for s in sections(before) if s[0]!=0]==[s for s in sections(after) if s[0]!=0]
 assert core_equal,cid
 (target/'roundtrip.wasm').unlink()
 obj=subprocess.run(['wasm-objdump','-x',str(p)],check=True,capture_output=True).stdout
 (target/'sections.txt').write_bytes(obj)
 strings=[{'file_offset':m.start(),'text':m.group().decode()} for m in re.finditer(rb'[\x20-\x7e]{5,}',before)]
 (target/'strings.json').write_text(json.dumps(strings,indent=2)+'\n')
 exports=re.findall(r'\(export "([^"]+)" \((\w+) (\d+)\)\)',(target/'module.wat').read_text())
 r={'code_id':int(cid),'wasm_sha256':hashlib.sha256(before).hexdigest(),'binary_bytes':len(before),'wat_roundtrip_exact_bytes':before==after,'wat_roundtrip_all_noncustom_sections_equal':core_equal,'exports':exports,'has_sudo_export':any(e[0]=='sudo' for e in exports),'custom_section_count':sum(s[0]==0 for s in sections(before))}
 print(cid,'reconstructed; core roundtrip',core_equal,'exact',before==after,flush=True);return r
with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool: result=list(pool.map(one,sorted((R/'codes').glob('*.wasm'))))
(R/'reconstruction-verification.json').write_text(json.dumps({'tool':'WABT','version':subprocess.check_output(['wasm2wat','--version']).decode().strip(),'method':'Static wasm2wat and wasm2c; WAT assembled back and compared. No contract execution. Generated C is not original Rust source.','modules':result},indent=2)+'\n')
