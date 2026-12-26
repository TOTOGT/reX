# Exact rank via the 2-adic "Haar" description (proved in folded-rank-haar-note.md); compare with Fourier-free brute force.
import math, sys
from fractions import Fraction
def T(x): return x//2 if x%2==0 else (3*x+1)//2
def info(k,r):
    x=r;b=0
    for _ in range(k):
        if x%2: b+=1
        x=T(x)
    return b,x
def rank_mod(rows,ncols,p=2147483629):
    rows=[dict(r) for r in rows]; rk=0; piv={}
    for r in rows:
        r={c:v%p for c,v in r.items() if v%p}
        while r:
            c=min(r)
            if c in piv:
                pr=piv[c]; f=r[c]
                for cc,vv in pr.items():
                    nv=(r.get(cc,0)-f*vv)%p
                    if nv: r[cc]=nv
                    else: r.pop(cc,None)
            else:
                inv=pow(r[c],p-2,p)
                piv[c]={cc:(vv*inv)%p for cc,vv in r.items()}; rk+=1; break
    return rk
def brute(R,m):
    M=2**m; cols={}
    rows=[]
    for (s,t) in R:
        rows.append({(h,(t+s*h)%M):1 for h in range(M)})
    idx={}
    rr=[]
    for r in rows:
        d={}
        for c in r: d[idx.setdefault(c,len(idx))]=1
        rr.append(d)
    return rank_mod(rr,len(idx))
def haar(R,m):
    # R: list of distinct (s mod M, t mod M).  functionals on C^R.
    R=list(R); n=len(R); funcs=[]
    funcs.append({i:1 for i in range(n)})
    for L in range(1,m+1):
        groups={}
        for i,(s,t) in enumerate(R):
            key=(s%2**L, t%2**(L-1)); sg=1 if (t>>(L-1))&1==0 else -1
            groups.setdefault(key,{})[i]=sg
        funcs.extend(groups.values())
    return rank_mod(funcs,n)
if __name__=="__main__":
    bad=0;tot=0
    for k in range(1,9):
        data=[info(k,r) for r in range(2**k)]
        mmax=min(12,math.ceil(k*math.log2(3))+1)
        for m in range(1,mmax+1):
            M=2**m
            R=sorted({(pow(3,b,M),t%M) for b,t in data})
            a=brute(R,m); h=haar(R,m); tot+=1
            if a!=h: bad+=1
            print(k,m,len(R),a,h,"OK" if a==h else "MISMATCH")
    print("cases",tot,"mismatches",bad)
