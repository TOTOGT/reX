import os,re,subprocess,time,json,glob,sys
R='/home/claude/rex/deliverables/claude'; M='/tmp/claude-0/ml/mathlib4'; W=M+'/w2'
os.environ['PATH']=os.environ['HOME']+'/.elan/bin:'+os.environ['PATH']
lp=subprocess.run(['lake','env','printenv','LEAN_PATH'],cwd=M,capture_output=True,text=True).stdout.strip()
env=dict(os.environ,LEAN_PATH=lp+':'+W)
src={}
for d in ['collatz-shortcut','m23-replay','density-review']:
    for f in glob.glob(f'{R}/{d}/*.lean'): src.setdefault(os.path.basename(f)[:-5],f)
order=sys.argv[1:]
out=open('/tmp/claude-0/scr/replay2_results.jsonl','a')
for n in order:
    if n=='CutMatMono':
        s=open(src[n]).read().replace('Matrix.rank_submatrix_le_of_finite_height _ _ _','Matrix.rank_submatrix_le _ _ _')
        open(f'{W}/{n}.lean','w').write(s)
    else: subprocess.run(['cp',src[n],f'{W}/{n}.lean'])
    t=time.time()
    p=subprocess.run(['lake','env','lean','-o',f'{W}/{n}.olean',f'{W}/{n}.lean'],cwd=M,env=env,capture_output=True,text=True)
    o=p.stdout+p.stderr
    r={'file':n,'rc':p.returncode,'secs':round(time.time()-t),'errors':[l[-160:] for l in o.splitlines() if ': error' in l][:2],'sorry':sum('declaration uses' in l and 'sorry' in l for l in o.splitlines()),'axioms':[l for l in o.splitlines() if 'depends on axioms' in l and 'sorryAx' in l][:2]}
    out.write(json.dumps(r)+'\n');out.flush()
    if p.returncode: print('stop at',n);break
