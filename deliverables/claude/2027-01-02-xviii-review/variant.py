"""Claude review of XVIII: alternative rules. Run from experiment-XVIII dir with stub/real recover. Rule 'B1': every learner is invited to B once (declines -> A three times); vote=that reading if accepted else a.
Rule 'B1force': B always read (no consent). Rule 'BC': A,B,C only if willing else fallback to A; same as offer. Reports continuous over the 788 mask, seeds 1802..1901."""
import numpy as np, discovery as D
mask=D.cohort('1'); res={}
def picks_for(kind,willing,shape):
    p=np.zeros(shape[:-1]+(3,),int)
    if kind=='B1':          # B, B, B when willing else A,A,A
        p[...]=np.where(willing[...,1:2],1,0)
    if kind=='B1force': p[...]=1
    return p
orig=D.routes
for kind in ['B1','B1force']:
    out=[]
    for seed in range(1802,1902):
        r=np.random.default_rng(seed);shape=(1000,6,12,3)
        y=r.integers(3,9,(1000,12));err=r.random(shape)<.02;dep=r.random(shape[:-1])
        prefs=r.integers(0,3,shape);willing=r.random(shape)<.75;willing[...,0]=True
        D.routes=lambda pr,wi,pol,k=kind:picks_for(k,wi,pr.shape)
        b,u,i,c,e=D.trial(y,(err,dep,prefs,willing),'independent','x')
        out.append((sum(mask&(b==0)),sum(mask&e)))
    o=np.array(out);print(kind,'continuous mean %.2f final mean %.2f'%tuple(o.mean(0)))
