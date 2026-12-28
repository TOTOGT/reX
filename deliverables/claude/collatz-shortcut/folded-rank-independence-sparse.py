# Extends folded-rank-independence-replay.py to larger m with a sparse integer Gram matrix (scipy, int64 exact).
# Functionals F_0 and F_{L,s mod 2^L,t mod 2^(L-1)} (L=1..m) on R=<3> x Z_M, +-1 entries. Claim: Gram matrix F F^T is DIAGONAL with
# positive entries (so the functionals are nonzero and pairwise orthogonal => linearly independent over Q) and #functionals=(4^m+20)/6.
import sys, numpy as np, scipy.sparse as sp
def run(m):
    M=2**m; S=sorted({pow(3,b,M) for b in range(M)}); ns=len(S)
    sidx={s:i for i,s in enumerate(S)}
    s=np.repeat(np.array(S,dtype=np.int64),M); t=np.tile(np.arange(M,dtype=np.int64),ns); N=len(s)
    rows=[];cols=[];vals=[];base=0
    cols.append(np.arange(N)); rows.append(np.zeros(N,dtype=np.int64)); vals.append(np.ones(N,dtype=np.int64)); base=1
    for L in range(1,m+1):
        key=(s%2**L)*2**(L-1)+(t%2**(L-1))
        u,inv=np.unique(key,return_inverse=True)
        eps=np.where((t>>(L-1))&1==1,-1,1).astype(np.int64)
        rows.append(base+inv); cols.append(np.arange(N)); vals.append(eps); base+=len(u)
    F=sp.csr_matrix((np.concatenate(vals),(np.concatenate(rows),np.concatenate(cols))),shape=(base,N),dtype=np.int64)
    G=(F@F.T).tocsr(); G.eliminate_zeros()
    off=(G-sp.diags(G.diagonal().astype(np.int64),format="csr",dtype=np.int64)).astype(np.int64); off.eliminate_zeros()
    d=G.diagonal()
    return base,off.nnz,int(d.min())
for m in map(int,sys.argv[1:]):
    n,bad,dm=run(m); f=(4**m+20)//6
    print("m",m,"functionals",n,"formula",f,"nonzero off-diagonal Gram entries",bad,"min diagonal",dm,"OK" if (n==f and bad==0 and dm>0) else "FAIL",flush=True)
