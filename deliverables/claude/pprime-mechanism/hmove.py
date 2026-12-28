"""Highest-one move: for each P' class, which displacement d (moving the highest one n_b -> n_b+d, same b) realizes window difference h?
Counts, per d, the number of classes realized; reports whether a single d (or small set) covers all classes."""
import sys
from collections import defaultdict
def T(x): return x//2 if x%2==0 else (3*x+1)//2
m=int(sys.argv[1]);k=int(sys.argv[2]);Q=1<<m;h=Q>>1;o=Q>>2;oo=o//2
# eps -> endpoint
E={}
for r in range(1<<k):
    x=r;e=0
    for i in range(k):
        if x&1: e|=1<<i
        x=T(x)
    E[e]=x%Q
cls=defaultdict(set); allc=set()
for e,t in E.items():
    b=bin(e).count('1')
    if b==0: continue
    n=e.bit_length()-1
    for n2 in range(k):
        if n2==n or (e>>n2)&1: continue
        e2=e^(1<<n)^(1<<n2)
        # highest-one move keeps "highest one" notion only as the original highest bit
        if (E[e2]-t)%Q==h: cls[n2-n].add((b%oo,t%h))
# P' classes
R=defaultdict(set)
for e,t in E.items(): R[bin(e).count('1')%o].add(t)
P={(b%oo,t) for b in R for t in range(h) if t in R[b] and t+h in R[b]}
cov=set().union(*cls.values()) if cls else set()
print(f"m={m} k={k}: |P'|={len(P)}, covered by highest-one move {len(cov&P)}")
for d in sorted(cls): print(f"  d={d:+d}: {len(cls[d]&P)} classes")
