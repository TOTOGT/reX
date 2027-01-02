import csv,math,ast
from collections import Counter
from pathlib import Path
import numpy as np
from scipy.optimize import linear_sum_assignment
bench=next(p for p in [Path('../experiment-XV/bench.csv'),Path('../XV/bench.csv')] if p.exists())
rows=[r for r in csv.DictReader(bench.open()) if r['mode']=='probe3']
assert len(rows)==6 and all(r['correct']=='True' for r in rows)
days=np.array([10*len(ast.literal_eval(r['probeInputs'])) for r in rows])
# Fixed 12 service reserves, varied by service, not by policy
reserve=np.array([240,255,270,285,300,315,330,345,360,365,365,365])
def assign(edges):
    if len(edges)==0:return []
    a,b=linear_sum_assignment(edges,maximize=True)
    return b if edges[a,b].all() else None

def schedule(jobs,ok,dur,rig,limits,policy):
    # Enumerate non-idling orders, prune infeasible prefixes. Learners in parallel.
    jobs=sorted(jobs,key=lambda j:(limits[j],j))
    def search(todo,clock,order,edges):
        if not todo:return order,assign(np.array(edges))
        for j in (todo if policy!="edf" else todo[:1]):
            end=clock+rig[j]
            row=ok[j]&(end+dur<=limits[j])
            if not row.any() or assign(np.array(edges+[row])) is None:continue
            sol=search([x for x in todo if x!=j],end,order+[j],edges+[row])
            if sol is not None:return sol
    return search(jobs,0,[],[])

def history(seed,k,policy,q,delay=1,dayscap=None):
    r=np.random.default_rng(seed)
    interest=r.random((6,12,100))<.06
    teaching=r.random((6,12,3))<.85
    finish=r.random((6,12,3))
    rig=days[r.integers(0,6,12)]*delay
    if policy!="oracle":rig[:]=max(days)*delay
    offers=r.integers(240,361,(7,100))
    hits=np.array([r.permutation(12) for _ in range(6)])
    helpers=r.random((6,100))<.85
    h=np.full(12,3);hours=0;least=365
    for t in range(6):
        h[hits[t,:k]]=0
        jobs=np.flatnonzero(h==0)
        # 36 older slots reserved for potential teachers, 64 other incumbents
        if sum(helpers[t,36:])<len(jobs):return t,'support',hours,least,0
        ok=interest[t]
        if assign(ok[jobs]) is None:return t,'consent',hours,least,0
        mins=offers[t+1]
        spare=mins-406*60*mins/offers[t:t+2].sum()
        dur=np.ceil(36000/spare).astype(int)
        limits=reserve if dayscap is None else np.minimum(reserve,dayscap)
        if assign(ok[jobs]&(dur+rig[jobs,None]<=limits[jobs,None])) is None:
            return t,'individual',hours,least,0
        sol=schedule(jobs,ok,dur,rig,limits,policy)
        if sol is None:return t,'queue',hours,least,0
        order,learners=sol
        available=ok.copy();clock=0
        for j,i in zip(order,learners):
            clock+=rig[j]
            assert ok[j,i] and clock+dur[i]<=limits[j] and dur[i]*spare[i]>=36000-1e-7
            least=min(least,limits[j]-clock-dur[i])
            available[:,i]=False
        # Remaining apprenticeships use XIV/XV tier objective, priority to emergency seats
        teachers=(teaching[t]&(np.arange(3)<h[:,None])).sum(1)
        slots=np.arange(36)%12
        legal=available[slots]&(np.arange(36)//12<np.minimum(3,2*teachers)[slots])[:,None]
        weight=np.repeat([10000,100,1],12)*2**36+2**np.arange(35,-1,-1)
        a,b=linear_sum_assignment(legal*weight[:,None],maximize=True)
        seats=np.bincount(slots[a[legal[a,b]]],minlength=12)
        seats[jobs]=1
        assert sum(seats)<=36
        hours+=900*sum(seats)
        h=((finish[t]<q)&(np.arange(3)<seats[:,None])).sum(1)
        if (h[jobs]==0).any():return t,'completion',hours,least,0
    return 6,'pass',hours,least,int(min(h)>0)

def run():
    with open('summary.csv','w',newline='') as f,open('histories.csv','w',newline='') as g:
        w=csv.writer(f);v=csv.writer(g)
        keys=['support','consent','individual','queue','completion','pass']
        w.writerow(['hits','policy','q','delay','cap','firstPass',*keys,'finalAll','minSlack'])
        v.writerow('seed hits policy q delay cap periods reason hours slack finalAll'.split())
        configs=[(k,m,1,1,None) for k in range(5) for m in ["edf","search","oracle"]]
        configs += [(3,'search',q,d,c) for q,d,c in [(.95,1,None),(.9,1,None),(1,2,None),(1,1,180),(1,1,30)]]
        for args in configs:
            c=Counter();first=final=0;slack=[]
            for seed in range(1000):
                t,reason,hours,left,full=history(seed,*args)
                assert hours<=194400
                c[reason]+=1;first+=t>0;final+=full
                if t==6:slack.append(left)
                v.writerow([seed,*args,t,reason,hours,left,full])
            w.writerow([*args,first,*[c[x] for x in keys],final,min(slack,default='NA')]);f.flush()
if __name__=='__main__':run()
