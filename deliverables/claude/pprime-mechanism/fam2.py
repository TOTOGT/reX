"""Second mechanism: same-popcount pairs r,r' (Hamming distance 2: a 1 and a 0 swapped) whose endpoints mod 2^m differ by h.
For each fibre class (b,t mod h) of P' realized at length k, test whether SOME distance-2 pair realizes it. Also report min Hamming distance needed."""
import sys
from collections import defaultdict
def T(x): return x//2 if x%2==0 else (3*x+1)//2
def end(r,k):
    x=r
    for _ in range(k): x=T(x)
    return x
m=int(sys.argv[1]); k=int(sys.argv[2]); Q=1<<m; h=Q>>1; o=(Q>>2) if m>=3 else 1; oo=max(o//2,1)
E=[end(r,k) for r in range(1<<k)]
pc=[bin(r).count('1')%o for r in range(1<<k)]
real=defaultdict(set)
for r in range(1<<k): real[pc[r]].add(E[r]%Q)
P=set((b%oo,t) for b in real for t in range(h) if t in real[b] and t+h in real[b])
print(f"m={m} k={k}: P' classes (b mod o,t mod h) = {len(P)} of {oo*h}")
hit=defaultdict(int); minham={}
for r in range(1<<k):
    for i in range(k):
        if not (r>>i)&1: continue
        for j in range(k):
            if (r>>j)&1: continue
            r2=r^(1<<i)^(1<<j)
            if r2<r: continue
            if (E[r2]-E[r])%Q==h:
                hit[(pc[r]%oo,E[r]%h)]+=1
cov=sum(1 for c in P if hit[c]>0)
print(f"classes covered by a distance-2 pair: {cov} of {len(P)}")
