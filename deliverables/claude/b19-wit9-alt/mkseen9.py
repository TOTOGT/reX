#!/usr/bin/env python3
"""Generate CutMatWit9.lean: Full 136 9 via explicit witnesses (k=136, m=9). Every witness re-verified here too."""
import random, itertools, math, sys
k,m=136,9; M=1<<m; ordm=1<<(m-2); K=1<<k
random.seed(1)
def key_of(P):
    b=len(P); D=0
    for i,j in enumerate(P): D+=(3**(b-1-i))<<j
    r=(-D*pow(3,-b,K))%K if b else 0
    assert (3**b*r+D)%K==0
    return b,r,((3**b*r+D)>>k)%M
seen={}
def add(P):
    b,r,y=key_of(P)
    if (b%ordm,y) not in seen: seen[(b%ordm,y)]=r
for b in range(k+1):
    n=math.comb(k,b)
    if n<=8000:
        for P in itertools.combinations(range(k),b): add(P)
    else:
        for _ in range(8000 if 10<b<k-10 else 150000): add(sorted(random.sample(range(k),b)))
assert len(seen)==ordm*M, len(seen)
def T(x): return x//2 if x%2==0 else (3*x+1)//2
for (s,y),r in seen.items():
    x=r;c=0
    for _ in range(k):
        if x&1: c+=1
        x=T(x)
    assert c%ordm==s and x%M==y and 0<=r<K
import pickle;pickle.dump(seen,open('seen9.pkl','wb'));print('saved',len(seen))
