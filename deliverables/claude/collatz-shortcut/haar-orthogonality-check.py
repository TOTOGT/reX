# Check: the spanning vectors of FoldedRankBound.lean are pairwise orthogonal for the REAL inner
# product on functions of (h,y) in Z_M x Z_M, nonzero, and number exactly (4^m+20)/6; and the
# rows of the full family span the same space (rank = that number).
import numpy as np, itertools
def psi(n,tau,w,): # level n+1
    N=2**(n+1); a=w%N
    return (1 if a==tau else 0)-(1 if a==tau+2**n else 0)
def order3(L):
    N=2**L; x=3%N; k=1
    while x!=1%N: x=x*3%N; k+=1
    return k
for m in range(2,8):
    M=2**m
    vecs=[np.ones(M*M)]; keys=[('c',)]
    for n in range(m):
        o=order3(n+1); sig=sorted({pow(3,b,2**(n+1)) for b in range(o)})
        assert len(sig)==o
        for s in sig:
            for tau in range(2**n):
                v=np.array([psi(n,tau,y-s*h) for h in range(M) for y in range(M)],float)
                vecs.append(v); keys.append((n,s,tau))
    A=np.array(vecs); G=A@A.T
    off=np.abs(G-np.diag(np.diag(G))).max()
    nz=np.diag(G).min()>0
    # rows of full family
    ob=order3(m)
    rows=[]
    for b in range(ob):
        s=pow(3,b,M)
        for t in range(M):
            r=np.zeros(M*M)
            for h in range(M): r[h*M+((t+s*h)%M)]=1
            rows.append(r)
    rk=np.linalg.matrix_rank(np.array(rows))
    print(f"m={m} vectors={len(vecs)} (4^m+20)/6={(4**m+20)//6} max|offdiag|={off:.1e} nonzero={nz} rowrank={rk}")
