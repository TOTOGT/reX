#!/usr/bin/env python3
"""Per-level deficiency of the recursion rank_m(S) = sum_l c_l: deficiency_l = (2^(2l-3) - c_l) at level l (l>=2).
usage: dumpkeys k m | recrank_levels.py m"""
import sys
m=int(sys.argv[1]); Q=1<<m
S={(pow(3,int(b),Q),int(t)) for b,t in (l.split() for l in sys.stdin)}
lev=m; out=[]
while lev>=1 and S:
    Qm=1<<lev; h=Qm>>1
    c=len({(a,t%h) for a,t in S})
    full=len({(a,t%h) for a in {pow(3,b,Qm) for b in range(Qm)} for t in range(Qm)})
    out.append((lev,c,full))
    S={(a%h,t%h) for a,t in S if t<h and (a,t+h) in S}
    lev-=1
print("m=%d"%m,"levels (l, c_l, c_l if full):",out, "total deficiency from level>=1 terms:",sum(f-c for _,c,f in out))
