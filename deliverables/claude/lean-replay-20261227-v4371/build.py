import os,re,subprocess,sys,time,json,glob
R='/home/claude/rex/deliverables/claude'
M='/tmp/claude-0/ml/mathlib4'
W=M+'/w2'; os.makedirs(W,exist_ok=True)
files={}
for d in ['collatz-shortcut','m23-replay']:
    for f in sorted(glob.glob(f'{R}/{d}/*.lean')):
        n=os.path.basename(f)[:-5]
        if n in files: n2=n  # keep first
        files.setdefault(n,f)
deps={n:[i for i in re.findall(r'^import\s+(\S+)',open(f).read(),re.M) if i in files and i!='Mathlib'] for n,f in files.items()}
order=[];seen=set()
def visit(n):
    if n in seen:return
    seen.add(n)
    for d in deps[n]:visit(d)
    order.append(n)
for n in files:visit(n)
os.environ['PATH']=os.environ['HOME']+'/.elan/bin:'+os.environ['PATH']
lp=subprocess.run(['lake','env','printenv','LEAN_PATH'],cwd=M,capture_output=True,text=True).stdout.strip()
env=dict(os.environ,LEAN_PATH=lp+':'+W,PATH=os.environ['HOME']+'/.elan/bin:'+os.environ['PATH'])
res={}
out=open('/tmp/claude-0/scr/replay_results.jsonl','a')
failed=set()
for n in order:
    if any(d in failed for d in deps[n]):
        r={'file':n,'status':'skipped-dep-failed'}
    else:
        subprocess.run(['cp',files[n],f'{W}/{n}.lean'])
        t=time.time()
        try:
            p=subprocess.run(['lake','env','lean','-o',f'{W}/{n}.olean',f'{W}/{n}.lean'],cwd=M,env=env,capture_output=True,text=True,timeout=1500)
            o=p.stdout+p.stderr; rc=p.returncode
        except subprocess.TimeoutExpired:
            o='TIMEOUT';rc=-9
        ax=[l for l in o.splitlines() if 'depends on axioms' in l or 'does not depend' in l]
        bad=[a for a in ax if re.search(r'sorryAx|\[(?!.*propext)',a) and False]
        nonstd=[a for a in ax if any(x in a for x in ['sorryAx'])or re.search(r"axioms: \[(.*)\]",a) and set(s.strip() for s in re.search(r"axioms: \[(.*)\]",a).group(1).split(','))-{'propext','Classical.choice','Quot.sound'}]
        r={'file':n,'rc':rc,'secs':round(time.time()-t),'errors':sum(1 for l in o.splitlines() if ': error' in l),'sorry':sum(1 for l in o.splitlines() if 'declaration uses' in l and 'sorry' in l),'n_axiom_lines':len(ax),'nonstd_axioms':nonstd[:5],'first_err':[l for l in o.splitlines() if ': error' in l][:2],'status':'ok' if rc==0 else 'FAIL'}
        if rc!=0: failed.add(n)
    out.write(json.dumps(r)+'\n');out.flush()
print('done',len(order))
