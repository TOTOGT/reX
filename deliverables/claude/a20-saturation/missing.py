from rank_depth import reached
import sys
S={2:5,3:7,4:8,6:21}
for m,k in S.items():
    ordL=(1<<(m-2)) if m>=3 else m
    K=reached(k,m); allk={(b,t) for b in range(ordL) for t in range(1<<m)}
    miss=sorted(allk-K); print(f"m={m} k={k}: missing {len(miss)} of {len(allk)} keys (b mod ordL, t): {miss[:20]}")
