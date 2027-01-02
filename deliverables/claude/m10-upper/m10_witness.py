#!/usr/bin/env python3
"""Upper-bound search for k*(10): witnesses for Full(k,10) (coverage of keys (b mod 2^(m-2), T^k r mod 2^m), r<2^k).
Witness = set P of odd-step positions j_0<...<j_{b-1} in [0,k); D = sum 3^(b-1-i) 2^(j_i); r = -D*3^-b mod 2^k.
Every witness is re-verified by iterating the shortcut map T k times from r and counting odd steps.
usage: m10_witness.py k m samples_per_class seed [extra_small]"""
import sys, random, itertools, math
from multiprocessing import Pool
k,m,S,seed=map(int,sys.argv[1:5]); XS=int(sys.argv[5]) if len(sys.argv)>5 else S
M=1<<m; ordm=1<<(m-2); K=1<<k
p3=[3**i for i in range(k+2)]
def run(b):
    rnd=random.Random(seed*100003+b)
    inv=pow(p3[b],-1,K) if b else 0
    found={}
    n=math.comb(k,b)
    if n<=S: it=itertools.combinations(range(k),b)
    else:
        cnt=XS if (b<=14 or b>=k-14) else S
        it=(sorted(rnd.sample(range(k),b)) for _ in range(cnt))
    for P in it:
        D=0; e=b-1
        for j in P:
            D+=p3[e]<<j; e-=1
        r=(-D*inv)%K
        y=((p3[b]*r+D)>>k)%M
        if y not in found: found[y]=(r,)
    return b,found
def verify(r,b):
    x=r;c=0
    for _ in range(k):
        if x&1: x=(3*x+1)//2;c+=1
        else: x//=2
    return c==b,x
if __name__=="__main__":
    seen={}
    with Pool(2) as pool:
        for b,found in pool.imap_unordered(run,range(k+1)):
            for y,(r,) in found.items():
                seen.setdefault((b%ordm,y),(b,r))
    bad=0
    for (s,y),(b,r) in seen.items():
        ok,x=verify(r,b)
        if not ok or x%M!=y or b%ordm!=s: bad+=1
    tot=ordm*M
    print(f"k={k} m={m} keys={len(seen)}/{tot} verify_mismatch={bad}")
    from collections import Counter
    miss=Counter(s for s in range(ordm) for y in range(M) if (s,y) not in seen)
    print("missing by class:",sorted(miss.items())[:60])
