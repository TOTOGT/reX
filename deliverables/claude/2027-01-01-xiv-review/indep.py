import numpy as np, csv, sys
S=12
def lexmatch(ok,cap):
    # left vertices (copy c, skill s) in tier order; augmenting paths (Kuhn). Lexicographic max by greedy (transversal matroid).
    owner={}  # learner -> (c,s)
    def aug(u,seen):
        c,s=u
        for i in np.flatnonzero(ok[s]):
            if i in seen: continue
            seen.add(i)
            if i not in owner or aug(owner[i],seen):
                owner[i]=u; return True
        return False
    counts=np.zeros(S,int)
    for c in range(3):
        for s in range(S):
            if c<cap[s] and aug((c,s),set()): counts[s]+=1
    return counts
rows={}  # run in a directory containing histories.csv from experiment-XIV/inheritance.py
for seed in range(1000):
    r=np.random.default_rng(seed)
    interest=r.random((6,S,100));teach=r.random((6,S,3));shock=r.random((6,S))
    for p,q,common in [(.06,.85,0),(.03,.85,0),(.06,1,0),(.06,.85,.01),(.09,.85,0)]:
        for method,k in [('match',1),('match',2),('match',3)]:
            holders=np.full(S,3);first=7;trace=[]
            for t in range(6):
                willing=np.array([sum(teach[t,s,j]<q for j in range(holders[s])) for s in range(S)])
                ok=(interest[t]<p)&(shock[t][:,None]>=common)
                cap=np.minimum(k,2*willing)
                new=lexmatch(ok,cap)
                if first==7 and new.min()==0: first=t+1
                holders=new;trace.append(int((new>0).sum()))
            rows[(seed,p,q,common,method,k)]=(first,trace)
# compare to their histories.csv
bad=0;n=0
for x in csv.DictReader(open('histories.csv')):
    if x['method']!='match': continue
    key=(int(x['seed']),float(x['p']),float(x['q']),float(x['common']),'match',int(x['k']))
    f,tr=rows[key];n+=1
    if f!=int(x['first']) or tr!=[int(x['g%d'%i]) for i in range(1,7)]: bad+=1
print('compared',n,'mismatches',bad)
