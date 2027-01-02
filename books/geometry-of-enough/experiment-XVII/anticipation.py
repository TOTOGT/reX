import csv,sys
from pathlib import Path
import numpy as np
from scipy.optimize import linear_sum_assignment
root=Path(__file__).resolve().parent.parent
sys.path.insert(0,str(next(p for p in [root/'XVI',root/'experiment-XVI'] if p.is_dir())))
import deadlines as old
S=np.arange(12)
def dstar(jobs,ok,dur,rig,limits,policy=None):
    if not len(jobs):return [],[]
    order=sorted(jobs,key=lambda j:(limits[j]-min(dur[ok[j]]),j))
    edges=ok[order] & (np.cumsum(rig[order])[:,None]+dur<=limits[order,None])
    people=old.assign(edges)
    return None if people is None else (order,people)
def seats(ok,cap,prior):
    slots=np.arange(36)%12
    tier=np.arange(36)//12+prior[slots]
    legal=ok[slots]&(np.arange(36)//12<cap[slots])[:,None]
    wt=np.array([10000,100,1,0,0,0])[tier]*2**36+2**np.arange(35,-1,-1)
    a,b=linear_sum_assignment(legal*wt[:,None],maximize=True)
    take=legal[a,b]
    return np.bincount(slots[a[take]],minlength=12),b[take]
def run(seed,early,target,q,common):
    r=np.random.default_rng(seed)
    interest=r.random((6,12,100))<.06
    teach=r.random((6,12,3))<.85
    finish=r.random((6,12,3))
    r.integers(0,6,12)
    offers=r.integers(240,361,(7,100))
    shocks=np.array([r.permutation(12)[:3] for _ in range(6)])
    helper=r.random((6,100))<.85
    rig=np.full(12,max(old.days))
    h=np.full(12,3);cost=unused=gaps=0
    for t in range(6):
        ok=interest[t].copy()
        teachers=(teach[t]&(np.arange(3)<h[:,None])).sum(1)
        # Risk priority by shortest buffer. Only one early seat per selected skill.
        pre,people=seats(ok,((teachers>0)&(S<early)).astype(int),np.zeros(12,int))
        ok[:,people]=False
        hit=np.isin(S,shocks[t])
        unused+=sum(pre[~hit])
        cost+=900*sum(pre)
        ready=pre*(finish[t,:,0]<q)
        if common:ready[hit]=0
        h[hit]=0
        jobs=np.flatnonzero((h+ready)==0)
        gaps+=len(jobs)
        mins=offers[t+1]
        spare=mins-406*60*mins/offers[t:t+2].sum()
        dur=np.ceil(36000/spare).astype(int)
        if sum(helper[t,36:])<len(jobs) or old.assign(ok[jobs]) is None:break
        sol=dstar(jobs,ok,dur,rig,old.reserve)
        if sol is None:break
        order,learners=sol
        for i,(j,u) in enumerate(zip(order,learners)):
            assert ok[j,u] and (i+1)*rig[j]+dur[u]<=old.reserve[j]
            ok[:,u]=False
        cap=np.minimum(target-pre,2*teachers-pre)
        cap[hit]=0;cap[jobs]=0
        post,_=seats(ok,cap,pre)
        post[jobs]=1
        assert np.all(pre+post<=3) and sum(pre+post)<=36
        cost+=900*sum(post)
        h=ready+((finish[t]<q)&(np.arange(3)>=pre[:,None])&(np.arange(3)<(pre+post)[:,None])).sum(1)
        if (h[jobs]==0).any():break
    else:return [1,int(min(h)>0),int(gaps==0 and min(h)>0),cost,900*unused]
    return [0,0,0,cost,900*unused]
if __name__=='__main__':
    with open('summary.csv','w',newline='') as f,open('histories.csv','w',newline='') as g:
        w=csv.writer(f);v=csv.writer(g)
        w.writerow('early target q common pass final continuous hoursPassed earlyUnhitHoursPassed'.split())
        v.writerow('early target q common seed pass final continuous hours earlyUnhitHours'.split())
        for q,common in [(1,0),(.95,0),(1,1)]:
            for early in [0,3,6,9,12]:
                for target in ([1,2,3] if q==1 and not common else [3]):
                    key=[early,target,q,common]
                    data=[]
                    for seed in range(1000):
                        x=run(seed,*key);data.append(x);v.writerow([*key,seed,*x])
                    a=np.array(data);good=a[a[:,0]==1]
                    assert np.all(a[:,3]<=194400) and np.all(a[:,2]<=a[:,1])
                    w.writerow([*key,*a[:,:3].sum(0),*[round(x,2) for x in good[:,3:].mean(0)] ] if len(good) else [*key,0,0,0,'NA','NA']);f.flush()
