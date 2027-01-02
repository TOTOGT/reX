import numpy as np,csv
S=12;rows={}
for seed in range(1000):
    r=np.random.default_rng(seed)
    interest=r.random((6,S,100));teach=r.random((6,S,3));shock=r.random((6,S))
    for p,q,common in [(.06,.85,0),(.03,.85,0),(.06,1,0),(.06,.85,.01),(.09,.85,0)]:
        holders=[3]*S;first=7;tr=[]
        for t in range(6):
            w=[sum(teach[t,s,j]<q for j in range(holders[s])) for s in range(S)]
            cap=[min(3,2*x) for x in w]
            ok=(interest[t]<p)&(shock[t][:,None]>=common)
            used=set();new=[0]*S
            for c in range(3):
                for s in range(S):
                    if c<cap[s]:
                        for i in range(100):
                            if ok[s,i] and i not in used: used.add(i);new[s]+=1;break
            if first==7 and min(new)==0:first=t+1
            holders=new;tr.append(sum(1 for x in new if x>0))
        rows[(seed,p,q,common)]=(first,tr)
bad=n=0
for x in csv.DictReader(open('histories.csv')):
    if x['method']!='rounds':continue
    n+=1
    f,tr=rows[(int(x['seed']),float(x['p']),float(x['q']),float(x['common']))]
    if f!=int(x['first']) or tr!=[int(x['g%d'%i]) for i in range(1,7)]:bad+=1
print('rounds compared',n,'mismatches',bad)
