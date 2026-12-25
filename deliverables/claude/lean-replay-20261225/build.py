import re,os,subprocess,sys,time
B='/home/claude/lean-env/build'
files={f[:-5] for f in os.listdir(B) if f.endswith('.lean')}
deps={f:[m for m in re.findall(r'^import\s+(\S+)',open(f'{B}/{f}.lean').read(),re.M) if m in files] for f in files}
ext={f for f in files if re.search(r'^import\s+(RamanujanJordan|Mathlib\.\.)',open(f'{B}/{f}.lean').read(),re.M)}
skip={'CutMatWit7','CutMatWit8'}|ext
order=[];seen=set()
def visit(f):
    if f in seen:return
    seen.add(f)
    for d in deps[f]:visit(d)
    order.append(f)
for f in sorted(files):visit(f)
M='/home/claude/lean-env/mathlib4'
env=dict(os.environ);env['PATH']=os.environ['HOME']+'/.elan/bin:'+env['PATH']
LP=subprocess.run(['lake','env','printenv','LEAN_PATH'],cwd=M,capture_output=True,text=True,env=env).stdout.strip()
failed=set(skip)
for f in order:
    if f in skip or any(d in failed for d in deps[f]):
        failed.add(f);print(f,'SKIPPED',flush=True);continue
    if os.path.exists(f'{B}/{f}.olean'):
        print(f,'cached');continue
    t=time.time()
    p=subprocess.run(['lake','env','lean','--root='+B,'-o',f'{B}/{f}.olean',f'{B}/{f}.lean'],cwd=M,capture_output=True,text=True,
        env={**env,'LEAN_PATH':LP+':'+B})
    out=p.stdout+p.stderr
    err=[l for l in out.splitlines() if ': error' in l or 'declaration uses' in l]
    print(f,'rc=%d'%p.returncode,'errors=%d'%len(err),'%.0fs'%(time.time()-t),flush=True)
    for l in err[:3]:print('   ',l[:200],flush=True)
    if p.returncode!=0:failed.add(f)
