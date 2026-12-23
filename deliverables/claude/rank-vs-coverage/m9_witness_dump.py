#!/usr/bin/env python3
"""Upper-bound search for k*(9): verified witnesses for Full(k,9).
Key (b mod 2^(m-2), T^k r mod 2^m), r<2^k. Witness = odd-position set P in [0,k): D=sum 3^(b-1-i)2^(j_i),
r=-D*3^-b mod 2^k, T^k r=(3^b r+D)/2^k. Every witness is re-verified by iterating T k times from r.
usage: m9_witness.py k m samples_per_b seed"""
import sys, random, itertools, math
k,m,S,seed=map(int,sys.argv[1:5]); random.seed(seed); SLOW=int(sys.argv[5]) if len(sys.argv)>5 else S
M=1<<m; ordm=1<<(m-2); K=1<<k
inv3=pow(3,-1,K)
def key_of(P):
    b=len(P); D=0
    for i,j in enumerate(P): D+=pow(3,b-1-i)<<j if False else (3**(b-1-i))<<j
    r=(-D*pow(inv3,0)*pow(3,-b,K))%K if b else 0
    y=(3**b*r+D)>>k
    assert (3**b*r+D)%K==0
    return b,r,y%M
def verify(r,b):
    x=r;c=0
    for _ in range(k):
        if x&1: x=(3*x+1)//2;c+=1
        else: x//=2
    return c==b,x
seen={}  # (s,y)->(b,r)
def add(P):
    b,r,y=key_of(P)
    kk=(b%ordm,y)
    if kk not in seen: seen[kk]=(b,r,y)
for b in range(k+1):
    n=math.comb(k,b)
    if n<=S:
        for P in itertools.combinations(range(k),b): add(P)
    else:
        for _ in range(SLOW if (b<=9 or b>=k-9) else S): add(sorted(random.sample(range(k),b)))
bad=0
for (s,y),(b,r,yy) in seen.items():
    ok,x=verify(r,b)
    if not ok or x%M!=y or b%ordm!=s: bad+=1
tot=ordm*M
print(f"k={k} m={m} keys={len(seen)}/{tot} verify_mismatch={bad}")
import json; json.dump(sorted(seen.keys()),open(f"keys_m9_k{k}.json","w"))
miss=[(s,y) for s in range(ordm) for y in range(M) if (s,y) not in seen]
from collections import Counter
print("missing by class:",sorted(Counter(s for s,y in miss).items())[:40])
