import os,re,subprocess,time,json,glob,sys
R='/home/claude/rex/deliverables/claude'; M='/tmp/claude-0/ml/mathlib4'; W=M+'/w2'; os.makedirs(W,exist_ok=True)
os.environ['PATH']=os.environ['HOME']+'/.elan/bin:'+os.environ['PATH']
lp=subprocess.run(['lake','env','printenv','LEAN_PATH'],cwd=M,capture_output=True,text=True).stdout.strip()
env=dict(os.environ,LEAN_PATH=lp+':'+W)
src={}
for d in ['b19-oom-split','collatz-shortcut','m23-replay','density-review']:
    for f in glob.glob(f'{R}/{d}/*.lean'): src.setdefault(os.path.basename(f)[:-5],f)
order=[];seen=set()
def visit(n):
    if n in seen: return
    seen.add(n)
    for i in re.findall(r'^import\s+(\S+)',open(src[n]).read().replace('import Label8\n','import Label8Split\n'),re.M):
        if i in src: visit(i)
    order.append(n)
for t in sys.argv[1:]: visit(t)
print(order,flush=True)
out=open('/tmp/claude-0/scr/replay3.jsonl','a')
for n in order:
    if os.path.exists(f'{W}/{n}.olean'): continue
    s=open(src[n]).read().replace('import Label8\n','import Label8Split\n').replace('Matrix.rank_submatrix_le_of_finite_height _ _ _','Matrix.rank_submatrix_le _ _ _')
    open(f'{W}/{n}.lean','w').write(s)
    t=time.time()
    p=subprocess.run(['lake','env','lean','-o',f'{W}/{n}.olean',f'{W}/{n}.lean'],cwd=M,env=env,capture_output=True,text=True)
    o=p.stdout+p.stderr
    r={'file':n,'rc':p.returncode,'secs':round(time.time()-t),'errors':[l[-160:] for l in o.splitlines() if ': error' in l][:2],'sorry':sum('declaration uses' in l and 'sorry' in l for l in o.splitlines()),'sorryAx':sum('sorryAx' in l for l in o.splitlines())}
    out.write(json.dumps(r)+'\n');out.flush();print(r,flush=True)
    if p.returncode: print('stop at',n);break
