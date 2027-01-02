#!/usr/bin/env python3
"""Upper bound for rank(cutMat 263 10) from exhaustive absence at k=263: class s=6 has b in {6,262}.
b=6 y-set: union of the SEEN lists of m10_small_b_range runs (j0 ranges [0,29) and [29,263), all C(263,6) subsets).
b=262: 263 subsets here. A = {y : (6,y) not produced} = certified-absent keys. rank <= rec_rank(full minus A)."""
import sys, itertools
from recrank import rec_rank, allkeys
k=263;K=1<<k
seen=set()
for f in sys.argv[1:]:
    seen|=set(map(int,open(f).read().split("SEEN:")[1].split()))
b=262;got=set()
for P in itertools.combinations(range(k),b):
    D=sum(3**(b-1-i)<<j for i,j in enumerate(P)); r=(-D*pow(3,-b,K))%K; assert (3**b*r+D)%K==0
    got.add(((3**b*r+D)>>k)%1024)
print("b=6 distinct y:",len(seen),"; b=262 distinct y:",len(got),"; union:",len(seen|got))
A={y for y in range(1024) if y not in seen and y not in got}
print("certified absent (6,y):",len(A))
a6=pow(3,6,1024); Kf=allkeys(10)
S=[x for x in Kf if not (x[0]==a6 and x[1] in A)]
print("keys",len(S),"rank upper bound",rec_rank(S,10),"saturation",(4**10+20)//6)
