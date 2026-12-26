import subprocess,sys,os,resource,time
B='/home/claude/lean-env/build';M='/home/claude/lean-env/mathlib4'
env=dict(os.environ);env['PATH']=os.path.expanduser('~/.elan/bin')+':'+env['PATH']
LP=subprocess.run(['lake','env','printenv','LEAN_PATH'],cwd=M,capture_output=True,text=True,env=env).stdout.strip()
for f in sys.argv[1:]:
    t=time.time()
    p=subprocess.run(['lake','env','lean','--root='+B,'-o',f'{B}/{f}.olean',f'{B}/{f}.lean'],cwd=M,capture_output=True,text=True,env={**env,'LEAN_PATH':LP+':'+B})
    ru=resource.getrusage(resource.RUSAGE_CHILDREN)
    o=p.stdout+p.stderr
    print(f"{f} rc={p.returncode} errors={o.count(': error')} sorry={o.count('declaration uses')} wall={time.time()-t:.0f}s maxrss_children_cum={ru.ru_maxrss//1024}MB",flush=True)
    open(f'{B}/{f}.out','w').write(o)
