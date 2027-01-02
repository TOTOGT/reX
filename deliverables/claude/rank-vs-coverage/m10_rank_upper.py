#!/usr/bin/env python3
"""Upper bound for rank(cutMat 263 10). Class s=6 at k=263 has b in {6,262}. For b=6, T^k r < 741 (CutFolded.Tn_lt_of_count, compiled),
so y in [741,1024) cannot come from b=6. b=262: all 263 subsets enumerated here. Absent keys A = {(6,y): 741<=y<1024, y not from b=262}.
rank(cutMat 263 10) <= rec_rank(full minus A)."""
import itertools
from recrank import rec_rank, allkeys
k=263;K=1<<k;b=262
got=set()
for P in itertools.combinations(range(k),b):
    D=sum(3**(b-1-i)<<j for i,j in enumerate(P)); r=(-D*pow(3,-b,K))%K; assert (3**b*r+D)%K==0
    got.add(((3**b*r+D)>>k)%1024)
A={y for y in range(741,1024) if y not in got}
print("b=262 distinct y:",len(got),"in [741,1024):",len([y for y in got if y>=741]),"certified absent (6,y):",len(A))
a6=pow(3,6,1024)
Kf=allkeys(10); print("full m=10:",len(Kf))
full=rec_rank(Kf,10); print("full rank",full,"target",(4**10+20)//6)
S=[x for x in Kf if not (x[0]==a6 and x[1] in A)]
print("rank full minus absent:",rec_rank(S,10))
