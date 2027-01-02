# A13: for each level-m key, how many of its 4 lifts (b bit m-2, t bit m) are reached at level m+1 at depth k?
import numpy as np
from collections import Counter
def raw(k):
    r=np.arange(2**k,dtype=np.uint64); x=r.copy(); b=np.zeros_like(x)
    for _ in range(k):
        o=(x&np.uint64(1)).astype(bool); b+=o.astype(np.uint64)
        x=np.where(o,(3*x+np.uint64(1))>>np.uint64(1),x>>np.uint64(1))
    return b,x
for m,ks in ((4,(9,11,13,14,16,18)),(5,(13,16,19,22,24)),(6,(22,23,24))):
    for k in ks:
        b,x=raw(k)
        lifts=np.unique((b%np.uint64(2**(m-1)))*np.uint64(2**(m+1))+(x%np.uint64(2**(m+1))))
        bm=lifts//np.uint64(2**(m+1)); tm=lifts%np.uint64(2**(m+1))
        low=(bm%np.uint64(2**(m-2)))*np.uint64(2**m)+(tm%np.uint64(2**m))
        cnt=Counter(Counter(low.tolist()).values())
        # per-lift-type: which of the 4 lifts missing most
        types=Counter(((int(bb)>>(m-2))&1,(int(tt)>>m)&1) for bb,tt in zip(bm,tm))
        tot=2**(m-2)*2**m
        print(f"m={m} k={k}: level-m keys with j lifts reached: {dict(sorted(cnt.items()))}; keys with 0 lifts: {tot-sum(cnt.values())}; lift-type counts (b-bit,t-bit): {dict(sorted(types.items()))}",flush=True)
