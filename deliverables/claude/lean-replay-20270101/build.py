import re,os,subprocess,sys
src="/home/claude/rex/deliverables/claude/collatz-shortcut"
out="/tmp/claude-0/olean"; os.makedirs(out,exist_ok=True)
mods={f[:-5] for f in os.listdir(src) if f.endswith(".lean")}
def deps(m): return [x for x in re.findall(r"^import (\S+)",open(f"{src}/{m}.lean").read(),re.M) if x in mods]
done=set()
def build(m):
    if m in done: return
    for d in deps(m): build(d)
    env=dict(os.environ,LEAN_PATH=out+":"+":".join(os.popen("cd /tmp/claude-0/ml/mathlib4 && ls -d $PWD/.lake/packages/*/.lake/build/lib/lean").read().split())+":/tmp/claude-0/ml/mathlib4/.lake/build/lib/lean")
    r=subprocess.run(["/root/.elan/toolchains/leanprover--lean4---v4.38.0-rc2/bin/lean","-o",f"{out}/{m}.olean",f"{src}/{m}.lean"],capture_output=True,text=True,env=env,cwd=src)
    print(m,r.returncode,r.stdout[-600:],r.stderr[-600:],flush=True); done.add(m)
    if r.returncode: sys.exit(1)
for m in sys.argv[1:]: build(m)
