from scipy.stats import binom
import numpy as np
def surv(p,q,common,k,comp=1.0,T=6,skills=12,h0=3):
    # per-skill chain, skills independent (allocation conflicts ignored)
    v=np.zeros(4);v[h0]=1
    alive=1.0
    for t in range(T):
        nv=np.zeros(4)
        for h in range(4):
            if v[h]==0: continue
            for w in range(h+1):
                pw=binom.pmf(w,h,q)
                cap=min(k,2*w)
                for shock,ps in ((0,1-common),(1,common)):
                    if ps==0: continue
                    for I in range(0,101):
                        pi=binom.pmf(I,100,0 if shock else p)
                        if pi<1e-18: continue
                        m=min(cap,I)
                        for n in range(0,m+1):
                            nv[n]+=v[h]*pw*ps*pi*binom.pmf(n,m,comp)
        v=nv.copy(); v[0]=0   # conditioning on survival
        # v[0] mass dropped = failure
    return v.sum()**skills
tab={(.06,.85,0,1):0,(.06,.85,0,2):199,(.06,.85,0,3):521,(.03,.85,0,1):0,(.03,.85,0,2):3,(.03,.85,0,3):4,
(.06,1,0,1):862,(.06,1,0,2):862,(.06,1,0,3):862,(.06,.85,.01,1):0,(.06,.85,.01,2):88,(.06,.85,.01,3):241,
(.09,.85,0,1):0,(.09,.85,0,2):257,(.09,.85,0,3):718}
print('params, exact-chain*1000, table, z (sd=sqrt(1000 s(1-s)))')
for key,val in tab.items():
    s=surv(*key); e=1000*s; sd=(1000*s*(1-s))**.5
    print(key,round(e,1),val,round((val-e)/sd,2) if sd>0 else '-')
print('sensitivity: completion prob c (p=.06,q=.85,k=3):')
for c in (1,.95,.9,.8,.7): print(c,round(1000*surv(.06,.85,0,3,c),1))
print('k=2:');
for c in (1,.9,.8): print(c,round(1000*surv(.06,.85,0,2,c),1))
