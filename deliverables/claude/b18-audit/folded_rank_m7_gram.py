# rank over R of foldedMat m via rank(A A^T) (float SVD, report singular-value gap). m=7 (and 6 as control).
import numpy as np, sys
def ordL(M):
    o=1;x=3%M
    while x!=1: x=x*3%M;o+=1
    return o
for m in (6,7):
    M=2**m;o=ordL(M);R=[]
    for b in range(o):
        g=pow(3,b,M)
        for t in range(M):
            R.append(([c1*M+(t+g*c1)%M for c1 in range(M)]))
    n=len(R); A=np.zeros((n,M*M),dtype=np.float32)
    for i,cols in enumerate(R): A[i,cols]=1
    G=(A@A.T).astype(np.float64)
    ev=np.linalg.eigvalsh(G)[::-1]
    ev=np.maximum(ev,0)
    tol=ev[0]*1e-9
    r=int((ev>tol).sum())
    print(f"m={m} rows={n} rank_R={r} formula={(4**m+20)//6} smallest_kept={ev[r-1]:.4g} largest_dropped={ev[r] if r<n else 0:.4g}")
