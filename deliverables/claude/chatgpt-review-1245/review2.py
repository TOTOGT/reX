"""Independent checks of ChatGPT cf7e8b3 (finite-start cutoff, exact critical gap) and 2a44190 (capacity obstruction)."""
from math import comb, ceil, floor, log
from fractions import Fraction as F
from math import factorial
# ---- 1. exact critical gap p^(p/(p-1)) - p and sign of lambda for consecutive primes
def primes(n):
    s=[True]*(n+1); s[0]=s[1]=False
    for i in range(2,int(n**.5)+1):
        if s[i]:
            for j in range(i*i,n+1,i): s[j]=False
    return [i for i,v in enumerate(s) if v]
P=primes(100000)
print("critical gap p=43:",43**(43/42)-43)
exp=0; tot=0
for p,q in zip(P,P[1:]):
    lam=(p-1)/p*log(q/p/p**(1/(p-1)))
    gcrit=p**(p/(p-1))-p
    assert (lam>0)==(q-p>gcrit)
    tot+=1; exp+= lam>0
    if p<=60: pass
print("pairs",tot,"expansion fraction",exp/tot,"(sign(lam)==sign(gap-gcrit) at every pair up to 1e5)")
bad_ln=sum(1 for p,q in zip(P,P[1:]) if (q-p>log(p))!=((p-1)/p*log(q/p/p**(1/(p-1)))>0))
print("pairs where 'gap>ln p' disagrees with the sign of lambda:",bad_ln)
# ---- 2. cutoff C_n and the equivalence beyond it
def Tstep(x,p,q): return x//p if x%p==0 else -((-q*x)//p)
def U(p,q,j,b): return (p-1)*p**(j-b)*(q**b-p**b)//(q-p)
def cutoff(p,q,n):
    c=0
    for j in range(1,n+1):
        for b in range(1,j+1):
            if q**b<p**j: c=max(c,U(p,q,j,b)//(p**j-q**b))
    return c
def surv_actual(x,p,q,n):
    y=x
    for _ in range(n):
        y=Tstep(y,p,q)
        if y<x: return False
    return True
def surv_coeff(x,p,q,n):
    y=x; b=0
    for j in range(1,n+1):
        b+= (y%p!=0); y=Tstep(y,p,q)
        if q**b<p**j: return False
    return True
for p,q,n in [(2,3,3),(2,3,4),(2,3,8),(3,5,3),(3,5,4),(5,7,3),(7,11,3),(5,7,4)]:
    C=cutoff(p,q,n)
    # true threshold: largest x where the two criteria differ
    top=max(C*2,2000); worst=0
    for x in range(1,top):
        if surv_actual(x,p,q,n)!=surv_coeff(x,p,q,n): worst=x
    print(f"p,q={p},{q} n={n}: cutoff C_n={C}, largest actual disagreement x={worst}, holds={worst<=C}")
# ---- 3. capacity obstruction: smallest k passing the necessary inequality
def Ub(b): return 3**b+(-(-3**b//2**b))-1
def feasible(k,m,Q):
    d=2**(m-2)
    for s in range(d):
        tot=sum(min(comb(k,b),Q,Ub(b)) for b in range(s,k+1,d))
        if tot<Q: return False
    return True
for m in (7,8):
    H=2**(m-1); M=2**m
    kr=next(k for k in range(1,200) if feasible(k,m,H)); kp=next(k for k in range(1,200) if feasible(k,m,M))
    print(f"m={m}: necessary k for rank fullness (Q=H) >= first feasible {kr}; for all pairs (Q=M) {kp}")
print("compare my DP: m=7 first full k=39; keys at k=38 4093/4096; m=8 keys at k=48 10777/16384")
