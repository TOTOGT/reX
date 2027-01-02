"""Conditional prevention. Stop at the first gap. No time credit for failed histories."""
from anticipation import seats,S,np,csv,old
def run(seed,target,q,archive,common=False):
    r=np.random.default_rng(seed)
    interest=r.random((6,12,100))<.06
    teach=r.random((6,12,3))<.85
    finish=r.random((6,12,3))
    r.integers(0,6,12)
    offers=r.integers(240,361,(7,100))
    shocks=np.array([r.permutation(12)[:3] for _ in range(6)])
    helper=r.random((6,100))<.85
    h=np.full(12,3);hours=unhit=rigs=0
    for t in range(6):
        ok=interest[t].copy()
        teachers=(teach[t]&(np.arange(3)<h[:,None])).sum(1)
        # At most two preemptive rig courses. 60+305 <=365.
        rig=np.zeros(12,int)
        slots=min(archive,sum(helper[t,36:]))
        rig[np.flatnonzero((teachers==0)&ok.any(1))[:slots]]=1
        pre,people=seats(ok,((teachers+rig)>0).astype(int),np.zeros(12,int))
        ok[:,people]=False
        rigs+=sum(pre*rig)
        assert sum(pre*rig)*max(old.days)+305<=365
        hit=np.isin(S,shocks[t])
        unhit+=sum(pre[~hit])
        hours+=900*sum(pre)
        ready=pre*(finish[t,:,0]<q)
        if common:ready[hit]=ready[hit]*(np.random.default_rng([seed,t,7]).random(len(S))[hit]>=common)
        if min(ready[hit])==0:return 0,hours,unhit*900,rigs
        cap=np.minimum(target-pre,2*teachers-pre*(1-rig))
        cap[hit]=0
        post,_=seats(ok,cap,pre)
        assert sum(pre+post)<=36 and min(cap)>=0
        hours+=900*sum(post)
        h=ready+((finish[t]<q)&(np.arange(3)>=pre[:,None])&(np.arange(3)<(pre+post)[:,None])).sum(1)
        if min(h)==0:return 0,hours,unhit*900,rigs
    return 1,hours,unhit*900,rigs
if False:
 with open('prevention.csv','w',newline='') as f,open('strict.csv','w',newline='') as g:
    w=csv.writer(f);v=csv.writer(g)
    w.writerow('target q archive common continuous meanHours meanUnhitHours meanRigCourses'.split())
    v.writerow('target q archive common seed continuous hours unhitHours rigCourses'.split())
    for q,common in [(1,0),(.95,0),(1,1)]:
     for target in [1,2,3]:
      for archive in ([0,1,2] if q==1 and not common else [2]):
        key=target,q,archive,common
        data=[]
        for seed in range(1000):
            x=run(seed,*key);data.append(x);v.writerow([*key,seed,*x])
        a=np.array(data);b=a[a[:,0]==1]
        assert max(a[:,1])<=194400
        w.writerow([*key,len(b),*([round(x,2) for x in b[:,1:].mean(0)] if len(b) else ['NA']*3)]);f.flush()
