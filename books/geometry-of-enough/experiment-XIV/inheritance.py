import csv
import numpy as np
from scipy.optimize import linear_sum_assignment
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import maximum_bipartite_matching
S=12
def match(ok,cap,method):
    slots=np.tile(np.arange(S),3)
    allowed=(np.arange(36)//S<cap[slots])[:,None]&ok[slots]
    if method=='rounds':
        taken=set();pairs=[]
        for j,row in enumerate(allowed):
            for i in np.flatnonzero(row):
                if i not in taken:
                    taken.add(i);pairs.append((j,i));break
    else:
        weight=np.repeat([10000,100,1],S)
        a,b=linear_sum_assignment(allowed*weight[:,None],maximize=True)
        pairs=[(j,i) for j,i in zip(a,b) if allowed[j,i]]
    counts=np.bincount([slots[j] for j,i in pairs],minlength=S)
    assert len({i for j,i in pairs})==len(pairs) and np.all(counts<=cap)
    assert all(ok[slots[j],i] for j,i in pairs)
    if method=='match':
        independent=maximum_bipartite_matching(csr_matrix(allowed[:S]),perm_type='column')
        assert (independent>=0).sum()==(counts>0).sum()
    return counts
def simulate(out):
    for seed in range(1000):
        r=np.random.default_rng(seed)
        interest=r.random((6,S,100));teach=r.random((6,S,3));shock=r.random((6,S))
        for p,q,common in [(.06,.85,0),(.03,.85,0),(.06,1,0),(.06,.85,.01),(.09,.85,0)]:
            for method,k in [('match',1),('match',2),('match',3),('rounds',3)]:
                holders=np.full(S,3);courses=0;first=7;reason='none';trace=[]
                for t in range(6):
                    willing=((teach[t]<q)&(np.arange(3)<holders[:,None])).sum(1)
                    ok=(interest[t]<p)&(shock[t,:,None]>=common)
                    cap=np.minimum(k,2*willing)
                    new=match(ok,cap,method)
                    assert np.all(new<=holders*2)
                    if first==7 and min(new)==0:
                        first=t+1
                        reason='teacher' if min(willing)==0 else 'interest' if not ok.any(axis=1).all() else 'allocation'
                    courses+=sum(new);holders=new;trace.append(int(sum(new>0)))
                out.writerow([seed,p,q,common,method,k,first,reason,courses,900*courses,*trace])
if __name__=='__main__':
    with open('histories.csv','w',newline='') as f:
        w=csv.writer(f);w.writerow('seed p q common method k first reason courses hours g1 g2 g3 g4 g5 g6'.split());simulate(w)
