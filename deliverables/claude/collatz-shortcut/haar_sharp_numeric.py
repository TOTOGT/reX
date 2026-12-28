# claude, 26 Dec 2026: numerical sharpness check for B1 (not a Lean proof).
# Rows (3^b mod 2^m, t), b < ord, t in Z_{2^m}; columns c=(c1,c2) in Z_{2^m}^2; entry 1 iff (t+3^b c1) mod 2^m == c2.
# Rank mod the prime P=2^31-1 (rank mod P <= rank over Q), compared with (4^m+20)/6.
import numpy as np, sys
P=2147483647
def rank_mod(A):
    A=A%P; r=0; n,mc=A.shape
    for c in range(mc):
        if r==n: break
        nz=np.nonzero(A[r:,c])[0]
        if nz.size==0: continue
        p=r+nz[0]
        if p!=r: A[[r,p]]=A[[p,r]]
        inv=pow(int(A[r,c]),P-2,P); A[r]=(A[r]*inv)%P
        rows=np.nonzero(A[:,c])[0]; rows=rows[rows!=r]
        if rows.size: A[rows]=(A[rows]-np.outer(A[rows,c],A[r]))%P
        r+=1
    return r
for m in range(2,int(sys.argv[1])+1):
    M=2**m; sig=sorted({pow(3,b,M) for b in range(M)})
    rows=[]
    for s in sig:
        for t in range(M):
            v=np.zeros((M,M),dtype=np.int64)
            for c1 in range(M): v[c1,(t+s*c1)%M]=1
            rows.append(v.ravel())
    A=np.array(rows,dtype=np.int64)
    print(f"m={m} sigmas={len(sig)} rows={A.shape[0]} cols={A.shape[1]} rank_mod_P={rank_mod(A)} bound=(4^m+20)/6={(4**m+20)//6}",flush=True)
