#!/usr/bin/env python3
"""A20: exact rank over Q of the folded rows for the keys REACHED at depth k, r(k,m), versus the full-family value (4^m+20)/6.
Keys: (b mod ordL, T^k r mod 2^m) for 0<=r<2^k, b = number of odd steps. Row (b,t) has 1 at column (h,y) iff t+3^b*h = y mod 2^m (h,y in Z/2^m), as in FoldedRankSharpH.foldedMat.
Exact rank via python-flint fmpz_mat (integer arithmetic, no modular reduction)."""
import sys, numpy as np
from flint import fmpz_mat
def reached(k,m):
    ordL=(1<<(m-2)) if m>=3 else m; M=1<<m
    r=np.arange(1<<k,dtype=np.int64); x=r.copy(); c=np.zeros_like(r)
    for _ in range(k):
        odd=(x&1).astype(bool); c+=odd
        x=np.where(odd,(3*x+1)//2,x//2)
    keys=set(zip((c%ordL).tolist(),(x%M).tolist()))
    return keys
def rank_of(keys,m):
    ordL=(1<<(m-2)) if m>=3 else m; M=1<<m
    ks=sorted(keys); cols=M*M
    rows=[[0]*cols for _ in ks]
    for i,(b,t) in enumerate(ks):
        p=pow(3,b,M)
        for h in range(M): rows[i][h*M+((t+p*h)%M)]=1
    return fmpz_mat(rows).rank() if ks else 0
if __name__=="__main__":
    m=int(sys.argv[1]); kmax=int(sys.argv[2])
    ordL=(1<<(m-2)) if m>=3 else m; tot=(4**m+20)//6; allk=ordL*(1<<m)
    print(f"m={m} ordL={ordL} allkeys={allk} formula={tot}")
    for k in range(0,kmax+1):
        K=reached(k,m); rk=rank_of(K,m)
        print(f"k={k} keys={len(K)} rank={rk} {'FULLKEYS' if len(K)==allk else ''} {'SAT' if rk==tot else ''}",flush=True)
