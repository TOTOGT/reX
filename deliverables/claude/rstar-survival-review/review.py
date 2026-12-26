"""Independent review of ChatGPT's r* finite-stopping ensemble claim (reX a116c42).
(1) Direct integer brute force on a window of p^n consecutive LARGE starts: the fraction of x with
    T^j(x)>=x for all j<=n, using the ceiling-corrected shortcut step(x)=x/p if p|x else ceil(q x/p)
    -- this tests the natural-density claim D_n = exact word-count without using the affine-word reasoning.
(2) My own float random-walk DP on the distribution of S_j in units of (log q, log p) lattice -> compare with their numbers.
(3) Check the exact drift formula and the supermartingale bound for the positive-drift cases."""
from fractions import Fraction
from math import log, exp
import sys
def step(x,p,q): return x//p if x%p==0 else -((-q*x)//p)
def brute(p,q,n,X0):
    good=0
    for x in range(X0,X0+p**n):
        y=x; ok=True
        for j in range(n):
            y=step(y,p,q)
            if y<x: ok=False;break
        good+=ok
    return Fraction(good,p**n)
def lattice_dp(p,q,n):
    # state (b): j steps with b expanding; survive iff b*log q >= j*log p ; weights prob
    pr=[0.0]*(n+2); pr[0]=1.0
    for j in range(1,n+1):
        nxt=[0.0]*(n+2)
        for b in range(j):
            if pr[b]==0: continue
            if b*log(q)>=j*log(p): nxt[b]+=pr[b]/p
            if (b+1)*log(q)>=j*log(p): nxt[b+1]+=pr[b]*(p-1)/p
        pr=nxt
    return sum(pr)
pairs=[(2,3),(3,5),(5,7),(7,11),(37,41),(43,47)]
print("== brute force vs word-count DP (large window)")
from fractions import Fraction as F
def exact_dp(p,q,n):
    c={0:1}
    for j in range(1,n+1):
        nx={}
        for b,v in c.items():
            if q**b>=p**j: nx[b]=nx.get(b,0)+v
            if q**(b+1)>=p**j: nx[b+1]=nx.get(b+1,0)+(p-1)*v
        c=nx
    return F(sum(c.values()),p**n)
for p,q in pairs:
    n={2:12,3:8,5:6,7:5,37:3,43:3}[p]
    X0=10**15+1
    bf=brute(p,q,n,X0); ed=exact_dp(p,q,n)
    print(p,q,"n=",n,"brute==DP:",bf==ed,float(bf))
print("== independent float DP at n=10,50,100,250,500 (compare with their table)")
for p,q in pairs:
    print(p,q,' '.join(f"{lattice_dp(p,q,n):.9g}" for n in (10,50,100,250,500)))
print("== drift and Chernoff constant")
for p,q in pairs:
    H=log(q/p); lam=(p-1)/p*log((q/p)/(p**(1/(p-1))))
    if lam>0:
        # find theta>0 with E exp(-theta Y)<=1 : (1/p) p^theta + ((p-1)/p)(q/p)^(-theta)
        import numpy as np
        best=None
        for th in np.linspace(1e-4,3,30000):
            if (1/p)*p**th+((p-1)/p)*(q/p)**(-th)<=1: best=th
        lb=(p-1)/p*(1-exp(-best*H)) if best else None
        print(p,q,"lam=%.6f theta*=%s lower_bound_on_lim_D=%s"%(lam,best,lb))
    else: print(p,q,"lam=%.6f (negative)"%lam)
