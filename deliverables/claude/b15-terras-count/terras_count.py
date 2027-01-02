#!/usr/bin/env python3
"""B15: exact count N(k) of parity vectors of length k (shortcut map T) with 3^{o_j} >= 2^j for ALL 1<=j<=k  (no 'drop' by step k in the
large-x model; ties impossible since 3^o != 2^j for j>=1). Terras 1976 / Everett 1977 object, recomputed here from scratch.
Check 1: for every k<=K, in any window of 2^k consecutive integers x ~ 2^60 each residue class mod 2^k occurs once; count those with
x_j >= x for all j<=k (actual integer iteration) and compare with N(k).
Check 2: exact N(k) for k up to 2000 by lattice-path DP; log2 density vs k and vs predicted rate 1-H(theta), theta=log2/log3."""
import math, sys
from fractions import Fraction
def N_table(K):
    # state o -> count of paths of length j with 3^o>2^j at every step <= j  (strictly greater)
    cur={0:1}; out=[1]
    for j in range(1,K+1):
        nxt={}
        for o,c in cur.items():
            for oo in (o,o+1):
                if 3**oo>2**j: nxt[oo]=nxt.get(oo,0)+c
        cur=nxt; out.append(sum(cur.values()))
    return out
def brute(k,x0):
    cnt=0
    for x in range(x0,x0+(1<<k)):
        y=x; ok=True
        for _ in range(k):
            y=(3*y+1)//2 if y&1 else y//2
            if y<x: ok=False;break
        cnt+=ok
    return cnt
if __name__=="__main__":
    K=int(sys.argv[1]) if len(sys.argv)>1 else 18
    t=N_table(2000)
    print("k N(k) brute(k)  [x in [2^60,2^60+2^k)]")
    bad=0
    for k in range(1,K+1):
        b=brute(k,1<<60); print(k,t[k],b,"OK" if b==t[k] else "MISMATCH"); bad+=(b!=t[k])
    print("mismatches:",bad)
    th=math.log(2)/math.log(3); H=-(th*math.log2(th)+(1-th)*math.log2(1-th)); print("theta=%.6f H(theta)=%.6f predicted decay rate bits/step 1-H=%.6f"%(th,H,1-H))
    for k in (10,50,100,200,500,1000,2000):
        lg=math.log2(t[k])-k if t[k].bit_length()<1000000 else None
        print("k=%d  log2(N/2^k)=%.4f  per step=%.5f"%(k,lg,lg/k))
