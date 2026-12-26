# Independent check of folded-rank claims: full family <3> x Z_M rank vs (4^m+20)/6, via float rank
# (different from the mod-p elimination used in the original scripts); rows built straight from G_{s,t}(h,y)=[y=t+s h mod M].
import numpy as np
def fullrank(m):
    M=2**m; S=sorted({pow(3,b,M) for b in range(M)})
    keys=[(s,t) for s in S for t in range(M)]
    A=np.zeros((len(keys),M*M),dtype=np.float32)
    for i,(s,t) in enumerate(keys):
        for h in range(M): A[i,h*M+(t+s*h)%M]=1
    if len(keys)<=2048: return len(keys),np.linalg.matrix_rank(A.astype(np.float64))
    w=np.linalg.eigvalsh((A@A.T).astype(np.float64)); return len(keys),int((w>1e-6*w.max()).sum())
for m in range(2,8):
    n,r=fullrank(m); print(m,n,r,(4**m+20)//6,"OK" if r==(4**m+20)//6 else "MISMATCH")
