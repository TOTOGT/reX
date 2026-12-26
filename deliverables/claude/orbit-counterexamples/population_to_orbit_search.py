#!/usr/bin/env python3
"""B5: search for finite counterexamples to the inference 'stationary (uniform) population law on ZMod(3^a) => single orbit statistics'.
Map T(x)=x/2 (x even), (3x+1)/2 (x odd) on Z (shortcut map).  For each x<N and window L, take x_0..x_{L-1} (orbit continues on the cycle 1,2).
Statistics: (i) odd-step fraction vs 1/2; (ii) total-variation distance of residues mod 3^a from uniform. Exact integer arithmetic, no sampling."""
import numpy as np, sys
N=1<<20
def run(L,a):
    x=np.arange(1,N+1,dtype=np.int64); M=3**a
    cnt=np.zeros((N,M),dtype=np.int32); odd=np.zeros(N,dtype=np.int32)
    idx=np.arange(N)
    for _ in range(L):
        cnt[idx,x%M]+=1; o=(x&1).astype(bool); odd+=o
        x=np.where(o,(3*x+1)//2,x//2)
    tv=0.5*np.abs(cnt/L-1.0/M).sum(1)
    return tv,odd/L
for a in (1,2):
    for L in (32,64,128):
        tv,of=run(L,a)
        print(f"a={a} L={L}: max TV={tv.max():.4f} at x={int(tv.argmax())+1}; min TV={tv.min():.4f} at x={int(tv.argmin())+1}; "
              f"odd-frac max={of.max():.4f} at x={int(of.argmax())+1}, min={of.min():.4f} at x={int(of.argmin())+1}")
        for d in (0.05,0.1,0.2,0.3):
            w=np.nonzero(tv>d)[0]; print(f"   smallest x with TV>{d}: {int(w[0])+1 if len(w) else None}; count of x<2^20 with TV>{d}: {len(w)}")
        for d in (0.05,0.1,0.2):
            w=np.nonzero(abs(of-0.5)>d)[0]; print(f"   smallest x with |oddfrac-1/2|>{d}: {int(w[0])+1 if len(w) else None}; count: {len(w)}")
